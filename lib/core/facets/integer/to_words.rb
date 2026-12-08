class Integer

  # Scale names used by #to_words, by powers of a thousand.
  WORDS_SCALES = %w[
    thousand million billion trillion quadrillion quintillion sextillion
    septillion octillion nonillion decillion
  ].freeze

  # Names of zero to nineteen, used by #to_words.
  WORDS_ONES = %w[
    zero one two three four five six seven eight nine ten eleven twelve
    thirteen fourteen fifteen sixteen seventeen eighteen nineteen
  ].freeze

  # Names of the tens, used by #to_words.
  WORDS_TENS = %w[
    zero ten twenty thirty forty fifty sixty seventy eighty ninety
  ].freeze

  # The number spelled out in English words.
  #
  #   0.to_words        #=> "zero"
  #   42.to_words       #=> "forty-two"
  #   115.to_words      #=> "one hundred fifteen"
  #   -7.to_words       #=> "minus seven"
  #   1_000_001.to_words  #=> "one million one"
  #
  # The scales are the short ones, a billion being a thousand million,
  # and go up to decillions. A larger number raises a RangeError.
  #
  # CREDIT: Glenn P. Parker, Trans

  def to_words
    return WORDS_ONES[0] if zero?
    return "minus #{abs.to_words}" if negative?

    groups = digits(1000)
    if groups.size > WORDS_SCALES.size + 1
      raise RangeError, "number too large to spell out"
    end

    words = []
    groups.each_with_index do |n, i|
      next if n.zero?
      hundreds, rest = n.divmod(100)
      part = []
      part << "#{WORDS_ONES[hundreds]} hundred" if hundreds > 0
      if rest >= 20
        tens, ones = rest.divmod(10)
        part << (ones.zero? ? WORDS_TENS[tens] : "#{WORDS_TENS[tens]}-#{WORDS_ONES[ones]}")
      elsif rest > 0
        part << WORDS_ONES[rest]
      end
      part << WORDS_SCALES[i - 1] if i > 0
      words.unshift(part.join(' '))
    end
    words.join(' ')
  end

end
