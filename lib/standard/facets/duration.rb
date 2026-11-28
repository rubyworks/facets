require 'facets/time/change'

# A Duration is a length of time, made by asking a number for it:
#
#     2.hours                  #=> 2 hours
#     1.day + 12.hours         #=> 1 day and 12 hours
#     3.days.ago               # the time three days before now
#     2.weeks.from_now         # the time two weeks after now
#     Time.now + 90.minutes
#
# It is loaded with `require 'facets/duration'`, which adds `seconds`,
# `minutes`, `hours`, `days`, `weeks`, `fortnights`, `months` and `years`
# to Numeric, each with its singular (`1.hour`).
#
# == Months, years and days
#
# A duration keeps the units it was made from, and that matters when it
# is added to a time. Months and years follow the calendar: a month after
# January 31 is the last day of February, not 30 days later.
#
#     1.month.since(Time.utc(2026, 1, 31))   #=> 2026-02-28 00:00:00 UTC
#     1.year.since(Time.utc(2024, 2, 29))    #=> 2025-02-28 00:00:00 UTC
#
# Days and weeks keep the time of day, so a day after noon is noon, even
# when the clocks change in between. Hours, minutes and seconds are exact.
#
# Times and dates can be given to `since` and `ago` (or `after` and
# `before`). `Time#+` and `Time#-` take a duration too.
#
# == As a number
#
# A duration converts to its number of seconds, and compares with numbers
# and other durations by it.
#
#     2.hours.to_i             #=> 7200
#     2.hours == 7200          #=> true
#     1.day == 24.hours        #=> true
#     sleep 2.seconds
#
# For that a month counts as 2629746 seconds and a year as 31556952, their
# averages in the Gregorian calendar, so `1.month == 30.days` is false.
#
# == In other units
#
# `to_h` breaks a duration down into the units asked for, and `strftime`
# formats it:
#
#     d = 100000.seconds
#     d.to_h                       #=> {days: 1, hours: 3, minutes: 46, seconds: 40}
#     d.to_h(:hours, :minutes)     #=> {hours: 27, minutes: 46}
#     d.strftime('%h:%02m:%02s')   #=> "27:46:40"
#     d.in_hours                   #=> 27.77...
#
# == ActiveSupport
#
# The names and results are those of ActiveSupport's durations, so code
# written for either works with the other. If ActiveSupport has defined
# the Numeric methods, its own are the ones used.
#
# An earlier Duration was in Facets and then in the RichUnits gem, based
# on work by Rich Kilmer and Matthew Harris. This one is rewritten.

class Duration
  include Comparable

  # The units a duration is made of, largest first, and the number of
  # seconds each counts for.
  UNITS = {
    :years   => 31556952,  # 365.2425 days
    :months  => 2629746,   # a twelfth of a year
    :weeks   => 604800,
    :days    => 86400,
    :hours   => 3600,
    :minutes => 60,
    :seconds => 1
  }.freeze

  # Same as #new.
  def self.[](*args)
    new(*args)
  end

  # The name of a unit as a key of UNITS: `:hour`, `"Hours"` and `:hours`
  # all give `:hours`.
  def self.unit(name)
    unit = (name.to_s.downcase.chomp('s') + 's').to_sym
    raise ArgumentError, "unknown unit of time -- #{name.inspect}" unless UNITS.key?(unit)
    unit
  end

  # A time moved by a number of months and then of days, keeping its time
  # of day. The day is brought back to the end of the month if the month
  # is too short for it.
  def self.shift_time(time, months, days)
    y, m, d = time.year, time.month, time.day

    if months != 0
      y, m = (y * 12 + m - 1 + months).divmod(12)
      m += 1
      last = (::Time.utc(y + m / 12, m % 12 + 1, 1) - 86400).day
      d = last if d > last
    end

    if days != 0
      date = ::Time.utc(y, m, d) + days * 86400
      y, m, d = date.year, date.month, date.day
    end

    time.change(:year => y, :month => m, :day => d)
  end

  # New duration, from a number of seconds or from parts.
  #
  #     Duration.new(90)
  #     Duration.new(:hours => 1, :minutes => 30)
  #
  def initialize(seconds=0, parts=nil)
    parts, seconds = seconds, 0 if Hash === seconds

    given = Hash.new(0)
    given[:seconds] = seconds
    (parts || {}).each do |name, number|
      raise TypeError, "not a number -- #{number.inspect}" unless Numeric === number
      given[Duration.unit(name)] += number
    end
    raise TypeError, "not a number -- #{seconds.inspect}" unless Numeric === given[:seconds]

    # Only whole numbers of a unit are kept as that unit. The rest, as
    # with half an hour, is kept as seconds.
    UNITS.each_key do |unit|
      next if unit == :seconds
      number = given[unit]
      next if number.integer?
      whole = number.truncate
      given[:seconds] += (number - whole) * UNITS[unit]
      given[unit] = whole
    end

    seconds = given[:seconds]
    given[:seconds] = seconds.numerator if Rational === seconds && seconds.denominator == 1

    @parts = {}
    UNITS.each_key do |unit|
      @parts[unit] = given[unit] unless given[unit] == 0
    end
    @parts.freeze

    @value = @parts.sum{ |unit, number| number * UNITS[unit] }
  end

  # The number of seconds.
  attr :value

  # The units the duration is made of, as a Hash, largest first.
  #
  #     (1.day + 2.hours).parts   #=> {days: 1, hours: 2}
  #
  attr :parts

  def to_i ; @value.to_i ; end
  def to_f ; @value.to_f ; end
  def to_r ; @value.to_r ; end

  alias_method :to_int, :to_i

  # The number of seconds, as a string.
  def to_s
    @value.to_s
  end

  # The duration in words: "1 day and 2 hours".
  def inspect
    return "0 seconds" if @parts.empty?
    words = @parts.map do |unit, number|
      "#{number} #{number == 1 ? unit.to_s.chomp('s') : unit}"
    end
    case words.size
    when 1 then words[0]
    when 2 then words.join(' and ')
    else        words[0..-2].join(', ') + ', and ' + words[-1]
    end
  end

  # The time this long after a time or date, by default after now.
  def since(time = ::Time.now)
    months  = @parts.fetch(:years, 0) * 12 + @parts.fetch(:months, 0)
    days    = @parts.fetch(:weeks, 0) * 7  + @parts.fetch(:days, 0)
    seconds = @parts.fetch(:hours, 0) * 3600 + @parts.fetch(:minutes, 0) * 60 + @parts.fetch(:seconds, 0)

    if ::Time === time
      time = Duration.shift_time(time, months, days) unless months == 0 && days == 0
      seconds == 0 ? time : time + seconds
    elsif defined?(::Date) && ::Date === time
      # a Date or DateTime
      time = time >> months unless months == 0
      time = time + days    unless days == 0
      if seconds == 0
        time
      elsif time.respond_to?(:hour)
        time + seconds.to_r / 86400
      else
        time.to_time + seconds
      end
    else
      raise TypeError, "not a time or date -- #{time.inspect}"
    end
  end

  alias_method :from_now, :since
  alias_method :after, :since

  # The time this long before a time or date, by default before now.
  def ago(time = ::Time.now)
    (-self).since(time)
  end

  alias_method :before, :ago
  alias_method :until, :ago

  def +(other)
    case other
    when Duration
      Duration.new(@parts.merge(other.parts){ |unit, a, b| a + b })
    when Numeric
      Duration.new(@parts.merge(:seconds => @parts.fetch(:seconds, 0) + other))
    else
      raise TypeError, "#{other.class} can't be added to a Duration"
    end
  end

  def -(other)
    case other
    when Duration, Numeric
      self + (-other)
    else
      raise TypeError, "#{other.class} can't be subtracted from a Duration"
    end
  end

  # A duration so many times as long.
  def *(number)
    raise TypeError, "a Duration can't be multiplied by #{number.class}" unless Numeric === number
    Duration.new(@parts.transform_values{ |n| n * number })
  end

  # Divided by a number, a duration that much shorter. Divided by a
  # duration, how many times it goes into this one.
  #
  #     1.hour / 2            #=> 1800 seconds
  #     1.hour / 15.minutes   #=> 4
  #
  def /(other)
    case other
    when Duration
      @value / other.value
    when Numeric
      Duration.new(@parts.transform_values{ |n| n.quo(other) })
    else
      raise TypeError, "a Duration can't be divided by #{other.class}"
    end
  end

  # The quotient and remainder of the number of seconds, as numbers. It
  # is what lets `sleep` take a duration.
  def divmod(other)
    @value.divmod(Duration === other ? other.value : other)
  end

  def -@
    Duration.new(@parts.transform_values{ |n| -n })
  end

  def +@
    self
  end

  # A duration equals another of the same number of seconds, and that
  # number.
  def ==(other)
    case other
    when Duration then @value == other.value
    when Numeric  then @value == other
    else false
    end
  end

  def <=>(other)
    case other
    when Duration then @value <=> other.value
    when Numeric  then @value <=> other
    end
  end

  def eql?(other)
    Duration === other && @value.eql?(other.value)
  end

  def hash
    @value.hash
  end

  # Lets a number come first: `2 * 3.hours`.
  def coerce(number)
    [Scalar.new(number), self]
  end

  # Broken down into units, largest first. By default they are days,
  # hours, minutes and seconds. What is left over after the smallest is
  # dropped.
  #
  #     d = 100000.seconds
  #     d.to_h                     #=> {days: 1, hours: 3, minutes: 46, seconds: 40}
  #     d.to_h(:weeks, :days)      #=> {weeks: 0, days: 1}
  #
  def to_h(*units)
    units = [:days, :hours, :minutes, :seconds] if units.empty?
    units = units.flatten.map{ |name| Duration.unit(name) }
    units = UNITS.keys & units

    sign = @value < 0 ? -1 : 1
    rest = @value.abs
    hash = {}
    units.each do |unit|
      count, rest = rest.divmod(UNITS[unit])
      hash[unit] = sign * count.to_i
    end
    hash
  end

  # The numbers of #to_h, in the same order.
  #
  #     100000.seconds.to_a   #=> [1, 3, 46, 40]
  #
  def to_a(*units)
    to_h(*units).values
  end

  UNITS.each do |unit, seconds|
    define_method("in_#{unit}"){ @value / seconds.to_f }
  end

  # Format the duration. The units named in the format are the ones it is
  # broken down into, so with no `%d`, the hours go past 24.
  #
  #     %y  years         %h  hours
  #     %w  weeks         %m  minutes
  #     %d  days          %s  seconds
  #     %t  the whole duration in seconds
  #     %%  a percent sign
  #
  # A width can be given, with a zero to fill with zeros.
  #
  #     d = 100000.seconds
  #     d.strftime('%d days, %h hours')   #=> "1 days, 3 hours"
  #     d.strftime('%h:%02m:%02s')        #=> "27:46:40"
  #
  def strftime(format)
    pattern = /%(-?0?\d*)([ywdhmst%])/
    units = format.scan(pattern).map{ |_, letter| DIRECTIVES[letter] }.compact.uniq
    parts = units.empty? ? {} : to_h(*units)

    format.gsub(pattern) do
      width, letter = $1, $2
      case letter
      when '%' then '%'
      when 't' then "%#{width}d" % to_i
      else          "%#{width}d" % parts[DIRECTIVES[letter]]
      end
    end
  end

  DIRECTIVES = {
    'y' => :years, 'w' => :weeks, 'd' => :days,
    'h' => :hours, 'm' => :minutes, 's' => :seconds
  }.freeze

  # Stands for a number that comes before a duration: `2 * 3.hours`.
  class Scalar
    def initialize(number)
      @number = number
    end

    def +(duration)   ; Duration.new(@number) + duration ; end
    def -(duration)   ; Duration.new(@number) - duration ; end
    def *(duration)   ; duration * @number ; end
    def /(duration)   ; @number / duration.value ; end
    def <=>(duration) ; @number <=> duration.value ; end
  end

  # Time#+ and Time#- for durations, so that months, years and days are
  # added by the calendar. Anything else is passed on.
  module TimeArithmetic
    def +(other)
      ::Duration === other ? other.since(self) : super
    end

    def -(other)
      ::Duration === other ? other.ago(self) : super
    end
  end

  # The methods for Numeric. They are included, so that methods Numeric
  # has of its own, as it does with ActiveSupport, come first.
  module NumericUnits
    UNITS.each_key do |unit|
      define_method(unit){ ::Duration.new(unit => self) }
      alias_method unit.to_s.chomp('s'), unit
    end

    # A fortnight is two weeks.
    def fortnights
      ::Duration.new(:weeks => self * 2)
    end
    alias_method :fortnight, :fortnights
  end

end

class Time
  prepend Duration::TimeArithmetic
end

class Numeric
  include Duration::NumericUnits
end
