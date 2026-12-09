class String

  # The Soundex code of a word: its first letter and three digits for
  # the consonants that follow, so that words which sound alike in
  # English have the same code.
  #
  #   "Robert".soundex   #=> "R163"
  #   "Rupert".soundex   #=> "R163"
  #   "Ruby".soundex     #=> "R100"
  #
  # This is the algorithm as Knuth gives it in volume 3 of The Art of
  # Computer Programming, in which H and W separate letters as vowels do.
  #
  # Returns nil if the string is empty or has anything but letters A to Z
  # in it.
  #
  # CREDIT: Michael Neumann, Trans

  def soundex
    word = upcase
    return nil unless word.match?(/\A[A-Z]+\z/)

    codes = word.tr("AEIOUYWHBPFVCSKGJQXZDTLMNR", "00000000111122222222334556")
    code  = word[0].dup
    last  = codes[0]

    codes[1..-1].each_char do |c|
      break if code.size == 4
      if c == "0"
        last = nil
      elsif c != last
        code << c
        last = c
      end
    end

    code.ljust(4, "0")
  end

end
