## Integer#to_words

    require 'facets/integer/to_words'

Spell a number out in English words.

    0.to_words.assert == 'zero'
    42.to_words.assert == 'forty-two'
    115.to_words.assert == 'one hundred fifteen'
    12_345.to_words.assert == 'twelve thousand three hundred forty-five'

A negative number is "minus".

    -7.to_words.assert == 'minus seven'

