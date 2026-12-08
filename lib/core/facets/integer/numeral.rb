class Integer

  # Scale names used by #numeral, by powers of a thousand.
  NUMERAL_SCALES = %w[
    thousand million billion trillion quadrillion quintillion sextillion
    septillion octillion nonillion decillion
  ].freeze

  # Names of zero to nineteen, used by #numeral.
  NUMERAL_ONES = %w[
    zero one two three four five six seven eight nine ten eleven twelve
    thirteen fourteen fifteen sixteen seventeen eighteen nineteen
  ].freeze

  # Names of the tens, used by #numeral.
  NUMERAL_TENS = %w[
    zero ten twenty thirty forty fifty sixty seventy eighty ninety
  ].freeze

  # The number spelled out in English words.
  #
  #   0.numeral        #=> "zero"
  #   42.numeral       #=> "forty-two"
  #   115.numeral      #=> "one hundred fifteen"
  #   -7.numeral       #=> "minus seven"
  #   1_000_001.numeral  #=> "one million one"
  #
  # The scales are the short ones, a billion being a thousand million,
  # and go up to decillions. A larger number raises a RangeError.
  #
  # CREDIT: Glenn P. Parker, Trans

  def numeral
    return NUMERAL_ONES[0] if zero?
    return "minus #{abs.numeral}" if negative?

    groups = digits(1000)
    if groups.size > NUMERAL_SCALES.size + 1
      raise RangeError, "number too large to spell out"
    end

    words = []
    groups.each_with_index do |n, i|
      next if n.zero?
      hundreds, rest = n.divmod(100)
      part = []
      part << "#{NUMERAL_ONES[hundreds]} hundred" if hundreds > 0
      if rest >= 20
        tens, ones = rest.divmod(10)
        part << (ones.zero? ? NUMERAL_TENS[tens] : "#{NUMERAL_TENS[tens]}-#{NUMERAL_ONES[ones]}")
      elsif rest > 0
        part << NUMERAL_ONES[rest]
      end
      part << NUMERAL_SCALES[i - 1] if i > 0
      words.unshift(part.join(' '))
    end
    words.join(' ')
  end

end
