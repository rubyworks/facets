## String#stem

    require 'facets/string/stem'

The stem of an English word, by the Porter stemming algorithm.

    "running".stem.assert == "run"

Related words come to the same stem, which is what it is for.

    "connected".stem.assert == "connect"
    "connection".stem.assert == "connect"

A stem need not be a word.

    "ponies".stem.assert == "poni"

