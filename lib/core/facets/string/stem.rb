class String

  # The Porter stemming algorithm, by Martin Porter.
  #
  #   Porter, 1980, An algorithm for suffix stripping, Program, Vol. 14,
  #   no. 3, pp 130-137.
  #
  # The algorithm is in the public domain. This Ruby version is based
  # on Ray Pereda's stemmable.rb (2003), itself from the Perl version.
  #
  module PorterStemmer

    STEP_2 = {
      'ational' => 'ate', 'tional' => 'tion', 'enci' => 'ence', 'anci' => 'ance',
      'izer' => 'ize', 'bli' => 'ble', 'alli' => 'al', 'entli' => 'ent',
      'eli' => 'e', 'ousli' => 'ous', 'ization' => 'ize', 'ation' => 'ate',
      'ator' => 'ate', 'alism' => 'al', 'iveness' => 'ive', 'fulness' => 'ful',
      'ousness' => 'ous', 'aliti' => 'al', 'iviti' => 'ive', 'biliti' => 'ble',
      'logi' => 'log'
    }.freeze

    STEP_3 = {
      'icate' => 'ic', 'ative' => '', 'alize' => 'al', 'iciti' => 'ic',
      'ical' => 'ic', 'ful' => '', 'ness' => ''
    }.freeze

    STEP_2_RE = /(ational|tional|enci|anci|izer|bli|alli|entli|eli|ousli|ization|ation|ator|alism|iveness|fulness|ousness|aliti|iviti|biliti|logi)$/

    STEP_3_RE = /(icate|ative|alize|iciti|ical|ful|ness)$/

    STEP_4_RE = /(al|ance|ence|er|ic|able|ible|ant|ement|ment|ent|ou|ism|ate|iti|ous|ive|ize)$/

    C  = "[^aeiou]"             # consonant
    V  = "[aeiouy]"             # vowel
    CC = "#{C}(?>[^aeiouy]*)"   # consonant sequence
    VV = "#{V}(?>[aeiou]*)"     # vowel sequence

    MGR0 = /^(#{CC})?#{VV}#{CC}/               # [cc]vvcc... is m>0
    MEQ1 = /^(#{CC})?#{VV}#{CC}(#{VV})?$/      # [cc]vvcc[vv] is m=1
    MGR1 = /^(#{CC})?#{VV}#{CC}#{VV}#{CC}/     # [cc]vvccvvcc... is m>1

    VOWEL_IN_STEM = /^(#{CC})?#{V}/            # vowel in stem
    CVC           = /^#{CC}#{V}[^aeiouwxy]$/   # consonant, vowel, consonant

    # The stem of a word, which is expected in lower case.
    def self.stem(word)
      word = word.to_str.dup

      return word if word.length < 3

      # map initial y to Y so that the patterns never treat it as vowel
      word[0] = 'Y' if word[0] == 'y'

      # Step 1a
      if word =~ /(ss|i)es$/
        word = $` + $1
      elsif word =~ /([^s])s$/
        word = $` + $1
      end

      # Step 1b
      if word =~ /eed$/
        word.chop! if $` =~ MGR0
      elsif word =~ /(ed|ing)$/
        stem = $`
        if stem =~ VOWEL_IN_STEM
          word = stem
          case word
          when /(at|bl|iz)$/       then word << "e"
          when /([^aeiouylsz])\1$/ then word.chop!
          when CVC                 then word << "e"
          end
        end
      end

      # Step 1c
      if word =~ /y$/
        stem = $`
        word = stem + "i" if stem =~ VOWEL_IN_STEM
      end

      # Step 2
      if word =~ STEP_2_RE
        stem, suffix = $`, $1
        word = stem + STEP_2[suffix] if stem =~ MGR0
      end

      # Step 3
      if word =~ STEP_3_RE
        stem, suffix = $`, $1
        word = stem + STEP_3[suffix] if stem =~ MGR0
      end

      # Step 4
      if word =~ STEP_4_RE
        stem = $`
        word = stem if stem =~ MGR1
      elsif word =~ /(s|t)(ion)$/
        stem = $` + $1
        word = stem if stem =~ MGR1
      end

      # Step 5
      if word =~ /e$/
        stem = $`
        word = stem if stem =~ MGR1 || (stem =~ MEQ1 && stem !~ CVC)
      end

      word.chop! if word =~ /ll$/ && word =~ MGR1

      # and turn initial Y back to y
      word[0] = 'y' if word[0] == 'Y'

      word
    end

  end

  # The stem of an English word, by the Porter stemming algorithm:
  # the word with its common endings taken off, so that related words
  # come to the same thing.
  #
  #   "running".stem     #=> "run"
  #   "connected".stem   #=> "connect"
  #   "connection".stem  #=> "connect"
  #   "ponies".stem      #=> "poni"
  #
  # A stem is for matching words with one another and is often not a
  # word itself. The string is taken as a single word, and is stemmed
  # in lower case.
  #
  # @uncommon
  #   require 'facets/string/stem'
  #
  # CREDIT: Martin Porter, Ray Pereda

  def stem
    PorterStemmer.stem(downcase)
  end

end
