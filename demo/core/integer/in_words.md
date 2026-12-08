## Integer#in_words

    require 'facets/integer/in_words'

Spell a number out in English words.

    0.in_words.assert == 'zero'
    42.in_words.assert == 'forty-two'
    115.in_words.assert == 'one hundred fifteen'
    12_345.in_words.assert == 'twelve thousand three hundred forty-five'

A negative number is "minus".

    -7.in_words.assert == 'minus seven'

