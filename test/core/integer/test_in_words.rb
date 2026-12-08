covers 'facets/integer/in_words'

test_case Integer do

  method :in_words do

    test "zero" do
      0.in_words.assert == 'zero'
    end

    test "ones and teens" do
      [1, 9, 10, 11, 13, 19].map(&:in_words).assert ==
        %w[one nine ten eleven thirteen nineteen]
    end

    test "tens" do
      [20, 21, 42, 90, 99].map(&:in_words).assert ==
        %w[twenty twenty-one forty-two ninety ninety-nine]
    end

    test "hundreds" do
      100.in_words.assert == 'one hundred'
      101.in_words.assert == 'one hundred one'
      115.in_words.assert == 'one hundred fifteen'
      999.in_words.assert == 'nine hundred ninety-nine'
    end

    test "thousands and up" do
      1000.in_words.assert == 'one thousand'
      1001.in_words.assert == 'one thousand one'
      12_345.in_words.assert == 'twelve thousand three hundred forty-five'
      1_000_000.in_words.assert == 'one million'
      1_000_001.in_words.assert == 'one million one'
      2_000_300_000.in_words.assert == 'two billion three hundred thousand'
    end

    test "negative numbers" do
      -7.in_words.assert == 'minus seven'
      -1200.in_words.assert == 'minus one thousand two hundred'
    end

    test "the largest scale" do
      (10**33).in_words.assert == 'one decillion'
      (10**36 - 1).in_words.assert.start_with?('nine hundred ninety-nine decillion')
    end

    test "too large a number" do
      RangeError.assert.raised? do
        (10**36).in_words
      end
    end

  end

end
