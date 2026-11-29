class String

  # Levenshtein distance algorithm implementation for Ruby, with UTF-8 support.
  #
  # The Levenshtein distance is a measure of how similar two strings s and t are,
  # calculated as the number of deletions/insertions/substitutions needed to
  # transform s into t. The greater the distance, the more the strings differ.
  #
  # The Levenshtein distance is also sometimes referred to as the
  # easier-to-pronounce-and-spell 'edit distance'.
  #
  # Calculate the Levenshtein distance between two strings +self+ and +str2+.
  # The strings are compared character by character, by codepoint. If +str2+
  # is in another encoding, it is first converted to the encoding of +self+.
  #
  # When using Unicode text, be aware that this algorithm does not perform normalisation.
  # If there is a possibility of different normalised forms being used, normalisation
  # should be performed beforehand.
  #
  # CREDIT: Paul Battley
  def edit_distance(str2)
    str1 = self

    if str2.encoding != str1.encoding
      str2 = str2.encode(str1.encoding.name)
    end

    s = str1.codepoints.to_a
    t = str2.codepoints.to_a

    n = s.length
    m = t.length

    return m if (0 == n)
    return n if (0 == m)

    d = (0..m).to_a
    x = nil

    (0...n).each do |i|
      e = i+1
      (0...m).each do |j|
        cost = (s[i] == t[j]) ? 0 : 1
        x = [
          d[j+1] + 1, # insertion
          e + 1,      # deletion
          d[j] + cost # substitution
        ].min
        d[j] = e
        e = x
      end
      d[m] = x
    end

    return x
  end

end


