covers 'facets/string/soundex'

test_case String do

  method :soundex do

    test "a word" do
      "Ruby".soundex.assert == "R100"
      "Robert".soundex.assert == "R163"
    end

    test "words that sound alike have the same code" do
      [%w[Euler Ellery E460], %w[Gauss Ghosh G200], %w[Hilbert Heilbronn H416],
       %w[Knuth Kant K530], %w[Lloyd Ladd L300], %w[Lukasiewicz Lissajous L222]].each do |a, b, code|
        a.soundex.assert == code
        b.soundex.assert == code
      end
    end

    test "case does not matter" do
      "robert".soundex.assert == "R163"
      "ROBERT".soundex.assert == "R163"
    end

    test "a short word is padded with zeros" do
      "A".soundex.assert == "A000"
      "Lee".soundex.assert == "L000"
    end

    test "a doubled or repeated sound counts once" do
      "Pfister".soundex.assert == "P236"
      "Jackson".soundex.assert == "J250"
    end

    test "nil for an empty string or one not all letters" do
      "".soundex.assert == nil
      "O'Hara".soundex.assert == nil
      "R2D2".soundex.assert == nil
    end

    test "the receiver is not changed" do
      s = "Robert".freeze
      s.soundex
      s.assert == "Robert"
    end

  end

end
