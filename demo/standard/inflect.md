## Inflect

    require 'facets/inflect'

Inflect gives the plural and the singular of English nouns.

    "boy".plural.assert == "boys"
    "tomato".plural.assert == "tomatoes"
    "goose".plural.assert == "geese"

    "boys".singular.assert == "boy"
    "tomatoes".singular.assert == "tomato"
    "geese".singular.assert == "goose"

Some words have no plural.

    "sheep".plural.assert == "sheep"

An irregular word is found at the end of a compound.

    "foo_child".plural.assert == "foo_children"

More words and endings can be added.

    Inflect.word 'demoword', 'demowordi'

    "demoword".plural.assert == "demowordi"
    "demowordi".singular.assert == "demoword"

