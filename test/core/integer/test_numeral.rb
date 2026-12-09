covers 'facets/integer/numeral'

test_case Integer do

  method :numeral do

    test "zero" do
      0.numeral.assert == 'zero'
    end

    test "ones and teens" do
      [1, 9, 10, 11, 13, 19].map(&:numeral).assert ==
        %w[one nine ten eleven thirteen nineteen]
    end

    test "tens" do
      [20, 21, 42, 90, 99].map(&:numeral).assert ==
        %w[twenty twenty-one forty-two ninety ninety-nine]
    end

    test "hundreds" do
      100.numeral.assert == 'one hundred'
      101.numeral.assert == 'one hundred one'
      115.numeral.assert == 'one hundred fifteen'
      999.numeral.assert == 'nine hundred ninety-nine'
    end

    test "thousands and up" do
      1000.numeral.assert == 'one thousand'
      1001.numeral.assert == 'one thousand one'
      12_345.numeral.assert == 'twelve thousand three hundred forty-five'
      1_000_000.numeral.assert == 'one million'
      1_000_001.numeral.assert == 'one million one'
      2_000_300_000.numeral.assert == 'two billion three hundred thousand'
    end

    test "negative numbers" do
      -7.numeral.assert == 'minus seven'
      -1200.numeral.assert == 'minus one thousand two hundred'
    end

    test "the largest scale" do
      (10**33).numeral.assert == 'one decillion'
      (10**36 - 1).numeral.assert.start_with?('nine hundred ninety-nine decillion')
    end

    test "too large a number" do
      RangeError.assert.raised? do
        (10**36).numeral
      end
    end

  end

end
