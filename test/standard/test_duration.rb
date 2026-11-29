covers 'facets/duration'

require 'date'

test_case Duration do

  class_method :new do

    test "from a number of seconds" do
      Duration.new(90).to_i.assert == 90
      Duration.new(90).parts.assert == {:seconds => 90}
    end

    test "from parts" do
      d = Duration.new(:hours => 1, :minutes => 30)
      d.to_i.assert == 5400
      d.parts.assert == {:hours => 1, :minutes => 30}
    end

    test "unit names can be singular, or strings" do
      Duration.new(:hour => 1, 'Minutes' => 30).to_i.assert == 5400
    end

    test "an unknown unit is an error" do
      ArgumentError.assert.raised?{ Duration.new(:eons => 1) }
    end

    test "something that is not a number is an error" do
      TypeError.assert.raised?{ Duration.new("90") }
      TypeError.assert.raised?{ Duration.new(:hours => "1") }
    end

    test "only whole numbers of a unit are kept as that unit" do
      Duration.new(:hours => 1.5).parts.assert == {:hours => 1, :seconds => 1800.0}
      Duration.new(:days => Rational(3, 2)).parts.assert == {:days => 1, :seconds => 43200}
    end

  end

  class_method :[] do

    test "is the same as new" do
      Duration[90].assert == Duration.new(90)
      Duration[:hours => 2].assert == Duration.new(:hours => 2)
    end

  end

  method :to_i do

    test "is the number of seconds" do
      2.hours.to_i.assert == 7200
      1.day.to_i.assert == 86400
      1.week.to_i.assert == 604800
      1.fortnight.to_i.assert == 1209600
    end

    test "a month and a year are their averages" do
      1.month.to_i.assert == 2629746
      1.year.to_i.assert == 31556952
    end

  end

  method :to_f do

    test "is the number of seconds as a float" do
      0.5.seconds.to_f.assert == 0.5
      1.minute.to_f.assert == 60.0
    end

  end

  method :to_s do

    test "is the number of seconds" do
      2.hours.to_s.assert == "7200"
    end

  end

  method :inspect do

    test "is in words" do
      2.hours.inspect.assert == "2 hours"
      1.hour.inspect.assert == "1 hour"
      (1.day + 2.hours).inspect.assert == "1 day and 2 hours"
      (1.year + 2.months + 3.days).inspect.assert == "1 year, 2 months, and 3 days"
      0.seconds.inspect.assert == "0 seconds"
    end

  end

  method :parts do

    test "are the units it was made from, largest first" do
      (2.hours + 1.day).parts.assert == {:days => 1, :hours => 2}
      (1.hour + 1.hour).parts.assert == {:hours => 2}
    end

  end

  method :== do

    test "durations of the same number of seconds are equal" do
      1.day.assert == 24.hours
      1.month.refute == 30.days
    end

    test "a duration equals its number of seconds" do
      2.hours.assert == 7200
      (7200 == 2.hours).assert == true
      (2.hours == "7200").assert == false
    end

  end

  method :eql? do

    test "is true only of durations" do
      1.day.assert.eql?(24.hours)
      1.day.refute.eql?(86400)
      {1.day => :a}[24.hours].assert == :a
    end

  end

  method :<=> do

    test "compares by the number of seconds" do
      (1.day <=> 25.hours).assert == -1
      (1.day <=> 86400).assert == 0
      [3.hours, 1.day, 20.minutes].sort.assert == [20.minutes, 3.hours, 1.day]
      1.hour.assert.between?(59.minutes, 61.minutes)
    end

  end

  method :+ do

    test "adds durations, keeping their parts" do
      (1.day + 12.hours).to_i.assert == 129600
      (1.month + 1.day).parts.assert == {:months => 1, :days => 1}
    end

    test "a number is added as seconds" do
      (1.minute + 30).to_i.assert == 90
      (10 + 5.seconds).to_i.assert == 15
    end

    test "anything else is an error" do
      TypeError.assert.raised?{ 1.minute + "30" }
    end

  end

  method :- do

    test "subtracts durations and numbers" do
      (1.hour - 20.minutes).to_i.assert == 2400
      (1.minute - 30).to_i.assert == 30
      (100 - 1.minute).to_i.assert == 40
    end

  end

  method :* do

    test "multiplies by a number, either way round" do
      (1.hour * 2).assert == 2.hours
      (2 * 3.hours).assert == 6.hours
      (2 * 3.hours).parts.assert == {:hours => 6}
    end

    test "not by a duration" do
      TypeError.assert.raised?{ 1.hour * 1.hour }
    end

  end

  method :/ do

    test "by a number gives a duration" do
      (1.hour / 2).assert == 30.minutes
      (1.hour / 2).assert.is_a?(Duration)
    end

    test "by a duration gives a number" do
      (1.hour / 15.minutes).assert == 4
    end

  end

  method :divmod do

    test "gives numbers" do
      90.seconds.divmod(60).assert == [1, 30]
      90.seconds.divmod(1.minute).assert == [1, 30]
    end

    test "lets sleep take a duration" do
      started = Time.now
      sleep 0.01.seconds
      (Time.now - started).assert >= 0.01
    end

  end

  method :-@ do

    test "negates every part" do
      (-(1.day + 2.hours)).parts.assert == {:days => -1, :hours => -2}
      (+1.day).assert == 1.day
    end

  end

  method :since do

    test "adds to a time" do
      t = Time.utc(2026, 1, 31, 12)
      2.hours.since(t).assert == Time.utc(2026, 1, 31, 14)
      3.days.since(t).assert == Time.utc(2026, 2, 3, 12)
      1.week.from_now(t).assert == Time.utc(2026, 2, 7, 12)
      90.minutes.after(t).assert == Time.utc(2026, 1, 31, 13, 30)
    end

    test "a month goes by the calendar" do
      1.month.since(Time.utc(2026, 1, 15)).assert == Time.utc(2026, 2, 15)
      1.month.since(Time.utc(2026, 1, 31)).assert == Time.utc(2026, 2, 28)
      1.month.since(Time.utc(2024, 1, 31)).assert == Time.utc(2024, 2, 29)
      13.months.since(Time.utc(2025, 12, 31)).assert == Time.utc(2027, 1, 31)
    end

    test "a year goes by the calendar" do
      1.year.since(Time.utc(2026, 5, 5)).assert == Time.utc(2027, 5, 5)
      1.year.since(Time.utc(2024, 2, 29)).assert == Time.utc(2025, 2, 28)
    end

    test "months come first, then days, then the rest" do
      d = 1.month + 2.days + 3.hours
      d.since(Time.utc(2026, 1, 30, 12)).assert == Time.utc(2026, 3, 2, 15)
    end

    test "the default is now" do
      (1.hour.since - Time.now).assert.between?(3599, 3601)
    end

    test "keeps a fixed offset from UTC" do
      t = Time.new(2026, 1, 31, 12, 0, 0, "+09:00")
      r = 1.month.since(t)
      r.assert == Time.new(2026, 2, 28, 12, 0, 0, "+09:00")
      r.utc_offset.assert == 32400
    end

    test "a day keeps the time of day when the clocks change, and 24 hours does not" do
      zone = ENV['TZ']
      begin
        ENV['TZ'] = 'America/New_York'
        t = Time.local(2026, 3, 7, 12)   # the clocks go forward on the 8th
        r = 1.day.since(t)
        [r.day, r.hour].assert == [8, 12]
        r = 24.hours.since(t)
        [r.day, r.hour].assert == [8, 13]
      ensure
        ENV['TZ'] = zone
      end
    end

    test "adds to a date" do
      3.days.since(Date.new(2026, 1, 31)).assert == Date.new(2026, 2, 3)
      1.month.since(Date.new(2026, 1, 31)).assert == Date.new(2026, 2, 28)
    end

    test "hours added to a date give a time" do
      r = 2.hours.since(Date.new(2026, 1, 1))
      r.assert.is_a?(Time)
      [r.day, r.hour].assert == [1, 2]
    end

    test "adds to a date and time" do
      r = 2.hours.since(DateTime.new(2026, 1, 1))
      r.assert == DateTime.new(2026, 1, 1, 2)
    end

    test "anything else is an error" do
      TypeError.assert.raised?{ 1.day.since(5) }
    end

    test "Time#+ adds a duration by the calendar" do
      t = Time.utc(2026, 1, 31, 12)
      (t + 1.month).assert == 1.month.since(t)
      (t + 1.month).assert == Time.utc(2026, 2, 28, 12)
      (t + 90.minutes).assert == Time.utc(2026, 1, 31, 13, 30)
    end

    test "Time#+ still adds a number" do
      1.second.since(Time.utc(2026, 1, 1))
      (Time.utc(2026, 1, 1) + 60).assert == Time.utc(2026, 1, 1, 0, 1)
    end

  end

  method :ago do

    test "subtracts from a time" do
      t = Time.utc(2026, 3, 31, 12)
      3.days.ago(t).assert == Time.utc(2026, 3, 28, 12)
      1.month.ago(t).assert == Time.utc(2026, 2, 28, 12)
      1.hour.before(t).assert == Time.utc(2026, 3, 31, 11)
      1.hour.until(t).assert == Time.utc(2026, 3, 31, 11)
    end

    test "the default is now" do
      (Time.now - 1.hour.ago).assert.between?(3599, 3601)
    end

    test "subtracts from a date" do
      1.year.ago(Date.new(2024, 2, 29)).assert == Date.new(2023, 2, 28)
    end

    test "Time#- subtracts a duration by the calendar" do
      t = Time.utc(2026, 3, 31, 12)
      (t - 1.month).assert == 1.month.ago(t)
      (t - 1.month).assert == Time.utc(2026, 2, 28, 12)
      (t - 3.days).assert == Time.utc(2026, 3, 28, 12)
    end

    test "Time#- still subtracts a number or a time" do
      1.second.ago(Time.utc(2026, 1, 1))
      (Time.utc(2026, 1, 1, 0, 1) - 60).assert == Time.utc(2026, 1, 1)
      (Time.utc(2026, 1, 2) - Time.utc(2026, 1, 1)).assert == 86400.0
    end

  end

  method :to_h do

    test "breaks it down into days, hours, minutes and seconds" do
      100000.seconds.to_h.assert == {:days => 1, :hours => 3, :minutes => 46, :seconds => 40}
    end

    test "or into the units asked for, largest first" do
      d = 100000.seconds
      d.to_h(:hours, :minutes).assert == {:hours => 27, :minutes => 46}
      d.to_h(:minute, :hour).assert == {:hours => 27, :minutes => 46}
      d.to_h(:weeks, :days).assert == {:weeks => 0, :days => 1}
      d.to_h([:seconds]).assert == {:seconds => 100000}
    end

    test "a negative duration has negative numbers" do
      (-90.minutes).to_h(:hours, :minutes).assert == {:hours => -1, :minutes => -30}
    end

  end

  method :to_a do

    test "is the numbers of to_h" do
      100000.seconds.to_a.assert == [1, 3, 46, 40]
      (8.days + 1.second).to_a(:week, :day, :hour, :minute, :second).assert == [1, 1, 0, 0, 1]
    end

  end

  method :in_hours do

    test "is the whole duration in that unit" do
      90.minutes.in_hours.assert == 1.5
      36.hours.in_days.assert == 1.5
      1.hour.in_minutes.assert == 60.0
      1.minute.in_seconds.assert == 60.0
      14.days.in_weeks.assert == 2.0
    end

  end

  method :strftime do

    test "the units named are the ones it is broken down into" do
      d = 100000.seconds
      d.strftime('%d:%h:%m:%s').assert == "1:3:46:40"
      d.strftime('%h:%m:%s').assert == "27:46:40"
      d.strftime('%m minutes').assert == "1666 minutes"
    end

    test "a width fills with spaces or zeros" do
      d = 3725.seconds
      d.strftime('%h:%02m:%02s').assert == "1:02:05"
      d.strftime('%3h|').assert == "  1|"
    end

    test "the total and a percent sign" do
      90.seconds.strftime('%t seconds, 100%%').assert == "90 seconds, 100%"
    end

    test "weeks and years" do
      (8.days).strftime('%w week, %d day').assert == "1 week, 1 day"
      (2.years).strftime('%y').assert == "2"
    end

  end

  method :coerce do

    test "lets a number come first" do
      (2 * 1.hour).assert == 2.hours
      (10 + 5.seconds).assert == 15.seconds
      (7200 / 1.hour).assert == 2
      (1 <=> 1.second).assert == 0
    end

  end

end

test_case Numeric do

  method :hours do

    test "every unit has a plural and a singular" do
      [:second, :minute, :hour, :day, :week, :fortnight, :month, :year].each do |unit|
        1.send(unit).assert.is_a?(Duration)
        2.send("#{unit}s").assert == 1.send(unit) * 2
      end
      1.hours.assert == 1.hour
    end

    test "floats and rationals have them" do
      1.5.hours.to_i.assert == 5400
      Rational(1, 2).hours.assert == 30.minutes
    end

  end

end
