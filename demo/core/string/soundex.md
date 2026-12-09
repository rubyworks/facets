## String#soundex

    require 'facets/string/soundex'

The Soundex code of a word is its first letter and three digits for the
consonants that follow.

    "Ruby".soundex.assert == "R100"

Words that sound alike have the same code.

    "Robert".soundex.assert == "R163"
    "Rupert".soundex.assert == "R163"

An empty string has no code, nor has one that is not all letters.

    "".soundex.assert == nil
    "R2D2".soundex.assert == nil

