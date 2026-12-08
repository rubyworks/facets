## Integer#numeral

    require 'facets/integer/numeral'

Spell a number out in English words.

    0.numeral.assert == 'zero'
    42.numeral.assert == 'forty-two'
    115.numeral.assert == 'one hundred fifteen'
    12_345.numeral.assert == 'twelve thousand three hundred forty-five'

A negative number is "minus".

    -7.numeral.assert == 'minus seven'

