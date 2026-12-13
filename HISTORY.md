# Facets Release History

## 4.3.0 / 2026-12-13

This release takes in the best of several retired gems. From English
and Language come text tools: paragraphs and sentences, numbers spelled
out, Soundex, the Porter stemmer, and plurals and singulars. `Duration`
and sizes in bytes, which Facets once gave to RichUnits, come back
rewritten. NoBacksies brings callback blocks, and Functor five
higher-order Enumerable methods. Every deprecation warning now says
what to use instead.

Changes:

* Additions

  * `String#paragraphs` splits a string at its blank lines:
    `"One.\n\nTwo.".paragraphs` is `["One.", "Two."]`.
  * `String#sentences` splits a string into sentences by their closing
    punctuation: `"It works. Does it? Yes!".sentences` is
    `["It works.", "Does it?", "Yes!"]`. It goes by punctuation alone, so
    an abbreviation such as "Dr." is taken for the end of a sentence.
  * `String#each_paragraph` and `String#each_sentence` iterate over them.
    All four load with `require 'facets'`. They come from the Language
    gem, rewritten.
  * `Duration`, loaded with `require 'facets/duration'`, is a length of
    time made from a number: `2.hours`, `1.day + 12.hours`, `3.days.ago`,
    `Time.now + 90.minutes`. Months and years follow the calendar, so a
    month after January 31 is the last day of February; days and weeks
    keep the time of day when the clocks change. A duration converts to
    and compares by its number of seconds, and `to_h` and `strftime`
    break it down into other units: `100000.seconds.strftime('%h:%02m:%02s')`
    is `"27:46:40"`. The names and results are those of ActiveSupport's
    durations, and where ActiveSupport is loaded its own Numeric methods
    are the ones used. `Time#+` and `Time#-` are extended, with a
    prepended module, to take a duration. An earlier Duration, by Matthew
    Harris, was once in Facets and went to the RichUnits gem with
    `times.rb`; this one is rewritten.
  * `Integer#numeral` spells a number out in English: `42.numeral` is
    `"forty-two"` and `-1200.numeral` is `"minus one thousand two
    hundred"`. It goes up to decillions and loads with `require 'facets'`.
    It comes from the English gem, where it stopped at billions;
    rewritten.
  * `facets/bytes`, loaded with `require 'facets/bytes'`, gives numbers
    sizes in bytes: `2.megabytes` is 2097152. The units run from
    `kilobytes` to `yottabytes`, each 1024 of the one before, with their
    singulars, and `bytes` is the number itself. The names and results
    are those of ActiveSupport, whose own methods are the ones used where
    it is loaded; `yottabytes` is an addition. An earlier `bytes.rb` in
    Facets, deprecated in 2.5.0 for the RichUnits gem, counted in bits,
    so that a byte was 8.
  * `Numeric#strfbytes` formats a number of bytes in the largest unit
    that fits: `3000000.strfbytes` is `"2.86 MB"`. A format string sets
    how the number is shown: `1536.strfbytes('%.0f')` is `"2 KB"`. The
    units are powers of 1024 and go up to YB. It comes from the RichUnits
    gem, where it stopped at TB.
  * `String#soundex` gives the Soundex code of a word, the same for
    words that sound alike: `"Robert".soundex` and `"Rupert".soundex`
    are both `"R163"`. It is the algorithm as Knuth gives it, and is nil
    for a string that is empty or not all letters. It loads with
    `require 'facets'` and comes from the English gem, rewritten.
  * `String#stem`, loaded with `require 'facets/string/stem'`, gives the
    stem of an English word by the Porter stemming algorithm:
    `"connected".stem` and `"connection".stem` are both `"connect"`. It
    comes from the English gem, where it was `stem_porter`.
  * `Inflect`, loaded with `require 'facets/inflect'`, gives the plural
    and singular of English nouns: `"goose".plural` is `"geese"` and
    `"tomatoes".singular` is `"tomato"`. Words and endings can be added
    with `Inflect.word` and `Inflect.rule`. `pluralize` and `singularize`
    are other names for the two, and where ActiveSupport is loaded its
    own are the ones used. It comes from the English gem, with these
    changes: an irregular word no longer applies to the end of a longer
    word, so that "price" is not treated as "rice" nor "human" as "man";
    words ending in a, as "camera" and "delta", take an s, where they
    became "camerum" and "deltum"; capitals are kept; and a rule added
    after the first use takes effect.
  * `NoBacksies`, loaded with `require 'facets/no_backsies'`, adds to
    Ruby's callback methods with blocks, without redefining them:
    `callback(:method_added){ |name| ... }` in a class that includes
    `NoBacksies`. Options use a callback once (`:once`) or keep it from
    calling itself (`:safe`). It comes from the NoBacksies gem, where the
    module to include was `NoBacksies::Callbacks`; that name still works.
    Three things are fixed. `super` is called once after the callbacks,
    and also when there are none; before, it was called once for each
    callback. A callback added in a subclass is no longer added to its
    superclass. And a missing constant is an error again unless a
    `const_missing` callback supplies it, whose value is now returned.
  * Five higher-order Enumerable methods, which return a Functor that
    takes the next message. `accrue` is a form of `inject`:
    `[1,2,3].accrue.+` is 6, and unlike `inject(:sym)` it passes
    arguments and a block on, as in `hashes.accrue.merge { ... }`.
    `where` is a form of `select`: `[1,2,3].where > 1` is `[2,3]`.
    `having` selects by an attribute: `people.having.age >= 18`. `all`
    and `any` are forms of `all?` and `any?`: `[1,2,3].all > 0` is true.
    `accrue` loads with `require 'facets'`. The other four must be
    required on their own (`require 'facets/enumerable/where'`), as
    `where`, `having` and `all` are ActiveRecord query names. A Functor
    answers `==` itself, so test equality with `eql?`:
    `[1,2,3].where.eql?(2)`. They come from the Functor project, which
    is retired; its `having` no longer loaded and is fixed.

* Bug fixes

  * `Kernel#not` dropped the block: `[1,2].not.any? { |x| x > 5 }` was
    false. It now passes the block on and gives true.
  * `Time#shift` by months or years gave a day in the following month
    when the new month was too short: a month after January 31 was March
    3, and a year after February 29 was March 1. It now gives the last
    day of the month, and so do `Time#ago`, `#hence`, `#in` and `#less`.

* Deprecations

  * Every deprecation warning now says what to use instead.
    `Kernel#load_relative` names `load(File.expand_path(path, __dir__))`
    and `require_relative`, and `facets/load_monitor`, which no longer
    does anything, names `$LOADED_FEATURES`.
  * Three old names, deprecated until now only in comments, now warn,
    and will be removed after 2027-09-30: `Enumerable#cluster_by` (use
    `#organize_by`), `Enumerable#map_detect` (use `#find_yield`) and
    `Array#collisions` (use `#commonality`).

* Housekeeping

  * Removed the last code for Ruby 1.8, in `String#edit_distance`,
    `Kernel#object_hexid` and `Kernel#hierarchical_send`. Nothing changes
    on a supported Ruby.

## 4.2.0 / 2026-11-17

This release brings back four libraries that began in Facets and were
later kept as gems of their own: number bases (Radix), object
introspection (Instance, now `Mirror`), parametric mixins (Paramix) and
string masks (Strmask). The number bases load with `require 'facets'`;
the other three are loaded on request.

Changes:

* Additions

  * `Integer#to_base` and `String#from_base` convert to and from any base
    from 2 to 62, or with your own digits: `255.to_base(62)` is `"47"`,
    and `"47".from_base(62)` is 255. Ruby's `to_s` and `to_i` stop at
    base 36; up to there, `to_base` gives the same result as `to_s`, and
    `from_base` the same as `to_i` for valid input. Unlike `to_i`,
    `from_base` raises `ArgumentError` for a character that isn't a digit.
    In base 256 the digits are bytes: `256.to_base(256)` is `"\x01\x00"`,
    a binary string, and `from_base(256)` reads a string's bytes.
  * Given an array, `to_base` gives an array, with no limit on the base.
    An array holding a number is the base, and the result is the digit
    values: `1000.to_base([100])` is `[10, 0]`. Any other array is the
    digits, which can be any objects: `5.to_base([:zero, :one])` is
    `[:one, :zero, :one]`.
  * `Array#from_base` turns such an array back into a number, given the
    same base: `[10, 0].from_base([100])` is 1000, and
    `[1, 0].from_base(256)` is 256. All three load with
    `require 'facets'`, and are based on the Radix gem.
  * `String#margin` takes a `:flush` option, which gives every line the
    same margin and doesn't keep their relative indentation:
    `"abc\n    xyz".margin(2, flush: true)` is `"  abc\n  xyz"`. This is
    what `String#tab`, removed in 3.1.0, used to do; `String#tabto` is
    `margin(n, lead: true)`.
  * `Mirror`, loaded with `require 'facets/mirror'`, looks at an object
    from the outside: `obj.mirror.to_h` gives its instance variables as a
    hash, and the mirror also gets and sets them, and gives the object's
    class and methods. It calls Ruby's own reflection methods, so it gives
    the true answers even for an object that redefines `class` or
    `instance_variables`, or a `BasicObject` that has neither. The class
    is `Kernel::Mirror`, so an application's own `Mirror` class takes
    precedence instead of clashing. Based on the Instance gem.
  * `Paramix`, loaded with `require 'facets/paramix'`, makes a module
    take parameters where it is included or extended:
    `include Greeter[:name => 'x']`. A module that includes `Paramix`
    has a `parameterized` block, which is given the parameters and
    defines the methods that depend on them. Paramix was part of Facets
    until 2.7.0, then the Paramix gem, where the module to include was
    `Paramix::Parametric`; that name still works.
  * `String::Mask` and `String#mask`, loaded with
    `require 'facets/string/mask'`, treat a string as a mask with empty
    slots and combine masks character by character:
    `("abc..123".mask('.') + "ab..789.").to_s` is `"abc.7893"`, and `-`,
    `*`, `&` and `^` work likewise. This was Facets' `string/mask` until
    2.7.0, then the Strmask gem. Compared with the gem: masks of
    different lengths can be combined, a mask can be made without an
    empty-slot character, equal masks are the same hash key, `apply`
    works, only methods a string has are passed on to it, and a mask is
    equal only to another mask (compare `mask.to_s` with a string).

* Bug fixes

  * `String#dashcase` now squeezes runs of dashes, as its docs say:
    `"Dash  -  Case".dashcase` is `"dash-case"`, not `"dash-----case"`.
  * `Dir.multiglob` ignored `:recurse => true`. It now gives the same
    result as `Dir.multiglob_r`, and no longer changes the options hash
    it is given.
  * `Array#delete_first` now returns the block's result when the item
    isn't found, as its docs say and as `Array#delete` does.
  * `Crypt3.generate_salt`, and so the salt `Crypt3.crypt` makes when
    given none, now comes from `SecureRandom`. It came from `rand`, which
    isn't a cryptographic source.

* Documentation

  * The examples in the doc comments run again, with `rake qed:code`,
    and CI now runs them. Many had gone stale: wrong results, renamed
    methods, and output that depended on the local time zone. Those that
    can't run, such as interactive prompts and random output, are now
    marked as sample text. Six `@uncommon` tags named files that don't
    exist; a test now checks those paths.

## 4.1.0 / 2026-11-08

Facets and ActiveSupport define many of the same methods, and whichever
loads last replaces the other's. This release makes a set of those methods
behave the same in both libraries, so it no longer matters which one wins.
Facets now matches ActiveSupport 8.1 in these cases, which fixes bugs in
Rails apps that load Facets, and adds the extra options ActiveSupport's
versions take.

It also stops Facets from changing what Ruby's own methods do. Under a new
rule, now in CONTRIBUTING.md, a Facets method may share a name with one of
Ruby's only if it gives Ruby's results and adds something useful. Otherwise
Facets gets out of Ruby's way.

Changes:

* Bug fixes

  * `Hash#count`, loaded by `require 'facets'`, gives Ruby's own answers
    again. Facets' version counted values rather than key-value pairs, which
    changed Ruby's answer for every library in the program:
    `{a: 1}.count([:a, 1])` returned 0. To count values, use
    `hash.values.count(value)`. Until 2027-09-30, `Hash#count` warns when
    given an argument that can't be a key-value pair, which is how Facets'
    version was called.
  * `Array#shelljoin` from `facets/shellwords` is Ruby's own again. Facets'
    version flattened nested arrays and turned hashes into options, so a
    value meant as one argument could become several. A web request's
    parameter can be an array (`?term[]=&term[]=/home`), and with it
    `['grep', '-r', '--', term, 'public/'].shelljoin` gave
    `grep -r -- '' /home public/`, which prints every file under `/home`.
    Ruby's escapes each element as one argument. To turn hashes into
    options, use `array.shellwords.shelljoin`. Until 2027-09-30,
    `Array#shelljoin` warns when the array has a hash or an array in it.
  * `Hash#shellwords`, and so `Hash#shelljoin` and `Array#shellwords`, no
    longer put quote characters around values. Once the words were escaped
    with `shelljoin`, the quotes became part of the value:
    `{name: 'jim'}.shelljoin` passed `"jim"`, quotes included. Each flag and
    its value is now one plain word, `--name=jim`.
  * `require 'facets'` loads `String#trim`. When `String#margin` was renamed
    to `#trim` in 3.0, the new file was never added to the core aggregator,
    so `trim` worked only with its own require.
  * `Enumerable#defer` with a block works again. Since 3.2 deprecated it,
    `defer` ignored its block, so
    `(1..10).defer { |out, i| out << i if i.even? }.first(5)` returned
    `[1, 2, 3, 4, 5]` instead of `[2, 4, 6, 8, 10]`. It is still
    deprecated; the block form is `Enumerator::Lazy.new(enum) { ... }`.
  * `Range#overlap?` on Ruby 3.1 and 3.2, where Ruby has no version of its
    own, gives the same answers as Ruby's. Facets' version said an empty
    range like `3...3` overlapped any range containing 3, raised RangeError
    for `(3..).overlap?(..5)`, and raised NoMethodError rather than
    TypeError for a non-Range argument. It now follows Ruby's algorithm.
  * `Time.current` uses ActiveSupport's `Time.zone` when it is set. Before,
    when Facets loaded after ActiveSupport, `Time.current` ignored the Rails
    app's time zone and returned the system's local time.
  * `Time#change` keeps the time's UTC offset or time zone. Before, a time
    such as `15:30 +09:00` changed to the system's local time zone. It also
    keeps fractions of a microsecond.
  * Facets' deprecated `Time#to_time`, used only when `date` isn't loaded,
    returns `self`, as Ruby's own does. Before, it converted to local time.
  * `String#blank?` and `String#squish` treat Unicode whitespace, such as a
    non-breaking space, as whitespace. `String#blank?` also works for strings
    in encodings such as UTF-16.
  * `Class#descendants` no longer raises `ArgumentError` when ActiveSupport
    is loaded. Calling it with a number of generations still does, because
    ActiveSupport wraps the method in one that takes no argument.
  * `Integer#ordinal` and `#ordinalize` give `"-1st"` for -1, not `"-1th"`.
  * `String#unindent` with no argument removes only the least indented
    line's indentation from each line. Before, it removed more from the more
    indented lines, so its own example, `"ohaie\n  wurld"`, came out as
    `"ohaie\nwurld"`. It also raised `NoMethodError` for an empty string.
  * `String#indent` with a negative number and an indent string of more than
    one character removes only whole copies of that string.
  * `require 'facets/fileutils/ln_r'` replaced Ruby's `FileUtils.link_entry`
    and an internal method it uses with old copies, so Ruby's own
    `FileUtils.cp_lr` raised `NameError`. `FileUtils.ln_r` now uses Ruby's
    `link_entry`, and the file requires `fileutils` itself.
  * `Pathname#glob` from `facets/pathname/glob` ignored a block; it now gives
    the block each match, as Ruby's does. With symbol flags, such as
    `:dotmatch`, it now uses Ruby's glob too, so it works in a directory
    whose name has glob characters such as `[`, and returns paths in the
    same form as it does without them. The file requires `pathname` itself.
  * `Kernel#extend` with no arguments and no block raises `ArgumentError`,
    as Ruby's does; before, it returned the object. `ruby -w` no longer warns
    that `extend` was redefined.
  * `require 'facets/digest'` raised `LoadError`, because it required a file
    that had moved. `#salted_digest`'s automatic salt now comes from
    `SecureRandom` instead of `rand`.
  * `facets/zlib` no longer defines its own copies of Ruby's `Zlib.inflate`
    and `Zlib.deflate`. It now requires `zlib` and `stringio` itself;
    before, `Zlib.compress` raised `NameError` unless they were already
    loaded.
  * `OpenStruct#initialize` from `facets/ostruct` calls Ruby's own
    `initialize` for the hash, instead of a copy of it, and `ruby -w` no
    longer warns that it was redefined.

* Additions

  * `Time#change` takes `nsec:` and `offset:`.
  * `String#remove` and `#remove!` take several patterns.
  * `Hash#deep_merge` and `#deep_merge!` take a block, as `Hash#merge` does,
    to decide the value of a key both hashes have.
  * `Array#split` takes a block instead of a pattern, and splits on `nil`
    when given neither.
  * `String#indent` and `#indent!` take a third argument; when true, empty
    lines are indented too.

* Deprecations

  * `Kernel#extend` with a block, which Facets has added since 2.8.0, now
    warns, and will be removed after 2027-09-30. It's the only reason Facets
    overrides Ruby's `extend`, which every `extend` call in a program then
    goes through. Use `obj.extend(Module.new { ... })` instead. Without
    Facets, Ruby raises if given only a block, and ignores a block given
    with modules.

* Changes that can affect existing code

  * `Hash#count(value)` and `Array#shelljoin` no longer do what Facets'
    versions did; see Bug Fixes. Both warn until 2027-09-30 when called
    the old way.
  * `Hash#shellwords` gives `--name=jim` rather than `--name="jim"`. Code
    that joined the words with spaces into a shell command should use
    `shelljoin` instead.
  * `Array#split` keeps an empty piece where a match is at either end:
    `[2, 1, 2].split(2)` is `[[], [1], []]`, and `[].split(2)` is `[[]]`.
    Before, empty pieces at the end were dropped.
  * `String#indent` leaves empty lines unchanged unless asked. Without an
    indent string, it indents with the string's own indentation character,
    so a tab-indented string gets more tabs.
  * `String#remove!` returns the string even when nothing was removed.
    Before, it returned `nil` then.
  * `Hash#deep_merge!` replaces a sub-hash with a merged copy instead of
    changing it, so other references to the sub-hash no longer see the
    change.
  * `Class#descendants` lists all subclasses before their own descendants.
    On Ruby 4.1, which adds its own `Module#descendants`, a call without a
    number of generations is passed to Ruby's, so it gives Ruby's list, in
    Ruby's order. Only `descendants(n)` is still Facets' own there.

## 4.0.1 / 2026-11-02

A patch release with a security fix: `require 'facets/shellwords'` replaced
Ruby's `Shellwords.escape` with a version that left shell metacharacters
unescaped. It also lets Rails apps that load Facets boot again, and fixes
several methods that broke on Ruby 3.

Changes:

* Bug fixes

  * Security: `require 'facets/shellwords'` replaced Ruby's
    `Shellwords.escape`, and with it `String#shellescape`, with a fallback
    that escaped almost nothing. `Shellwords.escape("x; rm -rf ~")` came back
    unchanged, so code that relied on it to quote shell arguments was open to
    command injection. The fallback was meant to apply only where Ruby had no
    `escape`, but its check never matched Ruby's definition, so it always
    applied. It is gone, and Ruby's own `escape` is always used. The bug dates
    back to 2010. `require 'facets'` does not load this file (#67).
  * `require 'facets'` no longer makes `attr`, `attr_reader`, `attr_writer`,
    `attr_accessor`, `remove_method` and `undef_method` protected; Ruby has
    made them public since 2.5. `Module#redefine_method` is now public, like
    ActiveSupport's, so Rails apps that load Facets no longer fail with
    "private method 'redefine_method' called" (#292). A redefined method now
    keeps its visibility; before, a redefined private method became public.
  * `Enumerable#graph` (also `Hash#graph` and `#mash`) and `Interval#step`
    without a block, and every call to `Find.select`, no longer raise
    `ArgumentError` on Ruby 3 (#246). `facets/find/select` now also requires
    `find` itself.
  * `Math.percentile` returns the minimum or maximum at the extremes, as the
    NIST method it cites specifies. `percentile([1,2,3], 90)` raised
    `NoMethodError`, `percentile([1,2,3], 100)` returned `nil` and
    `percentile([1,2,3], 0)` returned 3 (#289).
  * `Kernel#deep_clone` now copies array elements and hash values at any
    depth; before, it only copied instance variables (#11). Equal but distinct
    objects, such as two equal strings, no longer share one copy. Hash keys,
    and Struct and Set members, are still shared with the original.
  * `Enumerable#map_by` maps `false` and `nil` values instead of storing the
    whole element (#75).
  * `Module#alias_class_method` works. It raised `NameError` on every call.
  * `Time#round_to` no longer prints a deprecation warning. It called the
    deprecated `Time#trunc`.
  * The `facets/cloneable` deprecation warning recommends `Kernel#deep_clone`
    or `initialize_copy` instead of `deep_dup`, which Facets doesn't define.
    The 3.2.0 notes gave the same wrong advice.

* Documentation

  * The README names the current release (it still said 3.2.2) and shows how
    to load chosen extensions from a Gemfile with `require: [...]` (#280).
  * The `Shellwords.alt_escape` docs no longer suggest it for `system()`. It
    leaves `$ ; * ? ~` and newlines unescaped, so it is not safe for untrusted
    input.

* Internal

  * The tests use rubytest 0.9's own `rubytest` command instead of the
    `rubytest-cli` gem.
  * The test and demo runs hide the deprecation warnings they trigger on
    purpose and print a count instead. A deprecation warning raised from
    inside `lib/` still shows. Set `FACETS_DEPRECATIONS=show` to see every
    warning.
  * First tests for `Interval#step`, `Find.select` and
    `Module#alias_class_method`.

## 4.0.0 / 2026-09-27

A major release, because it changes behavior: `Kernel#try!` is now the
lenient variant and `#try` is strict, `require 'facets'` no longer loads
`Kernel#with`, and Rails-compatible methods move to the new `lib/rails`
area (still loaded by `require 'facets'` with a warning until 2027-09-30).
Every deprecation now names that same removal date.

Changes:

* Breaking

  * `Kernel#try!` now returns `nil` when the receiver doesn't respond to the
    method (or it is private), instead of raising `NoMethodError`. `#try`
    stays strict. This is deliberately the opposite of ActiveSupport, which
    since Rails 4.0 makes `#try` lenient and `#try!` strict. In Ruby the bang
    marks the more dangerous method, and quietly ignoring a missing method is
    the dangerous behavior. The docs no longer claim ActiveSupport
    compatibility.
  * `require 'facets'` no longer loads `Kernel#with`, since a global `with`
    breaks other libraries' methods of that name, such as RSpec's
    `receive(...).with` (#290). It is still available, deprecated, with
    `require 'facets/kernel/with'`.
  * `Kernel#try` no longer calls private methods. It now behaves exactly like
    a normal call or `&.`, raising `NoMethodError` for them.

* Enhancements

  * New `lib/rails` library for Rails-compatible methods that Facets carries
    but doesn't endorse as its own: `Hash#symbolize_keys`/`#stringify_keys`,
    `Hash#to_options`, `Hash#slice!`, `Array#extract_options!`,
    `Module#mattr_*`/`#cattr_*`, `File.atomic_write` and the `facets/date`
    extensions. Require paths are unchanged (`require 'facets/hash/slice'`
    still works), and `require 'facets'` still provides the same methods.

* Deprecations

  * `require 'facets'` will stop providing the lib/rails methods after
    2027-09-30. Until then, the first call to one of them through
    `require 'facets'` warns and names the file to require. Requiring that
    file directly avoids the warning.
  * `Kernel#returning`, `Module#alias_method_chain`, `Array#uniq_by!`,
    `Enumerable#uniq_by`, `Kernel#silence_stream` and Facets' fallback
    `Time#to_time` are scheduled for removal after 2027-09-30. Each warns
    with its replacement and the removal date.
  * Every existing deprecation now names a removal date, 2027-09-30, in its
    `@deprecated` note and its warning. `String#upper_camelcase`/
    `#lower_camelcase`, `Kernel#equate?`, `facets/kernel/tee` and
    `Interval#each(n, d)` were deprecated in docs only (or "will be") and
    now warn as well.
  * `Kernel#with` is deprecated in favor of `instance_eval`, also for removal
    after 2027-09-30. Rails 7.1's unrelated `Object#with` (which temporarily
    sets attributes) was silently replaced by it when both were loaded.
  * `Kernel#silence` now does the stream silencing itself; `silently`,
    `silence_stderr` and `silence_stdout` use it and do not warn.

* Bug fixes

  * `Hash#to_options` and `#to_options!` now exist. `facets/hash/to_options`
    only loaded `symbolize_keys` and never defined the aliases.
  * `Module#alias_module_function` now aliases the singleton method directly.
    On JRuby, the singleton method `module_function` created turned private
    when aliased again, which broke `URI.hash_to_query` under the test suite.
  * `Dir.recurse` and `Dir.ls_r` once again return an Array that leaves out
    the starting directory. Deprecating them in favor of `Dir.find` had
    quietly changed both.
  * `Enumerable::Argumentable#min` and `#max` now pass their arguments to
    `#each`, as documented, rather than to Ruby's own `min(n)`/`max(n)`.
  * `String#similarity` now divides the shared length by the longer string's
    length, not length + 1, so 9 of 10 matching characters score 0.9 as its
    docs said (it gave 0.818). Scores for non-identical strings rise slightly.
  * `require 'facets'` no longer crashes on Ruby 4.1, which removed
    `ObjectSpace._id2ref`. `ObjectSpace[]` is only defined where `_id2ref`
    exists.
  * `Kernel#silence` now supports `:verbose`/`:warnings` and `:debug`, as its
    docs always said, instead of raising `NoMethodError`. They set `$VERBOSE`
    to nil and `$DEBUG` to false within the block.

* Internal

  * Run the qed demos in CI.
  * Remove leftover build files that nothing reads anymore: `MANIFEST`,
    `Assembly` (Detroit), `.index`, `Indexfile` and `lib/core/facets.yml`.
    The Rakefile takes its version from `Facets::VERSION` (`.index` still said
    3.1.1), and `rake package` no longer needs the `mast` and `index` tools.
  * The gemspec reads its version from `Facets::VERSION`, so the version now
    lives in one place, `lib/core/facets/version.rb`.
  * Fix the qed demos, which had 8 failures and 2 errors. Most were stale
    expectations (`Array#from`, `#step`, `#arrange`, `String#similarity`)
    and the date demo held pasted irb output.
  * CONTRIBUTING.md explains the test stack (RubyTest, Lemon, AE and QED)
    and the `@uncommon` convention.
  * The `String#trim` demo no longer drops random cases, so the QED
    assertion count is the same on every run.

## 3.2.2 / 2026-06-15

Patch release with cross-version fixes surfaced by CI on Ruby 3.1–3.4.

Changes:

* Bug fixes

  * Fix `Range.intersection` on Ruby 3.1 and 3.2. It relied on `Range#overlap?`,
    which only exists in Ruby 3.3+; replaced with an explicit overlap test that
    works on any Ruby and any comparable element type.
  * Restore `Range#overlap?` for Ruby < 3.3. It was dropped in 3.2.0 (since Ruby
    3.3 added a native one), which left 3.1/3.2 users without it. It is now
    defined only when missing, so it never replaces the built-in on 3.3+.
  * Widen `Binding#caller` and `Binding#caller_locations` to accept the optional
    `length` argument (matching `Kernel#caller`/`#caller_locations`). The
    too-narrow arity raised `ArgumentError` when `warn(uplevel:)` dispatched to
    them under JRuby's pure-Ruby `warn`.

* Internal

  * Add `ostruct` to the test dependencies. `ostruct` is deprecated in Ruby 3.4
    and removed from the default gems in Ruby 3.5, so it must be declared
    explicitly. Facets' OpenStruct extensions (`require 'facets/ostruct'`) still
    work, but now require the `ostruct` gem to be installed on Ruby 3.5+. These
    extensions may be divested from Facets in a future release.

## 3.2.1 / 2026-06-14

Patch release that fixes the broken 3.2.0 release. 3.2.0 shipped with stale
`require_relative` lines pointing at method files that had been removed or
renamed, so `require 'facets'` raised `LoadError`. This restores loadability
and adds a regression guard so it cannot recur. (The breaking-change and
versioning concern raised in issue #314 is left for a future major release.)

Changes:

* New Features

  * Add `OpenDSL` — build free-form, pluggable DSL modules from a block.
  * Add `PIC` — COBOL-style edited-picture pattern matching as a simple
    alternative to regular expressions.

* Bug fixes

  * Fix `LoadError` on `require 'facets'`: remove stale `require_relative`
    lines left pointing at removed method files, and correct the
    `hash/to_proc` -> `hash/setter` require after the rename.
    (issues #312, #315; PR#313)
  * Fix `range.rb` requiring the removed `range/overlap`. (PR#318)
  * Stop `Kernel::As` from redefining `object_id`, which emitted a
    "redefining 'object_id' may cause serious problems" warning on load.
    (issue #310)

* Internal

  * Add a load-path regression test that verifies every `require_relative`
    target across the library resolves to an existing file.

## 3.2.0 / 2026-04-01

Modernization release targeting Ruby 3.1+. Cleans up long-standing
compatibility issues and incorporates community contributions.

**Note:** This release removed methods and raised the minimum Ruby version
to 3.1, so it should have been released as 4.0.0. Treat the 3.2 series as a
major upgrade from 3.1, and review the Removals below before upgrading.

Changes:

* New Features

  * Add `Crypt3` module — pure Ruby crypt(3) implementation (from rubyworks/crypt3).
    Supports md5, sha1, sha256, sha384, sha512, rmd160.
  * Add `Array#to_ranges` to convert arrays to ranges. (PR#265)
  * Add `Array#remove` and `Array#remove!` for count-respecting subtraction. (PR#293)
  * Add `Array#indexes` / `Array#index_all` to find all matching indexes. (PR#294)
  * Add `String#dashcase` for kebab-case conversion. (PR#297)
  * Add `Binding#caller_locations`.
  * Add `Range.intersection` and `Range#intersection` for finding the shared
    region of multiple ranges. Works with any comparable type.
  * Add `Kernel#functor` — block-less method chaining via Functor, replaces `tap` override.
  * Stop overriding `Hash#to_proc` and provide its behavior as `Hash#setter`
    instead. Facets' version built a Proc that assigns the hash's key/value
    pairs as attributes on a target object, which conflicted with Ruby's own
    `Hash#to_proc` (added in 2.3, does key lookup). Facets now cedes `to_proc`
    to Ruby; use `Hash#setter` for the attribute-assignment behavior. Also
    renamed the option `response:` to `safe:` and fixed a receiver check.
  * Consolidate `Array#arrange` and `Array#to_ranges`; `to_ranges` is now primary,
    `arrange` and `rangify` are aliases. Now handles mixed ranges and values.
  * Fix `Array#step` to start at index 0 (was n-1); add optional offset parameter.

* Improved Features

  * Adapt `Module#attr_setter` to frozen-string-literal. (PR#287)
  * Update `Binding#__LINE__` and `__FILE__` to use `source_location`.
  * Replace `URI.escape`/`URI.unescape` with `CGI.escape`/`CGI.unescape`.
  * Rewrite `Kernel#callstack`, `#require_all`, `#load_all` to use `caller_locations`
    instead of parsing caller strings with regex.
  * Switch CI from Travis to GitHub Actions.
  * Make `String#underscore` ActiveSupport-compatible (converts `::` to `/`).
    Use `String#snakecase` for pure case conversion without namespace handling.
  * Make `Kernel#try` ActiveSupport-compatible (supports block form and `try!`).
    Facets' Tee/Functor form retained as extra feature.

* Bug fixes

  * Fix `Math.gini_coefficient` referencing `self` instead of `array` parameter. (PR#302)
  * Fix typo in `Array#after` doc. (PR#283)
  * Fix typo in `String#to_b` doc. (PR#306)

* Removals

  * Remove `Array#**` (`op_pow`) alias for `product` (use `Array#product` directly).
  * Deprecate `Array#occurrence` (use `Enumerable#tally` instead, adopted by Ruby in 2.7).
  * Deprecate `Array#uniq_by!` (use `Array#uniq!(&block)` instead, adopted by Ruby in 1.9.2).
  * Deprecate `Array#nonuniq` / `nonuniq!` (use `Array#duplicates` / `duplicates!` instead).
  * Add `Array#duplicates!` (in-place version of `duplicates`).
  * Remove `Kernel#tap` override. Use `Kernel#tee` for the block-less Functor form.
  * Remove `Enumerable#filter` (conflicts with Ruby's built-in `filter` since 2.6).
    Use `each_with_object` instead, with block arguments reversed:
    `collection.each_with_object([]) { |el, out| out << el if cond }`.
  * Remove Ruby 1.8 compatibility code from `enumerator.rb`.
  * Remove `taint`/`tainted?` references (removed from Ruby in 3.2).
  * Remove `Enumerable#sum` (adopted by Ruby in 2.4).
    For non-numeric cases (e.g. `[[1],[2],[3]]`), use `reduce(:+)` instead.
  * Remove `String#crypt` override (Ruby deprecated `crypt` in 3.2; use `bcrypt` gem instead).
  * Remove `MatchData#match` (adopted by Ruby in 3.1).
  * Remove `Range#overlap?` (adopted by Ruby in 3.3).
  * Remove `Kernel#__DIR__` (adopted by Ruby as `__dir__` in 2.0).
  * Remove `Kernel#instance_exec` (adopted by Ruby in 1.9).
  * Remove `Kernel#singleton_class` (adopted by Ruby in 1.9).
  * Remove `Kernel#p` override (Ruby's `p` returns its arguments since 1.9).
  * Remove `Method#curry` (adopted by Ruby in 2.2).
  * Remove `Array#to_h` (adopted by Ruby in 2.1).
  * Remove `Array#intersection` (clashes with Ruby 2.7's `Array#intersection`).
    Consider `Range.intersection` class method as future replacement.
  * Remove `Hash#except` (adopted by Ruby in 3.0); `except!` and `remove!` retained.
  * Remove `Hash#slice` (adopted by Ruby in 2.5); `slice!` retained.
    Block form removed from both; use `slice(...).select { ... }` instead.
  * Remove `Class#singleton_class?` (adopted by Ruby in 3.2).
  * Remove `Class#subclasses` (adopted by Ruby in 3.1).
  * Remove `Symbol#succ` (adopted by Ruby in 1.9).
  * Remove `File.write` (adopted by Ruby in 1.9).
  * Remove `Process.daemon` (adopted by Ruby in 1.9).
  * Remove `Dir#each_child` (adopted by Ruby in 2.6).
    Note: Ruby's version does not support the custom ignore argument.
    Use `Dir.each_child('/path').reject { |f| ignore.include?(f) }` instead.
  * Remove `Numeric#positive?` and `Numeric#negative?` (adopted by Ruby in 2.3).
  * Remove `Object#itself` (adopted by Ruby in 2.6).
  * Deprecate `Array#standard_deviation` (use `Array#stddev` or `Array#sd`).
  * Deprecate `Struct#attributes` (use `Struct#to_h`, adopted by Ruby in 2.0).
  * Deprecate `UnboundMethod#arguments` (use `UnboundMethod#parameters`, adopted by Ruby in 2.0).
  * Remove `Object#dup!` and `Object#try_dup` (plain `dup` works on all objects since Ruby 2.4).
  * Remove `Exception#set_message` (broken — did not actually change the message).
  * Deprecate `Exception#error_print` (use `Exception#full_message`, adopted by Ruby in 2.5).
  * Deprecate `Comparable#clip` (use `Comparable#clamp`, adopted by Ruby in 2.4).
  * Redefine `Comparable#bound` as alias for `clamp`.
  * Add `Dir.find` as convenience wrapper around Ruby's `Find.find`.
  * Deprecate `Dir.recurse` / `Dir.ls_r` (use `Dir.find` or `Find.find` instead).
  * Deprecate `Proc#compose` and `Proc#*` (use `Proc#<<` for right-to-left composition, Ruby 2.6+).
  * Deprecate `Hash#update_keys` (use `Hash#transform_keys!` or `Hash#rekey!`).
  * Deprecate `Hash#update_values` (use `Hash#transform_values!` or `Hash#revalue!`).
  * Deprecate `Hash#fetch_nested` (use `Hash#dig`, adopted by Ruby in 2.3).
  * Deprecate `Enumerable#compact_map` (use `Enumerable#filter_map`, adopted by Ruby in 2.7).
  * Deprecate `Enumerable#defer` (use `Enumerable#lazy`, adopted by Ruby in 2.0).
  * Deprecate `Enumerable#frequency` (use `Enumerable#tally`, adopted by Ruby in 2.7).
  * Deprecate `Enumerable#hinge` (use `Enumerable#each_with_object`, note: block args reversed).
  * Deprecate `Enumerable#map_with_index` (use `Enumerable#map.with_index`).
  * Deprecate `Enumerable#mash` (use `Enumerable#graph` instead).
  * Deprecate `Enumerable#uniq_by` (use `Enumerable#uniq(&block)`, Ruby 1.9.2+).
  * Redefine `String#lchomp` / `#lchomp!` as aliases for `delete_prefix` / `delete_prefix!`.
  * Rename `Time#trunc` to `Time#floor_to` (parallels `Time#round_to`; avoids confusion
    with Ruby's `Time#floor` which takes sub-second digit precision). `trunc` deprecated.
  * Fix `Binding#[]` and `#[]=` to use `local_variable_get`/`local_variable_set`
    (broken since Ruby 1.9; now works again).
  * Deprecate `Binding#self` (use `Binding#receiver`, adopted by Ruby in 2.6).
  * Deprecate `Module#alias_method_chain` (use `Module#prepend`, Ruby 2.0+).
  * Deprecate `Module#can` (use `Module#extend`).
  * Deprecate `File.null` (use `File::NULL` constant, Ruby 1.9.3+).
  * Deprecate `File.read_binary` (use `File.binread`, Ruby 1.9.3+).
  * Deprecate `Kernel#eigenclass` (use `singleton_class` or `meta_class`; kept in tribute to _why).
  * Deprecate `Kernel#extension`, `#instance_class`, `#qua_class`, `#object_class`
    (use `singleton_class` or `meta_class`).
  * Deprecate `Kernel#object_send` (use `public_send`), `#instance_send` (use `__send__`).
  * Deprecate `Kernel#load_relative` (use `require_relative`).
  * Deprecate `Kernel#returning` (use `Kernel#tap`).
  * Deprecate `Kernel#memo` (use `Module#memoize`; global `$MEMO` is problematic).
  * Update `Kernel#meta_class` to delegate to `singleton_class` internally.
  * Fix dead requires for removed `kernel/singleton_class` in Proc and Kernel.
  * Remove misplaced `applique/file_helpers` from core (test infrastructure).
  * Remove OpenStruct extensions now built into Ruby (`to_h`, `each`, `[]`, `[]=`).
  * Fix OpenStruct#initialize to not use removed `new_ostruct_member`.
  * Add OpenStruct#merge (non-destructive version).
  * Remove deprecated OpenStruct methods (`instance_delegate`, `ostruct_update`, etc.).
  * Deprecate `cloneable.rb` (use `deep_dup`/`deep_clone` instead).
  * Deprecate `continuation.rb` (callcc is obsolete; use Fiber).
  * Deprecate `getoptlong.rb` (bundled gem heading for removal; use OptionParser).
  * Deprecate `load_monitor.rb` (monkey-patches require/load globally).
  * Clean up `random.rb`: remove Array#shuffle/shuffle! (Ruby built-in),
    add Array#sample! (destructive sample), deprecate at_rand/pick (use sample).
  * Fix Pathname#glob to wrap Ruby's built-in, adding symbol flag support.
  * Remove Pathname#empty? (built into Ruby).
  * Deprecate Pathname.null (use Pathname.new(File::NULL)).
  * Fix `Math.kldivergence` (was broken — referenced `self` instead of array parameter).
  * Drop unused `test_files` directive from gemspec. (PR#301)


## 3.1.0 / 2016-05-10

More or less a minor release, but there are some backward incompatabilites
such as `Hash#except!` which no longer returns the rejected entries (use
`Hash#remove!` for old behavior).

Special thanks to Scott Parrish for all his help getting Facets in tip-top
shape.

Changes:

* New Features

  * Add `Hash#remove!` for old `except!` behavior.
  * Add `Array#standard_deviation`.
  * Add `Array#variance`.
  * Add `Array#average`.
  * Add `Numeric#delimit`.

* Improved Features

  * Change `Hash#except!` to not return rejected entries.
  * Improve definition of Character Set in `String.random`.
  * Add one to denominator of `String#similarity` score.
  * Enhanced download methods.
  * Improvements on compatability with ActiveSupport.
  * Enumerable#from and #thru return empty set when index is out of bounds.

* Bug fixes

  * Fix `Enumerable#key_by`.
  * Fix `Enumerable#sum` to take initial value.


## 3.0.0 / 2014-11-11

This major release has been a long time in coming --too long in fact. As with
any "Point Oh" release, please expect a few hiccups and report them so we can
get a solid 3.1 release out as soon as possible.

This release is tailored for Ruby 2.0 and above. Ruby 1.9.x and older is no
longer supported. If you still need to use Facets with Ruby 1.9.x or older
then the excellent Backports project can be used to fill in the gaps. 

Changes:

* New Features

  * Add Array#arrange
  * Add Array#intersection
  * Add Array#missing
  * Add Array#uniqe_permutation
  * Add Dir.lookup method
  * Add Enumerator::Lazy#squeeze
  * Add Hash#fetch_nested
  * Add Hash#deep_rekey and Hash#deep_rekey!
  * Add Kernel#instance_extract
  * Add Math#EC for Euler's constant
  * Add Module#alias_class_method
  * Add Pathname#chdir
  * Add Pathname#readline
  * Add Proc.wrap (may become `Kernel#Proc()`)
  * Add Range#- and Range#+
  * Add Regexp#to_proc
  * Add String#each_match as alias for #mscan
  * Add Time.current

* Improved Features

  * Enumerable#sum argument is initial value.
  * Generalize Enumerable#sum to duck-type on `#+`.
  * Hash#collate can take multiple arguments.
  * Hash#collate no longer flattens automatically.
  * Time#past? and #future? use Time.current.
  * Better ActiveSupport compatibility.

* Renamed Features

  * Rename Object#replace to Object#instance_replace.
  * Rename Range#to_r to Range#to_rng, since #to_r is now for Rational.  
  * Rename Kernel#eigen to #meta.

* Bug fixes

  * Fix Platform#inspect.

* Deprecated Features Now in Ruby

  * Deprecate Array#combination (now in Ruby).
  * Deprecate Array#index (now in Ruby).
  * Deprecate Array#permutation (now in Ruby).
  * Deprecate Array#product (now in Ruby).
  * Deprecate Array#rotate (now in Ruby).
  * Deprecate Array#rotate! (now in Ruby).
  * Deprecate Array#select! (now in Ruby).
  * Deprecate Binding#eval (now in Ruby).
  * Deprecate Float#round_at (now in Ruby as #round).
  * Deprecate Hash#select! (now in Ruby).
  * Deprecate Integer#even? (now in Ruby).
  * Deprecate Integer#odd? (now in Ruby).
  * Deprecate Kernel#__callee__ (now in Ruby).
  * Deprecate Kernel#__method__ (now in Ruby).
  * Deprecate Kernel#source_location (now in Ruby).
  * Deprecate NilClass#to_f (now in Ruby).
  * Deprecate NilClass#to_h (now in Ruby).
  * Deprecate Numeric#round_at (now in Ruby as #round).
  * Deprecate Proc#curry (now in Ruby).
  * Deprecate String#bytes (now in Ruby).
  * Deprecate String#each_char (now in Ruby).
  * Deprecate String#end_with (now in Ruby).
  * Deprecate String#lines (now in Ruby).
  * Deprecate String#start_with (now in Ruby).
  * Deprecate Symbol#to_proc (now in Ruby).
  * Deprecate UnboundMethod#name (now in Ruby).


## 2.9.3 / 2011-12-31

Happy New Year! Ruby Facets kicks off the year with a 2.9.x release.
This release adds a number of new methods, a few general improvements
and bug fixes, a couple of deprecations and finally settles the 
project down to a two-part core/standard project organization.

Changes:

* New Features

  * Add Hash#url_params. (Matt Kirk)
  * Add Enumerable#hashify. (Ronen Barzel)
  * Add String#briefcase, similar to #titlecase.
  * Add Kernel#hierarchical_send (better replacement for preinitialize.rb).
  * Add Class#hierarchically, which supports #hierarchical_send.
  * Add Array#median, to get the sorted middle of an array.
  * Add Math#percentile and Math#median.
  * Add Instantiable mixin (returns from Mixers spin-off project).
  * Add Equitable mixin (returns from Mixers spin-off project).
  * Add Cloneable mixin (returns from Mixers spin-off project).
  * Add Array#each_pair and #each_value.
  * Add Numeric#positive? and #numeric?.
  * Add Method#* and #^ composition methods. (Mike Burns)
  * Add back Fixnum::MAX and MIN constants.
  * Add Binding#with.

* Improved Features

  * Improve FileUtils#amass to be more robust.
  * Improve String#snakecase to convert spaces to underscores.
  * Improve String#camelcase to convert spaces to "camels".
  * Improve String#snakecase to not handle path names (use #pathize).
  * Improve String#camelcase to not handle module names (ise #modulize).
  * Improve Numeric#approx? bu using ratio.

* Renamed Features

  * Rename Enumerable#has? to #incase?.

* Bug fixes

  * Fix Hash#rekey to keep default_proc.
  * Fix Binding#self to not be defined for Rubinius.

* Deprecations

  * Deprecate Preinitializable mixin.
  * Deprecate main.rb, spun-off to `main_like_module` gem.

* Implementation Details

  * Reconsolidated library into just two parts, `core` and `standard`.
  * The term "more" is just a synonym for "standard" now.
  * Relative requires are being used more extensively.
  * Collection scripts, e.g. `require 'facets'`, are static.


## 2.9.2 / 2011-08-23

The main purpose of this release is a fix for Module#redefine_method,
so it will not conflict with ActiveSupport. Beyond that a handful of new
methods have been added. This release also marks the start of using
a src/ directory to generate the lib/ directory.

Changes:

* New Features

  * Add Enumerable#map_with and alias #zip_map.
  * Hash#delete_values returns removed keys (#12).
  * Add clap-like command-line parser to Shellwords.
  * Add Module#let, akin to RSpec's method.
  * Add uncommon Module#method_clash method.
  * Add uncommon Class#singleton? method.

* Bug fixes

  * Fix Module#redefine_method to use #remove_method.
  * Fix Kernel#object_hexid, or at least try to do so again.
  * Fix Exception#detail to not return backtrace if nil.


## 2.9.1 / 2011-01-30

Primarily this release fixes a couple of small issues. But also a handful of
new methods have been added.

Changes:

* New Features:

  * Add FileTest#absolute? and #relative?
  * Add FileTest#contains?
  * Add FileTest#safe?
  * Add FileUtils#amass
  * Add FileUtils#outofdate
  * Add FileUtils#stage
  * Add Kernel#yes? and Kernel#no?
  * Add Enumerable#has? (TOUR library)
  * Add Digest#salted_digest, etc.
  * Add Digest#base64digest (1.9.2 method)
  * Add String#random_binary

* Improved Features

  * Better OS detection in Platform class and RBConfig module
  * Moved CPU byte order methods from RBConfig to Platform class
  * General improvements to Platform class API

* Bug fixes

  * Module#redefine_method need not check pre-existence of method
  * Fix string/unquote.rb recursive require
  * Kernel#object_hexid varies on CPU arch, not Ruby version.


## 2.9.0 / 2010-09-01

This release is fairly extensive as it was originally intended to be v3.0.
After further consideration it was decided to reserve v3.0 for the
polish of real world feedback and more progressive changes. The primary
focus of this release has been the completion of migrating Facets into a true
extensions library. With this release almost all add-on classes and mixins
have now been spun-off to other projects. Only the most general purposes
add-on classes and mixins remain.

A new TOUR library division has also been added to complement CORE and MORE.
This division houses purely optional extensions. The new division serves
a couple of useful purposes. In particular, it helps separates the standard
library extensions from optional core extension in the RDocs and thus makes
the perfect place to vet new extension ideas.

One important change that will effect anyone using Facets along side
ActiveSupport is that Facets no longer tries to conditionally avoid
method overlaps with ActiveSupport. This is fine for the upcoming
ActiveSupport 3.0 library which extends core classes directly instead of
using mixins. One need only require 'facets' in the Rails config/preinitializer.rb
file and ActiveSupport will take precedence over Facets. For older versions
of ActiveSupport, the best approach is to cherry pick from Facets just the
extensions you want, thus avoiding any conflicts. There are actually only a
dozen or so overlaps and all are intended to compatible, but it doesn't hurt
to be sure.

Lastly, it is worth mentioning that this release has been more thuroughly
tested than any version of Facets to date. Thanks to RVM this release runs
green on Ruby 1.8.6, 1.8.7 and 1.9.2.

Changes:

* New Features

  * Add Kernel#temporarily, set variables temporarily and eval block
  * Add Kernel#deep_clone, a better alternative to #deep_copy
  * Add Kernel#present? and Kernel#presence
  * Add Kernel#not and #not?
  * Add Array#extract_options!, for pulling options off argument list
  * Add Regexp#|, operator for Regexp#union
  * Add Array#percentile and Array#median
  * Add Module#memo, for instance level memoization
  * Add YAML.read method
  * Add Pathname#include?
  * Add Module#anonymous?
  * Add Module#copy_inheritor
  * Add Indexable#from and Indexable#upto
  * Add Array#from and Array#thru
  * Add NA class via na.rb
  * Add Memoizable in memoizable.rb for a more robust memoization system
  * Add Module#safe_memo in thread.rb for thread safe memoization
  * Add Kernel#sandbox in thread.rb for threaded $SAFE=4 evaluation
  * Add Hash#subset
  * Add Kernel#Y to tour library
  * Add numerous Math extensions

* Deprecations

  * Deprecate Module#attr_toggler as a YAGNI
  * Deprecate Kernel#class_eval b/c of it's confusing behavior
  * Deprecate Module#once is no longer an alias for #memoize
  * Deprecate Integer#succ(n) (for compatibility reasons)
  * Deprecate Stackable, it's method were moved to CORE
  * Deprecate Kernel#populate and #set_from (use #assign and #assign_from)
  * Deprecate Kernel#non_nil? since #not_nil? is enough
  * Deprecate #__HERE__ b/c implementation was unreliable
  * Deprecate Time#since, use #less instead
  * Deprecate Time#advance, use #shift instead
  * Deprecate Kernel#super_as (no good way to get callers method name)
  * Deprecate Integer#clear_bit, use #bit_clear instead
  * Deprecate Kernel#resc, use String#to_re or #to_rx instead
  * Deprecate Module#modspace
  * Deprecate Kernel#__ and class X for Proc#partial, use NA instead
  * Deprecate autoreload.rb has been spun-off to a separate project
  * Deprecate Module#nesting, b/c redundant and overlap with Module.nesting

* Renamed Features

  * Rename Module#parent            to Module#enclosure
  * Rename Module#parents           to Module#enclosures
  * Rename Module#parent_name       to Module#modname
  * Rename Array#recurisvely        to Array#recurse  
  * Rename Hash#recurisvely         to Hash#recurse
  * Rename Enumerable#recursive     to Enumerable#recursively
  * Rename Array#recursive          to Array#recursively
  * Rename Hash#recursive           to Hash#recursively        
  * Rename Kernel#silence_warnings  to Kernel#disable_warnings
  * Rename Hash#recursive_merge     to Hash#deep_merge
  * Rename Class#prepend            to Class#preallocate
  * Rename File#atomic_write        to FileUtils#atomic_write
  * Rename Module#conflict          to Module#method_clash
  * Rename Class#inheritor          to Module#class_inheritor
  * Rename Symbol#re_s              to Symbol#as_s
  * Rename String#chars             to String#characters
  * Rename String#outdent           to String#unindent
  * Rename Time#round               to Time#round_to
  * Rename Time#hence               to Time#shift (but keep aliases)
  * Rename Hash#zipnew              to Hash#zip

* Moved Libraries

  * Move roman.rb to integer/roman and string/roman.rb
  * Move blank.rb to kernel/blank.rb
  * Move facets-live.rb to facets/auto_core.rb
  * Move cattr.rb to MORE library
  * Move duplicable.rb to kernel/dup.rb
  * Move bitmask.rb to integer/bitmask.rb
  * Move enumerable/divide.rb to array/divide.rb
  * Move enumerable/split.rb to array/split.rb
  * Move enumerable/entropy.rb to array/entropy.rb
  * Move enumerable/probability.rb to array/probability.rb
  * Move enumerable/duplicates.rb array/duplicates.rb
  * Move module/enclosure.rb to optional TOUR libs
  * Move kernel/instance_exec to option TOUR libs

* Bug fixes

  * Fix Fixed Hash#rekey! from clobbering previous keys
  * Fix Exception#raised? is a class method
  * Fix Enumerator#fx should use #map instead of #each
  * Fix String#splice needs String#store
  * Fix Kernel#blank? empty condition was faulty
  * Fix Comparable#bound needs clip.rb, not cap.rb
  * Fix String#file needs to pass block
  * Fix String#edit_distance use new encodings for Ruby 1.9

* Improved Features

  * New lib/tour division of libraries
  * Module#class_extend dynamically creates append_features method
  * Kernel#require_all is only for relative requires
  * __DIR__ can take subdirectory arguments
  * Hash#join has more sensible default separator (' ')
  * Some OpEsc escapes have been renamed
  * Kernel#assign does not accept a block
  * Kernel#try is now like ActiveSupport's
  * Improved #respond (which is like old #try)
  * Remove all `if defined?(ActiveSupport)` conditions
  * Use #random_range to support specialized Range#at_rand functionality
  * Use Comparable.[] instead of Comparable()
  * Array#rotate rotates in opposite direction than before (b/c or Ruby 1.9)


## 2.8.4 / 2010-04-27

A minor point release just to get a few improvements out there before
endeavering into more extensive work for the next major release.

* New Features

  * Added #glob_relative to Pathname

* Deprecations

  * Deprecated BlankSlate (use BasicObject)
  * Deprecate hashbuilder.rb
  * Removed casting_hash.rb, moved to new library
  * Removed opencollection.rb, moved to new library
  * Removed ansicode.rb, use ansi gem

* Bug fixes

  * changed Numeric#length to return self, not to_s.self
  * Fix mispelling of Class#descendants

* Other Improvements

  * Range#at_rand has been optimized
  * Kernel#singleton_class no longer can take a block
  * Hash#to_proc takes response argument replacing #to_proc_with_response
  * OpenHash becomes more like OpenObject and OpenObject becomes bare bones
  * Range#at_rand optimized for Fixnum/Bignum instead of Integer


## 2.8.3 / 2010-04-10

New release which makes a few adjustments in Kernel core extensions,
adds a few new extensions and additions, plus other small improvements.
The biggest change is the addition of Recusor, which is created via
Enumerable#recursive. This class is somewhat like Enumerator and
provides a number of recursive methods.

Changes:

* 9 New Core Extensions

  * Enumerable#recursive provides a number of other recursive methods.
  * Enumerable#visit can be used to recursively iterate any Enumerable.
  * Module#set has been added (from Sinatra).
  * Symbol#/ is added to be like String#/.
  * Struct#to_h is added and will ultimately replace Struct#attributes.
  * ObjectSpace#reflect routes method calls to Kernel context.
  * Hash#to_module converts a hash to mixin module (Jay Fields).
  * Kernel#dup! is same as #try_dup from extlib.
  * Add File#ext which is a useful variation of #extname (Lavir the Whiolet).

* 3 Core Extensions Renamed

  * Renamed #set_from to #assign_from (alias remains until Kernel#set is considerd).
  * Renamed #populate to #assign and improve.
  * Kernel#instance_vars is now Kernel#instance and also more useful.

* 1 Core Deprecation

  * Removed #instance_eval hack.

* 2 Core Bug Fixes

  * #map_with_index now uses #each_with_index.
  * #to_proc_with_response spelling correction.

* 1 Core Adjustment

  * Aliased #metadef to #meta_def.

* 3 New More Libraries

  * casting_hash.rb provides CastingHash class, a hash with flexible keys and values.
  * prepend.rb allows for AOP-like inclusion of modules.
  * roman.rb provides simple roman numeral extensions to String and Integer.

* 5 More Improvements

  * Pathname#visit for iterating all entries beneath a path (chikamichi).
  * Pathname#to_str, b/c Pathname is basically a type of String (from extlib).
  * Range#at_rand in random.rb handles Float ranges (Lavir the Whiolet).
  * FileUtils#cp_rx provides controlled copies.
  * Stash class in stash.rb is improved and is now available as a stand-alone library.
  * ioredirect.rb has been removed as IORedirect no longer worked.
  * plugin_manager.rb has been removed. Use 'plugin' gem instead.


## 2.8.2 / 2010-02-22

This release fixes a bug by removing Numeric#size. Turns out that was a
core method already. It includes an "auditing" of the core enumerable
method which has led to a few modifications most noteable amoung them
renaming #map_detect to #find_yield and #compact_map to #purge.

Changes:

* 7 New Core Extensions

  * Add Enumerable#each_with_object.
  * Add #collapse which is a shortcut for flatten.compact.
  * Add Numeric#spacing (Mr. Groff)
  * Add Array#uniq_by! to complement Enumerable#uniq_by.
  * Add String#exclude? as opposite of #include?
  * Add Enumerable#exclude? as opposite of #include?
  * Add Proc#bind_to 

* 2 Extensions Renamed

  * Rename Enumerable#compact_map to #purge.
  * Rename Enumerable#map_detect to #find_yield.

* 4 Deprecations

  * Deprecate #inject!/#injecting in favor of #filter.
  * Deprecate Array#** as alias of #product.
  * Remove Numeric#size, as it was already used by core.
  * Spun tracepoint.rb off as a seprate library.

* 3 Other Changes

  * Integer#multiple? handles zero as an argument.
  * facets.rb is now dynamically loaded instead of code generated.
  * General imporvements to date.rb.


## 2.8.1 / 2009-12-25

This release simply fixes a few minor issues.

Changes:

* 1 New Standard Extension

  * Added Pathname#glob_relative to pathanme.rb.

* 3 Adjustments

  * Loading string/tab.rb no longer loads margin.rb or expand_tab.rb.
  * Fixed FileList method delegations.
  * Numeric#length and #size return +self+, not +to_s.length+.


## 2.8.0 / 2009-11-05

Facets 2.8 effectively completes the MORE library clean-up which peaked
with the previous 2.7 release. Another eight libraries have been deprecated,
a few of them spun-off to a separate project. However, this verison also
reverts a few of the deprecations made in the last version. These libs 
will remain in Facets's MORE library for the forseeable future.

This version effectively concludes the MORE library clean-up. The next, and
last version before Facets 3.0, will focus on "auditing" the CORE library.

Changes:

* 6 Libraries "Undeprecated":

  * ini.rb
  * linkedlist.rb
  * matcher.rb
  * memoizer.rb
  * roman.rb
  * semaphore.rb

* 5 Libraries Deprecated:

  * fileable.rb    (too esoteric)
  * ioredirect.rb  (needs better implementation)
  * coroutine.rb   (because of Fiber)
  * capsule.rb     (may be spun-off)
  * recorder.rb    (may be spun-off)

* 3 Libraries Spun-Off and Deprecated:

  * ansicode.rb           ansi
  * progressbar.rb        ansi
  * logger.rb             ansi

* Additonal Enhancements:

  * Kernel#extend can now take a block
  * Fixed kernel#d so it is useable
  * Added Range#at_rand (thanks to Tyler Rick)
  * Added Enumerable#map_detect (thanks to Scott Taylor)
  * String#/ calls File.join
  * Added String#newlines and String#cleanlines
  * String#titlecase includes apostrophe in words
  * BasicObject/BlankSlate is more compliant with 1.9.1 design
  * Enumerable#count can take multiple items, treats as logical Or
  * Class#class_extend extends class level, not class_eval
  * Integer#succ(n) becomes Fixnum#succ(n), succ.rb
  * Complete rewrite of Inheritor
  * Shellwords extensions have been reworked
  * Added String#similarity
  * Added Levenshtein String#edit_distance method
  * And other minor improvements (some thanks to ccjr)


## 2.7.0 / 2009-08-01

Facets 2.7 is the biggest release of Facets since 2.4. Rather then trickle-release these
changes over the course of the 2.6.x series, I made the decision to let 2.7 have them
all at once. In so doing this release nearly completes the process of trimming down
the MORE library to its essentials. Over 40 high-level libraries have been spun-off
as separate gems and/or deprecated. No doubt this is a big change for Facets, and the
transition may be a bit bumpy over the short-term, but I am certain that in the long-run
everyone involved will be better served. To help, I have listed the effected libraries
and the alternate gems availble to take their place.

A few other changes have also been made in the release that may also effect your code.
In particular you should note that #class_extension has been renamed to #class_extend
(require 'facets/class_extend'). In addition we have added a few new core methods such
as Exception#raised? and Symbol#thrown?.

Changes:

* Spun-Off Projects

These libraries have been deprectated from Facets entirely, but are available
as separate gems (or soon will be).

    LIBRARY               GEM
    --------------------  ------------------------------
    overload.rb           overload
    binreadable.rb        binaryio
    downloader.rb         downloader
    xoxo.rb               xoxo
    bicrypt.rb            bicrypt
    typecast.rb           typecast
    association.rb        association
    syncarray.rb          sync
    synchash.rb           sync
    paramix.rb            paramix
    crypt.rb              crypt3
    lrucache.rb           lrucache
    net/smtp_tls.rb       smtp_tls
    advisable.rb          advisable
    buildable.rb          buildable
    memoizer.rb           memoizer
    harray.rb             sparray
    sparse_array.rb       sparray
    iteration.rb          iteration
    interval.rb           stick
    infinity.rb           stick
    pool.rb               pool
    linkedlist.rb         linkedlist
    semaphore.rb          semaphore
    pqueue.rb             pqueue
    censor.rb             language
    matcher.rb            language
    basex.rb              radix
    minitar.rb            archive-tar-minitar -or- folio

* Spun-Off But Still Available

These libraries have been spun-off into stand-alone gems, but remain
available via Facets too. Ultimately some of these will be removed
from Facets too (in particular the ansi libraries).

    LIBRARY               GEM
    --------------------  ------------------------------
    ansicode.rb           ansi
    progressbar.rb        ansi
    logger.rb             ansi
    tracepoint.rb         tracepoint
    dictionary.rb         dictionary
    recorder.rb           recorder
    ostructable.rb        ostructable -or- openhash
    openobject.rb         openhash
    opencollection.rb     openhash
    opencascade.rb        openhash
    openhash.rb           openhash
    openmodule.rb         openmodule
    fileable.rb           fileable
    enumerablepass.rb     enumargs

* Deprecations Without Current Replacement

The libraries have been deprecated but do not yet have replacements.
Seperate gems for these are planned though.

    bbcode.rb
    ini.rb
    settings.rb
    xmlhash.rb

* Deprecations Merged Into CORE

These libraries have been deprecated because their functionality was merged into
the CORE library and/or made available in some another way.

    1stclassmethod.rb   #method! and #instance_method! are now part of CORE.
    elementor.rb        #per has been added to CORE.
    elementwise.rb      #ewise has been added to CORE.
    consoleutils.rb     #ask is in CORE, for the rest see Ansi or Clio project.
    attr.rb             Added Module#attr_setter to CORE, and separated the rest in MORE.

* General Deprecations

These libraries have simply been deprecated because they were found lacking in
some significant fashion.

    nilstatus.rb        Poved rather useless, not to mention trivial.
    heap.rb             Heap was just an alias for PQueue anyway. Use 'pqueue' instead.
    dependency.rb       Other solutions exist that are much better (like Advisable).
    classmethods.rb     #class_extend solution is more robust.
    ziputils.rb         Have a look at Folio (gem install folio) for replacement.
    unheritable.rb      Implementation is trivial and usefulness questionable.
    instantise.rb       Replaced by instance_function.rb.

* Other Enhancements

  * Fixed Proc#curry to work with #define_method (Thanks to R.Potter)
  * Module#class_extension has been renamed to #class_extend (require 'facets/class_extend').
  * kernel#instance is no longer in core; now it is an extra monkey patch for #instance_eval.
  * Kernel#this has been removed. It is equivalent to 'method(__method__)'.
  * BlankSlate is now an alias for BasicObject, and will be deprecated in the future.
  * Kernel#method! and Module#instance_method! now use a global variable for their cache.
  * #object_state (old name was #state) has been added to core.


## 2.6.0 / 2009-07-03

Facets 2.6.0 removes htmlfilter.rb and cssfilter.rb due to licensing
incompatability. These scripts are now available as a separate package
called 'htmlfilter'. Also removed are a few MORE libs that were too
expiremental and/or not robust enough. Effectively this finishes up
the "spring cleaning" of the MORE lib mentioned a few releases back.

But it also marks a new start in trimming MORE down further. We have
decided to do this for three reasons 1) Some of the MORE libs would
be better served as separate projects. 2) Facets will become a tighter
library, primarily focused on extensions. And 3) all libraries involved
will become easier to maintain and thus more robust in the long run.

This release also fixes an important arity bug with the recently added
Module#extend method --one of the very few actual core overrides in Facets.

Changes:

* 7 Major Enhancements

  * Removed htmlfilter.rb due to licensing issues.
  * Also removed cssfilter.rb ('gem install htmlfilter' now)
  * Removed rwdelegator.rb, simply not a robust solution.
  * Removed buildable.rb, api is too confusing.
  * Removed meta.rb which was not very useful and too expiremental anyway.
  * Removed prototype.rb, which needs it's own project.

* 3 Minor Enhancements

  * Removed Kernel#__HERE__ as it simply cannot work.
    (Ruby 1.9.2 will offer #source_location for the same, btw)
  * Returned binding/opvars to core.
  * Added Integer#length as suggested by Victor H. Goff III.

* 1 Bug Fix

  * Fixed arity issue with Module#extend.


## 2.5.2 / 2009-04-07

Facets 2.5.2 is a simple maintentance release which fixed a few issues
in the new to_hash.rb library. This release also added String#lowercase
and String#uppercae.

Changes:

* 1 Major Enhancement

  * added string/uppercase and lowercase

* 1 Minor Enhancement

  * adjustments to to_hash.rb


## 2.5.1 / 2009-03-05

Facets 2.5.1 fixes a few bugs, makes some small but nice additions
and improves 1.9 compatibility.

The most important addition to make note of is Object#extend, which has
been overridden to allow a block parameter. This is one of only two or three
actual "monkey patches" in all of Facets. The block, when provided,
is used to create an annonymous module which then extends the reciever.
This is a "good practice" way to extend objects, rather than using class_eval
on the singleton class.

Special thanks to Erik Veenstra, Pit Capitan and especially Sandor Szücs
for their contributions to this release.

Changes:

* 7 Major Enhancements

  * added Hash#group_by_value (thanks to Erik Veenstra)
  * added String#file
  * added Hash#new_with (Pit Capitan)
  * added module/extend.rb, now can take a block.
  * added hook.rb
  * added to_h_auto
  * overhauled to_hash.rb, now has multiple methods

* 10 Bug Fixes

  * corrected ostruct.rb to test for frozen state on updates
  * fixed String#left_align
  * fixed conflict between test_name.rb and test_arguments.rb
  * fixed Enumreable#split when reciever is empty array
  * fixed coruption of reciever by Hash#collate (thanks to Tilo Sloboda)
  * fixed Array#to_h, h={} was not initialized
  * fixed test of Module#conflict according ruby19
  * fixed Hash#dearray_singluar_values
  * association.rb stores reference when using #new
  * changed Array#product to make it compatible to ruby 19, deleted block parameter

* 5 Minor Enhancements

  * split enumerable/collect into map_with_index and compact_map
  * improved Array#to_h for 1.9 using flatten(1)
  * Dictionary#replace can take regular Hash too
  * move test_to_hash.rb from more to core
  * Doc'd that UnboundMethod#name returns Symbol in 1.9, but String in 1.8


## 2.5.0 / 2008-11-23

Facets 2.5.0 is an important milestone in the development of Facets.

This release has been tested against Rails' ActiveSupport library.
As long as Facets is loaded after ActiveSupport, everything
should work fine. Of course, there's no counting for real world
trials, but all ActiveSupport testcases pass under this scenario.

Secondly, this release is the first of two (or three) down-scaling
releases intended to remove all the remaining "excess" from the
library. This is being done for a variety of reasons. Some scripts
are substantial enough to be one their own and have been spun-off
into separate largely compatible projects. In this release:

  If you were using...   Use this project instead...

    annotations.rb         Anise

    bytes.rb               RichUnits
    times.rb

    command.rb             Clio
    consoleutils.rb

A few others scripts have been deprecated, without an alternative
recourse, simply because they were too weak, such as  uploadutils.rb,
or highly experimental, such as chain.rb and eventhook.rb.

Although this release constitutes an over all slimming down of Facets,
two excellent new libraries have been added.

1) *ini.rb* by Jeena Paradies. While YAML is frequently used by
Rubyists for configuration files, a full-on serializer like YAML
is often overkill. INI files provide a lightweight solution
specifically geared for configuration.

2) *filter.rb* by Brian Candler offers lazy evaluation chains of
Enumerable methods. This is an elegant way to optimize contiguous
maps, selections, etc. --effective even on infinite enumerators.
(Note, the name of this library may be changed in the next release.)

While work remains to be done, I am happy to say, Facets is
finally beginning to approach the level of solidity I set out to
achieve just over a year ago. Thank the Maker!

Special thanks to Brian Candler, Jeena Paradies and Tyler Rick.

Changes:

* 9 Major Changes

  * added Brian Candler's Enumerator::Filter
  * added sparse_array.rb (was old harray.rb)
  * added Jeena Paradies' ini.rb
  * renamed CacheDelegator to Memoizer
  * renamed DictionaryMatcher to just Matcher
  * deprecated bytes.rb and times.rb (use RichUnits instead)
  * deprecated uploadutils.rb; ziputils.rb will be (use Folio)
  * deprecated annotations.rb (use Anise instead)
  * deprecated command.rb and consoleutils.rb (use Clio instead)

* 5 Minor Changes

  * deprecated chain.rb (very expiremental)
  * deprecated eventhook.rb (moved to ToadCode project)
  * deprecated tagiter.rb (moved to ToadCode project)
  * moved Hash#symolize_keys and #stringify_keys to core lib
    (still recommend #rekey instead though)
  * switched to git as of 2.4.5

* 4 Bug Fixes

  * memoize.rb, cache was at class-level, now at instance-level
  * binding/caller.rb, fixed require for callstack.rb
  * fixed missing require in string/tabto.rb
  * Fixed some bugs with Time#ago/Time#hence not changing years
    correctly when you changed months.
    (For example, Time.utc(2008, 1, 1).ago(12, :months) incorrectly
    returned 2009-01-01 instead of 2007-01-01.)
    Changed Time#ago/Time#hence to still work if passed negative number.


## 2.4.5 / 2008-10-02

Facets 2.4.5 is a maintaince release. This release is notable however in that
it will likely be the last that to use SVN. Facets will be switching to Git.
Also, some libraries that have been flagged "to be deprecated" for some time
will finally be so.

Changes:

* 8 Major Enhancements

  * Re-added date.rb to lore library, and removed from core.  (#r1014)
  * Much improved date.rb extension now in Lore library.  (#r1027)
  * Deprecated kernel/suppress. Use Exception.suppress from now on.  (#r1040)
  * Deprecated string/style.rb. Use English project instead.  (#r1074)
  * Console namespace is no longer supported (for Ansicode).  (#r1077)
  * enumerable/mode.rb, Enumerable#mode returns array since there can be more than one.  (#r1079)
  * OpenCascade automatically creates nodes, use foo? to query.  (#r1056)
  * Change #index_of to #index which now takes a block.

* 14 Minor Enhancements

  * OpenStruct.new can now take a default block, like Hash.new.
  * Moved variablize methods out of metaid.rb and into separate files (string/ and symbol/).  (#r1042)
  * Added Time#advance.  (#r1046)
  * Speed up of Integer odd/even methods.  (#r1057)
  * Array#index now takes a block (this is a core override).  (#r1059)
  * Spilt file/write.rb into separate method files (append, create, writelines).  (#r1073)
  * Modified Enumerable#split to behave like String#split.  (#r1076)
  * hash/op.rb, split into separate method files.  (#r1081)
  * Added string/modulize. string/methodize handles path names now too.  (#r1085)
  * Class#cattr is now part of core.  (#r1089)
  * Modified Enumerable#split to behave like String#split.  [minor]
  * Removed Rope class. If anything this will have a separate project.
  * Added doc/news.html and doc/authors.html to website (temporarily?).
  * Added zlib.rb to Lore library.

* 7 Bug Fixes

  * OpenStruct#to_h dups internal table.  (#r1015)
  * Fixed require of string/xor in bicrypt.rb.  (#r1039)
  * integer/odd.rb, fixed Ruby 1.9 condition.  (#r1080)
  * class/cattr_*.rb fix require bug
  * opencascade.rb, fixed bug when accessing sub-hash.
  * typecast.rb, fixed require for string/methodize.
  * Fixed Pathname#glob to ensure use of ::File.


## 2.4.4 / 2008-09-01

Facets 2.4.4 includes a major bug fix that caused Facets not to load properly,
having to do with a Time extension. The problem has been fixed. In addition,
this release put Facets only a few pending adjustments away from full
Rails/ActiveSupport compatibility.

Changes:

* 10 Major Enhancements

  * Added string/mask providing powerful string manipulation.  (#997)
  * BasicObject is now just a synonm for BlankSlate unless Ruby 1.9.  (#1000)
  * Added Symbol#plain?, Symbol#query? and Symbol#setter?  (#1011)
  * Removed Time#to_date.
    * Due to clobberd RI Docs (!) this should have been in Lore lib date.rb
    * Moved to Lore date.rb. (#1012)
  * Re-added date.rb to lore library, and removed from core.  (#1014)
  * Much improved date.rb extension now in Lore library.  (#1027)
  * Deprecated kernel/suppress. Use Exception.suppress from now on.  (#1040)
  * Improved date.rb and moved to LORE library, and removed from CORE.  [major]
  * Deprecated kernel/suppress. Use Exception.suppress from now on.  [major]
  * Deprecated String#to_time.
    * This method reqiures the loading of a number of other standard libs.
    * We can reconsider adding it again if we decide these other libs should be core.
    * Or if we find a more suitable way to define the method.

* 17 Minor Enhancements

  * Moved style.rb to string/stylize.rb  (#998)
  * Renamed string/subtract to string/op_sub.
    Old name will remain for time being for compatability. (#1002)
  * Module#instance_method_define? now only applies to public methods.  (#1003)
  * Array#index accepts a block (one of the few core overrides).  (#1004)
  * Moved Hash#<< from hash/update.rb to hash/op_push.rb  (#1005)
  * Add facets class files (eg. facets/string) have been made dynamic.  (#1013)
  * Moved variablize methods out of metaid.rb and into separate files (string/ and symbol/).  (#1042)
  * Added Time#advance.  (#1046)
  * Added qua_class.rb. Yea. It really is my favorite.
  * Added simple functional test that loads all of Facets.
  * Added a benchmark for measuring how fast Facets loads. (Core < 1sec!)
  * Made Module#alias_method_chain a public method (for better Rails support).
  * Wrapped Nilclass#to_f in 1.9 condition.
  * float/round.rb redirects to numeric/round.rb.
  * numeric/float.rb holds rounding methods for all classed Numeric, Integer and Float.
  * Replaced Kernel#instance_exec with Mauricio's version.
  * Improved String#each_char to work like Ruby 1.9.
    * This loads strscan.rb.
    * It is wrapped in a 1.9 condition.

* 8 Bug Fixes

  * Hash#<< now returns self  (#1001)
  * OpenStruct#to_h dups internal table.  (#1015)
  * Fixed require of string/xor in bicrypt.rb.  (#1039)
  * Fixed facets.rb to use relative paths.
  * Fixed cgi.rb (CGI is a class not a module).
  * OpenStruct#to_h dups internal table.  [bug]
  * Fixed require of string/xor in bicrypt.rb.  [bug]
  * date.rb (stamp) fixed ref to constant FORMAT.


## 2.4.3 / 2008-08-14

Facets is almost fully interoperable with ActiveSupport and Ruby 1.9.
We will continue to improve this interoperability in upcoming releases.

As a REMINDER, Facets 2.4+ now encourages:

  require 'facets'

This is better than cherry-picking methods. It may seem counter-intuitive,
but it actually proves more advantages to do this for the sake of
improved interoperability. The practice of cherry-picking can become
problematic if other dependent libraries have cherry-picked different
methods. In those cases these distinctions go unaccounted and untested.

Note that this release does not include a setup.rb script. We are working
on a new version of this script, which we plan to include in the next release.

This release give special thanks to the following people for their contributions:
Ken Bloom, Nick Caruso, Evgeniy Dolzhenko, Andy Freeman, Tomasz Muras and Dave Myron.
And of course, to anyone else I failed to mention that has contributed.

(NOTE: 2.4.3's changes may actually be long to 2.4.2. Notice the releases are
only two days apart. There was an issue with 2.4.2 and it had to be replaced
immediately. So take the distinct with a grain of salt.)

Changes:

* Additions

  * Add Time#trunc and Time#round to Core.
  * Add Array#recursively and fixed bug in Hash#recursively.
  * Add Kernel#instance method which provides a fluent interface to private object space.
  * Add Symbol#plain?, Symbol#query? and Symbol#setter?
  * Add Hash#symbolize_keys and #stringify_keys.
  * Add File#split_root.
  * Add #glob and #glob_first as extensions to Pathname.
  * Add NilClass#ergo whic points back to kernel/ergo.
  * Add #bump method to VersionNumber class.
  * Add String#mask providing powerful string manipulation.
  * Add Ken Bloom's DictionaryMatcher class (will be renamed in future version)

* Deprecations

  * Deprecate Hash#keys_to_s and Hash#keys_to_sym.
    * These are the original versions of these methods.
    * But now we can use #rekey(:to_s) and #rekey(:to_sym) instead.
  * Deprecat ruby.rb, which was a sort 1.9 compatibility layer.

* 22 Major Enhancements

  * Changed File#rewrite to not use the in-place change of the string.
  * Renamed Class#to_pathname and #to_methodname to #pathize and #methodize.
  * Removed Console:: namespace for ANSICode.
  * Moved Mentalguy's lazy.rb to core!
  * Added Indexable and Stackable to core.
  * BasicObject is now just a synonm for BlankSlate unless Ruby 1.9.  [major]
  * Moved Indexable and Stackable to core.
  * Renamed arguments.rb and CLI::Arguments to argvector.rb and Argvector.
  * Added optional argument to Dictionary#first and #last.
  * Moved binding/opvars from core to more.

* 19 Minor Enhancements

  * Improved File#rootname --it is now more robust.
  * Made FileUtils#whereis a module_function again.
  * Created Lore library to house extensions to Ruby's standard library.
  * Re-added facets class files (eg. facets/string) and are now dynamic.
  * Added block to Array#index.
    * This is one of the few core overrides in Facets.
    * It is a feature already in Ruby 1.9.
  * Added Jim Weirich's BlankSlate class.
    * This is a temporary measure be compatible w/ AcitveSupport's BasicObject.
  * Split kernel/load.rb into require_all.rb and require_local.rb.
  * Split module/alias.rb up into alias_accessor, alias_module_function and alias_method_chain.
  * Renamed string/subtract to string/op_sub.
    Old name will remain for time being for compatability. [minor]
  * Moved style.rb to string/stylize.rb  [minor]
  * Added warning to bytes to use RichUnits instead.
  * Updated warn line fore eventual deprecation of fileshell and arguments.*
  * Added facets-load.rb to allow old school cherry picking.*
    * Between 2.0 and 2.4 require 'facets' simply added core to LOAD_PATH.
    * Starting with 2.4 it loads all of core automatically instead.
    * facets-load.rb provides a way to use the old behavior.
          require 'facets-load.rb
          require 'kernel/with'
          require 'symbol/to_proc'
    * This adds the path to the end of LOAD_PATH to prevent any load conflicts.

* 5 Bug Fixes

  * Fixed Time#hence changed years when changing months.
  * Fixed Time#hence to flip year correctly when adding months.
  * Hash#<< returns self
  * Fixed String#pathize.
  * Module#instance_method_defined? now only applies to public methods.

* Administrative Enhancements

  * While not perceptible to an end user, there are now 3 divisions: lib/core, lib/lore, lib/more.
  * Modified script/test to display $LOAD_PATH before running tests.

## 2.4.2 / 2008-08-12

Just some more of those great old work your ass off changes.

Changes:

* Major Enhancements

  * Added Ken Bloom's DictionaryMatcher class from Ruby Quiz #103.
    (Note this class will probably be renamed in the future.)
  * Changed File#rewrite to not use the inplace change of the string.
    * If you were using the function, change your code to use File#rewrite! instead.
    * Or, modify your code ot use the new behavior.
    * This change can make for a slippery bug, so be sure to check for it!
  * Moved live.rb to facets-live.rb.
  * Added kernel/instance method which provides a fluent interface to private object space.

* 5 Minor Enhancements

  * Added sow generation forms.
  * Spilt Time#trunc into separate file.
  * Remove old log files --shouldn't version control these.
  * Added note to FileList to add glob options parameter.
  * Added optional argument to Dictionary#first and #last.

* Other Enhancements

  * Move "lore" tests to test/lore (lore are extensions to Ruby's standard lib).
  * Added test/core, test/lore and test/more.
  * Added time/test_round.rb
  * Added array/recursively.
  * Added time/round.
  * Time#to_date makes the public (it already existed in Ruby!)
  * Fixed Time#hence to flip year correctly when adding months.
  * Work on documentation using new Sow system.
  * Moved meta.rb to more/kernel/meta.rb and merged facets/core.rb into facets.rb.
  * Added more/kernel directory --hey not every extension can be core.
  * Adjusted loadpath and moved lazy.rb to core!
  * Moved remaing files to subdirectory locations.
  * Moved most core libs to core/.
  * Move most more files to the more directory.
  * Added lore and more directories.
  * Added facets/core directory. Yes, I'm spiliting the lib again.
    * Loadpath will be used, so user inteface will stay the same.
    * Setup.rb will be adjusted to recognaize loadpath.
  * Removed Rope class. If anything this will have a separate project.
  * Moved setup.rb to script/setup.
    * This will either be replaced with configure/install scripts.
    * Or, depend on a separate ruby setup.rb project.
  * Added recorder.rb to consider in work directory.
  * Added admin directory.
  * Added "TO BE DEPRECATED" message to ruby.rb.
  * Added all methods from ruby.rb as individual core methods.
    * These are the methods that overlap with 1.9.
    * They are encased in 'unless RUBY_VERSION' caluses.
  * Imporved file/rootname --now much more robust.
  * Added Kernel#to_yamlfrag to yaml.rb as way to output yaml w/o the "---" header.
    * Perhaps not the most robust solution, but okay for now.
    * Maybe a poor name for the method, but you got a better one?
  * Made FileUtils#whereis a module_function again like it used to be. Because:
    (1) that seems to be the way most other FileUtils methods are (cd, mkdir, cp, ...) and the most
        obvious way that users would WANT to use FileUtils: FileUtils.whereis("ruby").
    (2) I see module_function used in other comparible parts of Facets: UploadUtils, ConsoleUtils,
        ZipUtils, FileUtils#safe_ln, ...
    (3) My code that relied on the old module_function behavior was breaking
        What were you thinking changing it?? ;)


## 2.4.1 / 2008-04-03

This release takes aim at improving compatability with ActiveSupport.
It also reintroduces an improved paramix.rb.

Changes:

* 4 Major Enhancements

  * A much improved paramix.rb has been returned to the library.
    * There a no longer capitialize module methods at all.
    * Use Module#[] and mixin_params[] instead.
  * Deprecated behavior.rb. It was not robust.
  * Added basex.rb, for working in any encoding base using any character set (base62 is the default).

* 3 Minor Enhancements

  * Comparing to ActiveSupport, found 63 extension clashes, but most are due to 1.9 features.
    The rest should be compatible.
  * Reatomized a number of Kernel and String methods. Reatomization is nearly complete.
  * Continued work on reatomizing core extensions (nearly complete now).


## 2.4.0 / 2008-03-24

Facets 2.4 is a major step forward for Facets. It is perhaps the release
that 2.0 should have been, but of course it took the actual 2.0 release
to make 2.4 possible. Some annoyances you may have encountered in updating
your code to 2.0 are now fixed. And from 2.4 on, Facets will now be
settling down into simple refinement release cycles for a while.

The main change under the hood is to bring everything up to the top
lib/facets/ directory. No longer are the libraries sorted by category.
I had done so for a long time to make it easier to track the various libs,
but in the end it was only making it more diffcult to deal with build tools
and packaging.

For the end-user, the largest change is a new emphisis on:

  require 'facets'

This is better than cherry-picking methods. It may seem counter-
intuitive, but it actually proves more advantantages to do this
for the sake of interoperability than the practice of cherry-picking.
The reason is simply because others may have cherry-picked different
methods, and those distinctions go unaccounted and untested.

Also with this release, to bolster the use of require 'facets',
some lack-luster extensions have been deprecated and namespace usage
has been improved. In addition, we are getting very close to full
ActiveSupport, and Ruby 1.9, interoperability. Expect this
to be complete in the next minor release or two.

Changes:

* Enhancements

  * String#to_re and String#to_rx have swapped default behaviors. #to_rx escapes, #to_re does not.
  * The Console namespace is being deprecated. command.rb and arguments.rb now use CLI naemspace.
  * #compare_on and #equate_on are now "mixin methods" Comparable() and Equateable().
  * Enumerable#product, #combintations and #permutations have change to be Ruby 1.9 compatible.
  * thread.rb, map_send, et al, block is passed to send instead of yielding on result.
  * namespace.rb has been renamed to methodspace.rb.
  * Ruby 1.9 defined a new Proc#curry method, so Facets version has been made compatible.
  * The old curry method is now called #partial, as in "partial application".
  * Deprecated interface.rb. Perhaps a better approach but nonetheless extraneous.
  * Deprecated paramix.rb. A better way is to use a capitialized methods. (Perhaps a lib for that?)
  * Brought back a few web related libs, htmlfilter.rb and cssfilter.rb in particular.
  * camelcase and snakecase are core extensions. For specialized styles use String#style in style.rb.
  * Renamed ArgVector to CLI::Arguments
  * Moved one_nine.rb to ruby.rb
  * Moved test/test_one_nine.rb to test/test_ruby.rb.
  * Updated requires for "one_nine" to just "ruby" b/c of backports to 1.8.7.
  * Added warning to Rick Kilmers's unit system.
    * Moving Rich Kilmers's units system to it's own package.
    * Three are alternate unit systems available and Facets should work with any of them.
    * Will keep a fair amount of the Time extensions though.
  * Moved nil/status.rb to nilstatus.rb
  * Got rid of Method#curry and Method#partial since they just convert to Procs.
  * Made op_esc.rb a separate module rather thanan extension.
  * Deprecated with_reader, with_writer and with_accessor for attr_singleton_reader, &c.
  * Deprecated Hash#pairs_at. Use Hash#slice instead from core.
  * Fixed the namespaces of some extensions.
  * Added prime directory and files.
  * Removed all "prime" extension files.
  * Move mattr to module.
  * Fixed require bug in time methods.
  * Reverted memomize.rb back to original code --will come back to later.
  * Added stylizer.rb to replace stylize.rb
  * Array #recursively is not only called #traverse.
  * Added case/stylize methods to more/facets/string.
  * Renamed more/string/facets/titlecase to captialize_all.
  * Added uri and xoxo tests.
  * Progressive work on memoize and elementor.
  * Functor no longer privatizes =, == and =~.
  * Properly split conversion.rb.
  * Some string methods extracted from stylize.rb.
  * Moved random.rb to more/.
  * Renamed namespace.eb to methodspace.rb.
  * Moved autoreload to more/facets/kernel.
  * Removed old curry.rb.
  * Added cgi.rb with some standard extensions.
  * Deprecated paramix.rb.
  * Added xmlhash.rb and returned uri.rb extensions to the library.
  * Added #method_name to Date class.
  * Remove cut-bases AOP, now in it's own library.
  * Converted compare_on.rb to Paramtric Mixins.
  * Split fileutils up into individual methods.
  * Renamed console.rb to what it should be consoleutils.rb.
  * Update to command.rb integrating MasterCommand and Command into a single class.
  * Added options back into multiglob_r.
  * Improved cloneable.rb to be a true deep dup/clone mixin using Ken Bloom's suggestion.
  * Added tasksystem.rb.
  * Added enumerable/combinations.
  * Added openhash and tracepoint.

* Bug fixes

  * Fixed bug with #peek in stackable.
  * Fixed bug in Kernel#object_hexid.
  * Fixed bug in multiglob_r so it will NOT follow symlinks.
  * Fixed test_keyize.rb.

* Adminstrative Changes

  * This was a fairly large and fast-paced update, so unfortunately not all changes are listed this time.
  * Added ri generation to setup.rb.
  * Updated README and allowed doc/ to be included in package.
  * Finally completed removal of all embedded tests.
  * Organized all libs between core, more, class and mixin.


## 2.3.0 / 2008-02-01

Amoung other changes with this release, cloneable.rb is now a true deep
dup/clone mixin; tracepoint.rb returns to the library.

Changes:

* 4 Major Enhancements

  * Cloneable provides true deep cloning.
  * Moved hash_keyize.rb to CORE as hash/keyize.rb.
  * Added tracepoint.rb back to the library.
  * Added hash/collate.

* 3 Bug Fixes

  * Fixed multiglob_r bug, so it will NOT follow symlinks.
  * Added a couple of missing binding requires.
  * Fixed test_keyize.rb.

* 6 Admistrative Changes

  * Reorganized library into smaller groups: core, more, class and mixin.
  * Remove admin/svn subdir.
  * Remove admin/log.
  * Add admin tasks.
  * Moved admin tasks to admin directory.
  * Added admin directory.



## 2.2.1 / 2007-12-22

This release get rid of the underlying methods subdir.
All method redirects are now in core, to ensure there
are no more name clashes.

Changes:

* Method Renames

  * Moved string/format.rb to string/wrap.rb.
  * Updated String#brief.
  * Moved binding/cflow.rb to caller.rb.
  * Moved core hash/keyize to more.

* Other Enhancements

  * Fixed up binding extensions.

* Administrative Adjustments

  * Got rid of methods subdir. All method redirects are in core/.
  * Moved doc/wiki to apiwiki b/c of Rubyforge's wiki.
  * Removed doc/api dir.
  * Added wiki.
  * Renamed a couple test tasks.
  * Update per-module/class files.
  * Moved methods and groups task to trash.
  * Added test class/remove_descendents.rb.
  * Added all remaining per-method require libs from methods/ (will need to wrok through these over time).
  * Added trash work directory.
  * Adjust text according to per-method file changes.
  * All hash method, but the conversion methods, are now represented in core/facets/hash.
  * Added a few more Hash per-method files.
  * Add per-method libs for hash.
  * Updated facets/string.rb.
  * Renamed ROLLRC to facets.roll.


## 2.2.0 / 2007-12-13

This release provides improved rdocs and prepares facets for use with Ruby 1.9.
It also adds Matthew Harris' duration.rb library. Bug thanks to Matthew!

Changes:

* Additions

  * Added Matthew Harris' Duration class.
  * Added Hash#slice and Hash#except (didn't we have this before?)
  * Added registerable.rb, updated history.
  * Added #include_as to facets/namespace.rb.
  * Added op.rb to string.rb.
  * Added String/op.rb with String#- method.

* Method Renames and Reorganizations

  * The name Array#unzip didn't makes sense, it was renamed to #modulate (though #collate seems better?)
  * Renamed Enumerable#collate to #mash (Map hASH); #collate and #graph remain aliases for the time being.
  * Renamed accessor #attributes to #instance_attributes.
  * Renamed Enumerable #collate to #mash. (old name, along with graph, will be an alias for time being)
  * Divided enumerable/collect into split.rb and each.rb as well.
  * Moved mapsend.rb to thread.rb.
  * Updated mapsend.rb to focus on threads.
  * Moved continuation extensions to more lib.

* Deprecations

  * Deprecated Module#include_and_extend. Just use both silly.
  * More lib pp_s.rb has been removed. Use #pretty_inspect instead.
  * Removed continuation from core.
  * Removed pp_s.rb (use pretty_inspect) add continuation.rb.
  * Remove kernel/require_esc.rb.

* Other Enhancements

  * integer/bitmask.rb has changed a bit --pun intended ;) Deprecated some methods and now use "~" instead of "-" to clear bits.
  * Split binding extensions up a bit more finely --eval.rb sprouted here.rb, self.rb and defined.rb.
  * Move Time#stamp out of conversion.rb and into time/ dir, and remove to_s alias.
  * Preliminary addition of Matthew Harris' excellent duration.rb lib (will integrate with times.rb better in future).
  * Minor edit to basicobject.rb in light of 1.9.
  * Minor adjustments to lazy.rb to fix warnings by Ruby 1.9.
  * Added if clauses to handle upcoming Ruby 1.9 gracefully. Facets should now be just about ready for use with 1.9.

* Documentation Enhancements

  * A lot of rdoc updates to core extensions --as promised ;)
  * Just about every method now has at least a brief explinaiton and an example.

* Administrative Adjustments

  * Moved task/config.yaml to meta/ per new Ratch.
  * Moved task/special to task/doc.
  * Updated todo list (in dev/).
  * Copied log/history.rd to CHANGES.
  * Removed log/history.rd and log/todo.rd
  * Fixed stylize.rb for use with 1.9 (fixed case statement).
  * Separated kernel/returning, now that #tap will be in 1.9.
  * Updated facets.rb for use with 1.9.
  * Separated time/stamp.rb.
  * Divided binding up into a few more pieces.
  * Fixed kernel/instance to play nice with 1.9.
  * Added test for string/op.rb.
  * Added test_collect.rb split-offs and test_mash inplace of test_collate.
  * Cleanup test headers.
  * Added 1.9 check in continuation/create.rb.
  * Add a couple new task for rdoc gen.
  * Added nbsp to quickopts task.
  * Work on website using siteparts.


## 2.1.3 / 2007-11-28

This release fixes four bugs --one being fairly serious, as it prevented
require 'facets' from working at all.

Changes:

* 4 Bug Fixes

  * Fixed oddity in Enumerable/collate.
  * Fixed issue that prevented loading of facets.rb.
  * Array#to_h used flatten, but it needed to be flatten(1).
  * Move core/main.rb back to core/facets.rb as it conflicts with lib in more/.


## 2.1.2 / 2007-11-22

Changes:

* Additions

  * Added Exception#details.

* General Enhancements

  * Dir::multiglob no longer handels -/+ modifiers. Use FileList instead.

* Administrative Adjustments

  * Fixed task/install script.
  * Improved task/changes.


## 2.1.1 / 2007-11-16

Changes:

* Additions

  * Added kernel/ergo.rb.
  * Added pp_s.rb (Questionable addition, but we'll leave it for now.)
  * Added validation.rb. This is here for Nitro's sake --better techinques may replace it in the future.
  * Added Console::Logger to logger.rb (may be separated in future).
  * Added option arity to command.rb.

* Deprecations

  * Removed tracepoint.rb.

* Bug fixes

  * Fixed bug in command.rb that clobbered options.
  * Fixed options bug in command.rb.


## 2.1.0 / 2007-11-10

Major changes include a new and much-improved command.rb, a new BiCrypt
class for simple two-way crypotgraphy, as well as attr_reader!, 
attr_writer! and attr_accessor! for flag attributes, plus 
alias_xxx methods for all attr_xxx methods.

Changes:

* Additions

  * Added BiCrypt class for simple two-way encryption.
  * module/attr.rb now has attr_reader!, attr_writer! and attr_accessor!
  * All attr_xxx methods have coresponding alias_xxx methods.
  * Added UniversalOptions module.
  * Added "tester" attribues attr_xxx!. Also added alias_xxx for all attr_xxx methods.

* Enhancements

  * command.rb has been completely rewritten. The API has changed completely!
  * There is no longer a Commmand::Optoins class. Use Console::Arguments instead.
  * Moved common alias methods from attr.rb to alias.rb.
  * MasterCommand now passes (args, opts), until 1.9 is main stream.
  * Cleaned up enumerable/permutation.rb
  * Added -q option to zip method in ZipUtils.
  * Ok. #p is back. This will in fact be in 1.9, so we're good.

* Bug fixes

  * Fixed bug in Enumerable#cluster_by which returned nil instead of [].
  * Fixed minor bug in arguments.rb that prevented proper repeat parameters.
  * Fixed bug in to_console.
  * Fixed bug in enumerable/cluster_by (returned nil instead of []).
  * Fixed bug in Hash#- Thanks to Xavier Shay.
  * Fixed to_h in Command::Options

* Admin Changes

  * Added dev/test
  * Renamed RELEASE to WHATSNEW
  * Added injecting test and cleaned up.
  * Added comment for potential future #is.
  * Added top-level log directory.
  * Remove #q reference from RELEASE.
  * Cleanup of test_initializer.rb.


## 2.0.5 / 2007-11-07

Minor release that fixes a couple of bugs and adds the last of
adopted methods from Gavin Sinclair's Extensions project.

Also, renamed #p to #q, because of multiple args problem. 
I don't know how Ruby 1.9 plans to handle multiple args.
Will deprecate for 1.9 anyway so doesn't matter much.

Changes:

* Additions

  * Added final methods Gavin Sinclair's Extensions project. (Noah Gibbs)

* General Improvements

  * Made #alias_method_chain compatible with current ActiveSupport version.
  * Rename #p to #q, because of multiple args problem.
  * Allow Class#initializer to return the attribute names.

* Bug fixes

  * Fixe return bug in hash/op.rb.
  * Fixe bug with Dictionary#initialize.
  * Fixe bug with Hash#-. (Xavier Shay)

* Admin Adjustments

  * Fixed package name in icli.yaml.
  * Added name field to meta/icli.yaml.
  * Added meta/icli.yaml.
  * Added a RELEASE file to hold current release notes.
  * Added log task.
  * Added changelog file in doc/log/.


## 2.0.4 / 2007-11-04

Changes:

* Unsorted Changes

  * Up'd version to 2.0.4.
  * Update task/groups.
  * Removed extest task. We will no longer need it.
  * Minor update to rdoc.yaml.
  * Renamed old changelogs.


## 2.0.3 / 2007-11-02

Changes:

* Unsorted Changes

  * Touch up to methods task.
  * Update rsync filter
  * Minor updates fixing issues highlighted by running crosstest.
  * Many minor bug fixes after running against crosstest.
  * Added usage support for __foo options.
  * Fixed a many a test after running against crosstest.
  * Removed load task. It did not isolate the libs, so wasn't effective.
  * Added a number of new tasks.
  * Rename SMTP_TLS to Smtp_tls for Rdocs.
  * Moved rdoc.yaml to config/.
  * moved task/config to task/config/general.
  * Update tasks.

  * Added array/only,  symbol/to_proc (where did it go?) and hash/select.

  * Update roll file.
  * Moved test_command_options to test_command.
  * Update dictionary test to check dup and autohash.
  * Fixed autohash and dup bugs.
  * Verbatim support for Rails' version of #alias_method_chain.
  * Remove site/ directory.
  * Moved rsync filter up too.
  * Moved doc/site/ up to doc/.
  * Added javascript directory to doc/.

  * Updates across the board.
  * Updates to stylize and command.rb.
  * Made facets.rb a shortcut to facets/facets.rb (this is for Rolls, better way?)
  * Oh smack. Lots of stuff fixed.

  * Remove version.txt. No longer needed.
  * Removed meta/project.yaml, replaced by facets roll file.

  * Modifications to command.rb, snapshot and rbsystem.
      * Merged command.rb and command_options.rb into command.rb.
      * Added to_data aliases to snapshot.rb
      * Minor additions to rbsystem. Rather than System, maybe Ruby?

  * Removed embedded test from overload.rb.
  * Allow OpenStruct#initialize to take a setter block.
  * Downloader needs 'wb' flag rather then just 'w'.
  * Fixed typo and removed embedded test.
  * Fixed bug in command_options.rb, putting the class back in the Console namespace.

  * improved module/traits.rb


## 2.0.2 / 2007-10-08

Changes:

* Administrative Changes

  * Cleaned up some test and updated version to 2.0.2
  * Update methods to eleminate duplicate file names between lib/core and lib/methods


## 2.0.1 / 2007-10-06

Changes:

* Unsorted Changes

  * updated version to 2.0.1
  * minor bugs fixes
  * update methods task to display each file as it process it
  * added benchmarks for some enumerable methods.
  * moved demo/bench/bench_factorial to an demo/bench/integer subclass
  * added Erik Veenstra to AUTHORS for work on enumerable/group_by and cluster_by
  * minor improvement to test task to specifically read test_*.rb files
  * removed enumerable/partition.rb
  * move enumerable/partition.rb methods to collect.rb.
  * Improved Integer#of.
  * Minor improvements to collect.rb and partition.rb
  * Deprecated nonuniq!, bug fixed cluster_by and aliased group_by and partition_by.
  * Renamed Enumerable#partition_by to group_by (like Ruby 1.9) and fixed bug in cluster_by.


## 2.0.0 / 2007-10-02

Changes:

* General Enhancements

  * Added Oliver Renaud to the AUTHORS list (oops!)

* Bug fixes

  * Fix requires in `cut.rb` and `attributes.rb`.
  * Fix `String#brief` in `format.rb`.

* Unsorted Changes

  * removed 1stClassMethod from "more" docs
  * removed 1stClassMethod as a rdoc target (now in Core target)
  * update install and rdoc tasks
  * moved string/test_index.rb to string/test_nchar.rb
  * updated indexable tests
  * update string.rb to include string/nchar.rb
  * moved index.rb to nchar.rb
  * clean up string/index.rb
  * moved facets.rb to fore directory
  * add comment to groups task
  * added groups task
  * updated all extrension group files (array.rb, binding.rb, etc.)
  * uncapitalize meta files
  * update methods task a bit more, plus related configuration
  * updated methods task
  * removed lib/core --this is generated content (may be renamed too)
  * added load and stats tasks
  * update install task --this replaces setup b/c of Facets' special install needs
  * update project file
  * removed lib/facets
  * moved remaining libs to fore (will later consider an additional subdivision)
  * move facets/fore to fore/facets
  * move facets/more to more/facets
  * added ;ob/core, more and fore
  * move memorize
  * removed io and net directories
  * moved io/redirect.rb to more/ioredirect.rb and net/smtp_tls.rb and net/uploadutils.rb libs to more too.
  * few more libs moved to more/ directory
  * moved all the most obvious more libs to the more directory
  * moved fore "grouping" libs to fore directory
  * moved "fore" libs to fore directory
  * create for and more directories (yes, you know what's coming ;)
  * renamed remain.rb (was main_as_module.rb) to just main.rb
  * improved rdoc task and project.yaml file
  * better docs for OpenObject
  * improved method hiding
  * documentation touch ups
  * fixes for conversion.rb rather than conversions.rb
  * updated to website docs
  * moved demos to demo/sample
  * added bench and sample dir to demo
  * moved spy.html to light.html
  * menum change to webpage, fixed core doc link
  * moved metadata files to meta/ (info/ or box/ would be better?)
  * updated test_conversion.rb for to_h/to_hash
  * reverse_each instead of each for after advice in advice.rb
  * final fix to to_h/to_hash discrepency
  * added a Path and Root features to Pathname (good idea?)
  * update advice.rb test and moved old cut test to dev/scrap
  * updated advice; removed preinitialize.rb to trinkets project (it was too expiremental)
  * command_filter.rb needs to considered/developed; moved to dev/new/
  * fixed interface.rb fo singelton methods
  * updates to tests
  * whole lot of small bug fixes
  * add tests to revision control
  * removed old cut test (moved to dev/scrap)
  * working on tests
  * added read.rb (taken from readwrite.rb)
  * split readwrite.rb into read.rb and write.rb
  * remove string/unpack.rb, offset can be had using '@' format instead
  * renamed conversions.rb to conversion.rb, fixed some requires
  * improved attr.rb
  * some cleanup of enumerable extensions
  * setup annotations demo
  * add non-embedded tests
  * finally brough over toadcode prototype.rb and cleaned it up enough to be useful
  * removed annotations subdir
  * moved annotations/ann.rb and attr.rb to annotations.rb and attributes.rb
  * remove annotations.rb
  * moved annotations/settings.rb up a dir
  * remove settings.rb
  * chnaged multiton_id(e) to multiton_id(*e,&b)
  * updated test task
  * added Christoph Rippel to authors lists
  * added doc header to new multiton class
  * update to new version of multiton
  * playing around with multiton2.rb
  * renamed dev/try to dev/new
  * created dev/old to temporarily house old versions of libs that have been replaced.
  * fixed quick.html documentation
  * used old wiki.gif as email.gif instead
  * fixed config.yaml publish entry
  * some minor updates to index.html
  * moved site to doc/site
  * update to publish task
  * updates of tasks
  * added kernel/report.rb to hold debug/warn extensions.
  * renamed reporting.rb to silence.rb
  * update reporting.rb (created report.rb from it)
  * task work
  * clean up dev finis
  * cleanup dev just a bit more
  * continue cleanup of dev directory
  * moved dev/twiki to misc/
  * removed dev/core
  * moved require_directory.rb to misc/
  * added dev/misc for code scraps that might be useful but are not straight lib or task code
  * more dev changes
  * organize dev better
  * cleanup of dev continues
  * cleanup of dev dir
  * clean up dev dir more
  * some cleanup of dev directory
  * almost completed advice lib
  * added comment about possible update
  * deprecate instance_send and instance_map
  * work on rdoc task
  * work on rdoc task
  * added dev/cut dir
  * no reason to track .config
  * clean up trunk
  * added todo comment
  * added advice.rb to replace old aspects.rb
  * removed aspects.rb (sucked), added prototype.rb (infancy) and adjusted to class_extension.rb
  * removed #to_roman (now part of the English project)
  * cont. work on aop and cuts
  * fixed IMG tag bug
  * added yaml.rb
  * move #here convenience method to binding/eval (separate?)
  * added in order to remove kernel/misc.rb
  * consolidate string/regesc
  * added module/methods
  * updates to include and attr
  * fixed Range#umbrella
  * more organization of docs
  * orginizing docs
  * update val.rb
  * added proc/fn.rb (from kernel/misc.rb) and fixed typo in compose.rb
  * moved misc.rb to val.rb
  * better organization of some kernel methods
  * moved #here alias to eval.rb
  * minor updates and some bug fixes (modspace what broke)
  * removed file/yaml.rb in favor or just yaml.rb
  * moved this to facets/yaml.rb
  * work on aop system
  * Added aop.rb, and cut.r and recursive.rb
  * moved cut.rb to dev (old version will be deprecated)
  * added to_hash to Dictionary, and minor mods to others
  * oops, no need for enumerator directory
  * moved threaded_send.rb to mapsend.rb
  * moved threaded_send out of enumerable/ dir
  * updates to elementor.rb
  * merged instance_map into threaded_send
  * removed map_send
  * merging map_send with threaded_send
  * cont work on elementwise methods
  * divide elementwise functions betwee two libs
  * uniq.rb is merged into count.rb
  * removed count.rb (uniq.rb will become count.rb)
  * continued refinement of enumerable extensions
  * general improvements to the organization of enumerable extensions
  * removed facets/cli dir
  * moved all cli libs from facets/cli to facets/
  * moved cli support files to facets locations
  * moved cli lib to facets main (also modified functor)
  * renamed hash/reverse to hash/merge (it contains #reverse_merge)
  * remove instance_intercept (moced to Trinkets project)
  * continued modification of those tasky tools
  * removed lib/more (this is it!)
  * moved M-Z of more/facets to facets (this is it!)
  * moved A-L of more/facets to facets (this is it!)
  * removed lib/core (this is it!)
  * moved lib/core/facets.rb to lib/facets.rb (this is it!)
  * moved lib/core/facets to lib/facets (this is it!)
  * added file/yaml.rb
  * added a list of libraries considered "core"
  * continued work on build tools
  * change tools for core/more convergence (so help us god!)
  * added conversion requirement to some core libs
  * update methods task
  * update quick.html to mirror rdoc changes --still needs work though
  * remove old rdoc task
  * added rdoc section (minimal) to tool/config.yaml
  * nope. remove site/rdoc
  * add rdoc dir, should we?
  * remove site/rdoc in preperation for new way
  * facets.rb belongs to core/
  * renamed some doc files
  * removed src/core
  * move src/core/lin to lib/core
  * added kernel/constant
  * remove src/core/web
  * moving more of core to top-level (svn sucks!)
  * moving core support files to top-level
  * removed src/more
  * move src/more/lib to lib/more
  * made lib dir (to replace src)
  * added settings.rb which points to annotations/settings.rb
  * moved svn to annotations/ subdir
  * moved dev files to top-level as part of more transition
  * temporarily removed dev/more
  * moved annotations demo to demo dir
  * added demo folder
  * add dev/more
  * remove struct again! (stupid svn)
  * moved file to top-level doc as part of more transisiton
  * bullshit svn crap
  * ann moved back to more (strongly considering annotations for it's own project)
  * build moved back to more
  * aop moved back to more
  * cast moved back to more
  * crypt moved back to more
  * exts moved back to more
  * file moved back to more
  * meta moved back to more
  * misc moved back to more
  * model moved back to more
  * struct moved to back to more
  * moved sync back to more
  * moved commandoptions.rb to command_options.rb
  * rewrote command and command options libs
  * initial Subversion import


## 1.8.54 / 2007-03-21

The following list of changes also includes changes from intrim releases,
`1.8.51 / 2007-02-19`, `1.8.49 / 2007-02-16`, `1.8.20 / 2007-02-06` and
`1.8.8  / 2007-01-31`. Unfortuantely the transition form darcs to git, 
led to some information loss in this regard.

Changes:

* Unsorted Changes:

  * added reqiure to ostruct.rb test
  * fix to command.rb's initializer
  * fixed bug with times.rb beginning_of_year and beginning_of_month
  * replaced pqueue and heap with new working class (thanks to Olivier Renaud)
  * fixed bug in ormsupport.rb (this will be moved out of facets in next release)
  * added empty? to dictionary (removed old subclass of Hash)
  * significant improvements to command.rb thanks to Tyler Rick
  * added tests to elementwise and tap
  * fixed test for elementwise and op_tilde_self
  * added enumerable/map_send
  * added thread_map and thread_map_send thanks to greg
  * added operator "~@" for enumerable/elementwise
  * added more/consoleutils.rb
  * added string/cleave
  * added capitalize_all thanks to Richard Laugesen
  * cartesian_product is an alias of enumerable/cart
  * added array pad thanks to Richard Laugesen
  * added kernel/tap
  * fixed test/unit load issues
  * converted facet/ requires to facets/core or facets/more as needed
  * further improvements to arguments.rb (looking good!)
  * improved symbol/self/generate
  * bug fix kernel/autoreload arguments needed to be in opposite order
  * add to_xoxo
  * removed bad character codes in multiplier.rb
  * used yaml to allow json.rb to work for all object in general
  * improvements to functor (note: is to_a and to_proc okay?)
  * add test to string/bytes.rb
  * bug fix to nilclass/op_cmp
  * fixed enumerable/op_pow to use enumerable/cart
  * added array/op_div
  * adjustments to xmlbuilder and htmlbuilder dur to buildingblock changes
  * improved buildingblock.rb
  * simplified interface of arguments.rb (still a little more to do)
  * improvements/simplifications to Dir.multiglob
  * added new authors to list
  * fixed misspelling of behavior.rb (was bahvior.rb)
  * removed #own from base list in facets.rb (really need a standard for "singleton class")
  * minor adjustments to uploadutils
  * fixed bug in aspects.rb that would not handle args of wrapped method
  * Symbol#to_s optimization, had to remove freeze
  * updates to fileutils/stage (stage worth keeping?)
  * update to credits
  * fix bug in kernel/ask, returns more than one character
  * cleanup of enumerbale/graph (no effective change)
  * new super fast enumerable/cart by Thomas Hafner (replaces #cross)
  * improved multiglob rountines (accept '+' and '-' prefixes)
  * No longer will track project file via scm until it settles
  * fixed bug in attr_tester, thanks Dov!
  * added weekdays to times.rb thanks to Ryan Platte and Dave Hoover
  * improvements to dictionary.rb (no longer a subclass of Hash) thanks Jan!
  * re-replace openhash with openobject
  * improvements to ann.rb and ann_attr.rb. works, yea!
  * fixed bug in string/singular.rb
  * changed enumerable/cross into enumerable/cart and cartesian_product
  * openobject returns (openhash was a bad name, thanks george)
  * moved enumerable/cross to enumerable/cart (cartesian_product)


## 1.8.0 / 2007-01-24

The list of changes also includes intrim releases `1.7.46 September 8, 2006`,
`1.7.38 August 31, 2006`, and `1.7.30 August 23, 2006`.

Changes:

* Additions

  * Add facets/automatic.rb, very cool, albiet experimental, way to load core methods automatically!
  * added hash/insert; like store but only if key isn't already present
  * added module/include_and_extend
  * added File::mulitglob_sum; accumulates file patterns, and accepts '+' and '-' prefixes
  * added module/module_method; like module_function but makes method public
  * added module/include_function_module; attempts to properly include one function_module into another
  * kernel/yaml convenience method for YAML::load
  * added kernel/supress; supress errors while executing a block (nice DHH!)
  * added symbol/chomp, like string#chomp
  * added proc/to_h; converts an assignment proc into a hash
  * proc/bind; bind a proc to an object, returning a method
  * added module/prepend; provides dyanamic method wraps for modules, and static wraps for classes
  * added module/new; use a module as if it were a class
  * added module/alias_accessor
  * kernel/instance_class; yet anouther meta_class name, but a more sensicle name this one
  * added kernel/populate; populates an object's inst. vars from a hash or assingment block
  * added kernel/daemonize; one last thanks to DHH!
  * added enumerable/injecting; like inject but automatically returns the memo from the block
  * added kernel/object_send, a true public-only send method
  * added kernel/silence_stream; output to null device; thanks DHH!
  * added kernel/instance_values, thanks DHH!
  * added Config:inspect for rbconfig
  * added hash/pairs_at (aking to values_at)
  * added _why's metaid methods (meta_class, meta_eval, etc.)
  * added kernel/enable_warnings to complement silence_warinings
  * added integer/to_roman
  * added logical operators for hash (and/or)
  * array/to_path convert ans array to a path string
  * array/index takes a block
  * added fileutils/compress; very simple convenience methods for archiving folders
  * added fileutils/stage adn staged, a means of transfering files accoring to preset rules
  * added kernel/ask, simply command to get console input
  * added populate.rb, mixin for classes that need on a basic initializer
  * added version_number.rb (a specialized tuple)
  * added uploadutils.rb
  * added Joel VanderWerf's great script.rb script
  * added Austin's minitar.rb --it's just too damn useful!
  * added htmlfilter.rb very nice html escape class
  * added dependency.rb, allwos method to have dependend execution (like rake tasks)
  * added arguments.rb this is for parsing console command arguments
  * add new version of annotations: ann.rb and ann_attr.rb
  * added File::yaml? to roughly detect if a file is a yaml file

* Renamed Features

  * Rename #superior to #super_at.
  * OpenObject = OpenHash (OpenObject will eventually be deprecated)
  * renamed quaclass to qua_class
  * renamed openobject to openhash !!!

* Deprecations

  * had to remove taskable.rb for now (implementation won't work as toplevel include)
  * deprecated (yored) kernel/own, yet another term for the singleton class
  * removed dataobject.rb (was never used)
  * deprecated (yored!) module/inject; what a silly method
  * deprecated kernel/require_facet (no longer needed)

* Bug fixes

  * Fix enumerable/partition_by.
  * memoize should now work at toplevel
  * minor bug fix to httpaccess

* General Enhancments

  * Add buildingblock.rb, replacing builderobject.rb.
  * HtmlBuilder and XMLBuilder aer now based on BuildingBlock
  * adjust require for "yored" files
  * minor improvements to basic object (object_self to access kernel methods)
  * ostuct adjustment, use #instance_delegate to get underneth the open access
  * module/include_as is now based on module/namespace (thanks Pit!)
  * minor adjustments to methods for (class<<self;self;end)
  * facets.rb now references facets/sys.rb
  * adjust old annotation.rb (now in yore) to use openhash

* Admin Adjustments

  * further updates to project info file (need to stop versioning this)
  * deprecated (yored) builderobject.rb (poor implementation)
  * moved deprecated #facet_require to yore lib
  * minor doc change to instance_intercept.rb
  * doc change to methodfilter.rb (maybe deprecat in future)
  * moved old module/namespace implementation to yore

* Unsorted Changes

  * moved plugin.rb to ratchets/library project
  * proper credit for multiton goes to Ara T. Howard!!!! Also improvements.
  * remove library.rb (move to ratchets/library project)
  * updated autovivify.rb to use openhash
  * improvement to command.rb
  * imporved time/stamp
  * reimplemented proc/to_method for more sensible behavior
  * reimplemented module/namespace, very clever thanks to pit captain
  * added module_load and module_require, e.g. load into and require into
  * reimplemented instance_exec, should be much improved
  * doc updates to inflect.rb
  * updates to Hash op_add, reverse_merge, and rekey
  * each_slice is now just an alias via enumerator & fixes to partition_by
  * minor adjusment to multiglob
  * modified all.rb (not recommended!) to require facets/sys
  * modifications to project information file (should this be versioned?)
  * created yore lib to store deprecated features (good idea!)
  * modified PROJECT info file
  * added module class/module_load and _require
  * remove facet/ redirect lib from darcs repository
  * OpenObject is now OpenHash (OpenObject still exist for backcompat)
  * kernel/returning is a stub for kernel/with
  * added proc/update as alias for #call per Tim Pease use of Proc as Observable
  * added behavior.rb by Nobuyoshi Nakada (plan to improve)
  * rewrote taskable.rb using classes to represent tasks; it is much improved
  * openobject.rb doc updates
  * major update to functor which is now a subclass of Proc (should be faster)
  * improvements to dictionary.rb to go along with additions of first and last
  * small improvements to command.rb
  * removed uses of __class__ for object_class and solidified usaged of #as in basicobject.rb
  * deprecated ostruct shadow methods (i.e __table__) in favor of #instance methods
  * added test to module/alias_method_chain
  * imporvements to instance_exec thanks to Mauricio Fernandez
  * improvements to kernel/send_as
  * improvements to kernel/as
  * minor doc addition to kernel/as
  * fixed syntax in hash/op_add.rb
  * imporvements to hash/partition_by thanks to Gregory of Laurel
  * added Mauricio Fernandez to authors
  * added addtional work library lore
  * moved "calibre" project information files
  * moved a number of "in the works" libs to ToadCode project
  * removed predicate.rb, an expiremental logic system, and moved to ToadCode
  * Added plugin.rb, an indirect require mechinism, ie. a plugin system
  * remove one.rb and moved to ToadCode project, this was just silly/fun library
  * Added library.rb which is a library ledger system (used to be roll.rb)
  * added kernel/with which instance_eval's a block on with's subject
  * rekey is an improved version of normalize_keys (ie. the basis of symbolize_keys)
  * multiglob is like glob but handles a list of patterns
  * proper access to openstruct's underlying table
  * minor adjustment to taskable.rb
  * minor adjustment to #dresner docs
  * minor adjustment to #as
  * simple doc addition to setup.rb
  * doc fixes and losening toplevel constraint to Object in taskable
  * made OpenObject #update and #merge public; added to_hash
  * minor "public" fix to main_as_object
  * removed unorder_store and store_only; added first/last to dictionary
  * continued improvements to command.rb
    added some new callbacks such as option_missing;
    also handles method_missing properly now
  * minor adjustments to module::@+
  * added string/rewrite
  * test fixes to module/include_as
  * documentation fix for class_extension
  * minor edit to supermethod (also finish #superior removal)
  * cleanup kernel/set_with code
  * update kernel/metaclass can now take a block
  * added hash#+ and hash#- (op_add and op_sub)
  * added cache to enumerable/every
  * minor updates to facets.rb
  * removed kernel/superior (silly name)
  * minor modifications ot PROJECT file
  * [add] more/autovivify.rb expiremental lib.
  * [update] Minor fix to command.rb to not use Kernel methods as subcommands.
  * [update] Work on annotation.rb to improve support for :self.
  * [deprecate] enumerable/permute.rb (replaced by permutation) and minor test fix to linkedlist.rb
  * [added] linkedlist.rb (thanks Kirk Haines!)
  * [added] enumerable/sum (thanks to Gavin Kistner)
  * [added] array/each_combo and combos (Eunumerable.combinations will be deprecated eventually)
  * [rename] changed enumerable/permute to permutation
  * [update] annotation.rb, fixed :self key
  * [added] pathname/op_div
  * [deprecated] hash/each.rb
  * [removed] hash/each.rb, this variation of Hash#each is too "dangerous" in practice
  * [update] module/self/op_add.rb: fixed inclusion order
  * annotation.rb, return annotations of self when key is :self [updated]
  * module/self/op_add.rb and op_sub.rb - traits like features [added]
  * minor improvemtns to module/clone_using and integrate
  * command.rb: minor change to docs [update]
  * openobject.rb (added NilClass#to_openobject) [update]
  * enumerable/each_slice.rb [replace]
    Ruby already has #each_slice if you require 'enumerator'. And for 1.9,
    I believe, this will be present automatically. So Facets' each_slice
    has been replaced with a simple redirection to require 'enumerator'.
    Ruby's version is slightly different in that it won't check arity if
    a slice count is not given. For this, use enumerable/each_by.
  * array/delete_at.rb [removed]
    Ruby's Array class already has a #delete_at method,
    although this is another method at odds with Hash.
    Use #delete_values_at instead.
  * moved File.bitbucket to File.null (but bitbucket was so "fun"! ;)
  * added nilclass/to_path
  * added kernel/load_local
  * added kernel/callee
  * added enumerable/eachn, integer/each and integer/of
  * re-added array/delete_values_at
  * added filetest/self/root
  * added cache.rb
  * moved Dir.bitbucket to File.bitbucket
  * removed task file in favor of sake based util/
  * added main_as_module
  * added doublemetaphone (Thanks Lawrence Philps!)
  * rewrote taskable.rb
  * minor doc fix to association.rb
  * added symbol/to_s which caches the result for speed up
  * additions and adjusments related to hash/delete_at
  * added Dir.bitbucket
  * update to array/op_fetch to include op_store
  * updated docs and util tasks
  * minor changes
  * added filesystem.rb
  * taskable should now work at the toplevel too
  * still working the organization as Reap/Sake change
  * started setting project tasks up for sake
  * updates to enumerable each_slice
  * updated names of meta files
  * added trace to command.rb
  * organizational changes


## 1.7.0 / 2006-07-25

Changes:

* Additions

  * Add Infinity class.
  * Add `tkxml.rb`.
  * Add singleton Annotations.
  * Add Cuts implimentation.

* Improvements

  * Improve command.rb with error catch. (Jonas)
  * Improve #wrap_method, no need to undef method before redefining.
  * Improve String#singular and plural.
  * Improve #normalize_keys to take a proc instead of a "send" parameter.

* Bug fixes

  * Add #to_a to OpenObject.
  * Fix instance_interception test.

* Miscellaneous Enhancements

  * Add hash/op_div.rb and array/op_div.rb.
  * Allow tasks to do arguments (all dependent tasks must take same args)
  * Separated integer/op_mul from compose, op_mul now composes and Integer#of.
  * added work dir to repo
  * doc cleanup
  * remove kernel/called and fixed callee,__callee__ and __method__.
  * just about prefected OpenObject
  * keys_to_sym to symbolize_keys usage
  * remove explore dir, perhaps better to do without midstage



## 1.6.0 / 2006-07-20

Changes:

* Additions

  * Add `PrivateAccess` expiremental class.
  * Add `Hash#reverse_merge` (from ActiveSupport).
  * Add core methods `Enumerable#divide`, array and hash op_div, kernel/meta.
  * Add Jan Molic's Debugger(Logger) to explore.
  * Add `Symbol::generate`.
  * Created subclass `AutoDictionary`, now used by `Dictionary.auto`.
  * Add new implementation of `OpenObject` in Facets/EXPLORE.
  * Add `deep_clone` (thanks Jan Molic).
  * Add `Hash.auto` (thanks Jan Molic).
  * Add `annotation` and `instance_intercept` to Facets/EXPLORE.
  * Add `Kernel#to_data`.
  * Add Daniel Berger's `Hash#to_stuct`.
  * Improve `Proc#to_method` and `Kernel#instance_exec`.
  * Add `instance_exec` (duh).
  * Add `object_clone` and `object_dup`. These object_ methods are intended
    as non-overridable (although you can if you must).
  * Add facets/explore libs.
  * Add settings.rb from glue.

* Renamed Features

  * Retained `::alpha` but changed `::auto_key` to `::auto_alpha`.
  * Rename Hash methods `keys_to_s` and `keys_to_sym` to `stringify_keys`
    and `symbolize_keys`. Both now depend on `normalize_keys`.

* Deprecations

  * Deprecate BasicObject (bad implementation).
  * Remove BlankSlate alias to BasicObject.
  * Remove generate_method_name methods
  * Remove kernel/generate_method_name, not thread safe.
  * Remove moodule/generate_instance_method_name, not thread safe.
  * Deprecate generate_method_name and generate_instance_method_name.
  * Deprecate `::key_new` and `:value_new`, use ::new.by_key and ::new.by_value instead.

* Bug fixes

  * Fix to nilclass#status (accept single parameter).
  * Adjustments to stringify_keys, record normalize_keys.
  * Minor bug fix to `alias_method_chain`.

* Other Enhancments

  * Updated Dictionary class.
  * Work on OpenCascade, and `Hash#having_fallback` features.
  * Minor update to tagiterator.rb.
  * OpenObject uses `self[]` instead of `@table[]`.
  * Rewrote openobject as a subclass of Hash with a method filter.
  * Rewrote annotation.rb and moved into more/.
  * Move ValueHolder in snapshot.rb to Snapshot::ValueHolder.

* Admin Changes

  * Add meta docs to darcs.
  * Add _darcs expection to FileList.
  * Fix compatiblity with Reap.


## 1.4.5 / 2006-07-05

Changes:

* Additions

  * Add NilClass#status which allows a message to be passed through a failure chain.
  * Add Module#alias_method_chain from Rails as a cleveridiom for module-based method wrapping.
    A limited solution, but since there's no standard solution as of yet, well support til then.
  * Add Enumerable#cascade, cascade a list of actions on each  element of an enumerable.


## 1.4.4 / 2006-07-03

Changes:

* Bug fixes

  * The `#method missing` in HtmlBuilder effected by BasicObject fix
    (use __self__.method instead of __method__).

* Improved Features

  * Update Functor, by adding `@self = function.binding.self`.

* Renamed Features

  * Change WebAgent to Web.

* Deprecations

  * Removed hash/keys_to_iv b/c it is a poor name. Since the alternative
    of #keys_to_instance_variables conveys the wrong idea, decided to just
    get rid of this. Instead use the hash#variablize_keys which is also
    Rails compatibile.


## 1.4.3 / 2006-06-27

* Administrative Adjustments

  * Move ProjectInfo to proj/info.
  * Better arrangment of repository,


## 1.4.2 / 2006-06-21

This release makes adjustments to BasicObject, further reducing unhidden
methods. Among them __object__, __method__ and #as. Also added `#method_missing`
that detects shadow methods and rebinds them to Object. Keep in mind that woun't
help you if you override method_missing which is typical for this class.

This release also marks the first use of Darcs version control manager!

Changes:

* Improvements

  * Adjusted BasicObject slightly, further reducing unhidden methods.

* Bug fixes

  * Fixed bug in BasicObject#__self__.

* Administrative Adjustments

  * Started using Darcs --finally!
  * Transition to Darcs has interupted ChangeLog though :(


## 1.4.0 / 2006-05-05

Changes:

* Additions

  * Added Cookie, HTTP and HTTPAccess of ...'s library.
  * Added OpenCascade, which is like OpenObject but chains access.
  * Added MenTalguy's lazy.rb which include's Future and Promise classes.
  * Added task.rb, which provides a Rake interface compatible task
    system, but that can be used in any code.

* Improvements

  * Improved Hash#traverse (it now does all traversing before yielding).
  * Console::Command also now supports run-on flags (eg. -xvzf).
  * Updated tuple.rb so that when a string is converted to a Tuple (#to_t)
    the values wll be made integers if they are composed of only numbers.
    If you need all strings you can use a block since the block bypasses
    this auto coercement, eg. to_t{ |v| v }.

* Renames

  * OpenObject's __get__ and __set__ methods have been changed
    to __fetch__ and __store__ to correspond to the Hash methods.

* Depreacetions

  * kernel/me, kernel/methodname and kernel/method_name have all been
    deprecated in favor of the 1.9 standard kernel/__method__ and
    kernel/__callee__.
  * Console::Application is deprecated and is no longer an alias for
    Console::Command.
  * More's classinherit.rb has been removed, and classmethods.rb will be
    too in  another version or two. You should transition all uses of
    these to core/module/class_extension.rb.


## 1.3.1 / 2006-04-17

Changes:

* Deprecations

  * Deprecated `String#to_arr`.

* General Enhancements

  * Slightly adjusted `String#to_a`.


## 1.3.0 / 2006-04-05

Changes:

* Additions

  * Ported parts of Nitro's Glue library to Facets.
    * more/aspects.rb
    * core/module/on_included.rb
    * core/module/expirable.rb
    * core/enumerable/accumulate.rb
  * Added xoxo.rb, json.rb and rtals.rb.

* General Enhancements

  * Repaired missing data files for units.rb.
  * Moved cattr methods from module/ to class/.
  * The mattr methods are in limbo at the moment (they were aliases for cattr).


## 1.2.1 / 2006-03-29

Changes:

* Renamed Features

  * `Kernel#meta` has been renamed to `Kernel#instance`.


## 1.2.0 / 2006-03-24

Changes:

* Additions

  * Add zimba.tm's `String#modulize`, `pathize` and `methodize`.
  * Add some Gem methods, self/active?, self/gemspec, self/gempath.


## 1.0.3 / 2006-02-10

Changes:

* Additions

  * Added _why's `Array#modulo`.

* General Enhancements

  * Last ditch attempt to keep Facets and Calibre as one project.


## 1.0.0 / 2005-12-04

Okay. Now we've finally hit our 1.0.0 relase. Yea! Does it desrve 1.0 at this point?
Ah, well close enough. Mainly there won't be anymore silly development names ;)

Changes:

* General Enhancements

  * Sped up string#similarity.
  * By popular protest deprecated usage of "AClass.use Facets, :amethod".
  * Created nicer layout of facets/support, /group, /english (one day /method).
  * Odd sets of facets have been move to facets/group/, eg. facets/group/inflect.
  * All is now well preped for a Rolls release should that ever come about.


