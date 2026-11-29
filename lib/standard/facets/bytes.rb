require 'facets/numeric/strfbytes'

class Numeric

  # = Numeric::Bytes
  #
  # Adds methods to Numeric for sizes in bytes. Each unit is 1024 of the
  # one before, and the result is a number of bytes.
  #
  #     1.kilobyte            #=> 1024
  #     2.megabytes           #=> 2097152
  #     1.5.gigabytes         #=> 1610612736.0
  #     512.bytes             #=> 512
  #
  # To show a number of bytes in the largest unit that fits, there is
  # Numeric#strfbytes, which is loaded along with these.
  #
  #     2.megabytes.strfbytes   #=> "2.00 MB"
  #
  # The names and results are those of ActiveSupport. The methods are
  # included, so that where ActiveSupport has defined them on Numeric
  # itself, its own are the ones used.
  #
  # For the prefixes on their own (`2.mebi`, `1.kilo`), see
  # facets/multipliers.
  #
  # Thanks to Rich Kilmer and bytes.rb, where these began.

  module Bytes

    # The units, each 1024 of the one before.
    UNITS = [
      :kilobytes, :megabytes, :gigabytes, :terabytes,
      :petabytes, :exabytes, :zettabytes, :yottabytes
    ].freeze

    # A number of bytes is itself.
    def bytes
      self
    end
    alias_method :byte, :bytes

    UNITS.each_with_index do |unit, index|
      size = 1024 ** (index + 1)
      define_method(unit){ self * size }
      alias_method unit.to_s.chomp('s'), unit
    end

  end

  include Bytes
end
