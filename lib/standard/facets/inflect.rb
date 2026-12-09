# = Inflect
#
# English singular and plural noun inflections.
#
#     require 'facets/inflect'
#
#     "boy".plural         #=> "boys"
#     "tomato".plural      #=> "tomatoes"
#     "goose".plural       #=> "geese"
#
#     "boys".singular      #=> "boy"
#     "tomatoes".singular  #=> "tomato"
#     "geese".singular     #=> "goose"
#
# A word is inflected by its ending. There are three kinds of entry,
# and more can be added:
#
#     Inflect.word 'ox', 'oxen'         # an irregular word
#     Inflect.word 'equipment'          # a word with no plural
#     Inflect.rule 'lf', 'lves'         # an ending
#
# Of the endings that match a word the longest is used, so a rule that
# overrides another needs only to be longer than it. A whole word given
# by +word+ comes before any ending. It is also found as the last part
# of a compound, after a hyphen, underscore or space, so that "foo_child"
# becomes "foo_children", but not as the end of a longer word: "price"
# is not "rice".
#
# == ActiveSupport
#
# String#pluralize and String#singularize are provided as other names
# for #plural and #singular. All four are included from a module, so
# where ActiveSupport has defined its own on String, those are the ones
# used. The two libraries have different rules and do not always agree.
#
# CREDIT: Trans
#
module Inflect

  @singular_of    = {}
  @plural_of      = {}
  @singular_rules = {}
  @plural_rules   = {}

  class << self

    # Define a word and its plural, both ways. With one argument the
    # word is its own plural.
    #
    # The word is found at the end of a compound too, so "foo_child"
    # becomes "foo_children", and capitalized (Goose, Geese).
    def word(singular, plural=nil)
      plural ||= singular
      singular_word(singular, plural)
      plural_word(singular, plural)
    end

    # Define a word for a plural only, as "cactus" for "cacti" while
    # "cactus" still becomes "cactuses".
    def singular_word(singular, plural)
      @singular_of[plural] = singular
      @singular_of[plural.capitalize] = singular.capitalize
    end

    # Define a plural for a word only.
    def plural_word(singular, plural)
      @plural_of[singular] = plural
      @plural_of[singular.capitalize] = plural.capitalize
    end

    # Define an ending and its plural, both ways.
    def rule(singular, plural)
      singular_rule(singular, plural)
      plural_rule(singular, plural)
    end

    # Define the singular of a plural ending only.
    def singular_rule(singular, plural)
      @singular_rules[plural] = singular
      @singular_regex = nil
    end

    # Define the plural of an ending only.
    def plural_rule(singular, plural)
      @plural_rules[singular] = plural
      @plural_regex = nil
    end

    # The singular of an English word.
    #
    #     Inflect.singular("boys")      #=> "boy"
    #     Inflect.singular("tomatoes")  #=> "tomato"
    #
    def singular(word)
      word = word.to_s
      found = whole_word(word, @singular_of) and return found
      @singular_regex ||= ending_regex(@singular_rules)
      inflect(word, @singular_regex, @singular_rules)
    end

    # The plural of an English word.
    #
    #     Inflect.plural("boy")     #=> "boys"
    #     Inflect.plural("tomato")  #=> "tomatoes"
    #
    def plural(word)
      word = word.to_s
      found = whole_word(word, @plural_of) and return found
      @plural_regex ||= ending_regex(@plural_rules)
      inflect(word, @plural_regex, @plural_rules)
    end

    # Remove all words and rules, or those of one direction, :singular
    # or :plural.
    def clear(type = :all)
      if type == :singular || type == :all
        @singular_of.clear
        @singular_rules.clear
        @singular_regex = nil
      end
      if type == :plural || type == :all
        @plural_of.clear
        @plural_rules.clear
        @plural_regex = nil
      end
    end

    private

    # Look the word up among the whole words, or else its last part,
    # where it is a compound.
    def whole_word(word, words)
      return words[word].dup if words.key?(word)
      last = word[/[A-Za-z]+\z/]
      if last && last != word && words.key?(last) && word[-last.size - 1] =~ /[^A-Za-z]/
        return word[0...-last.size] + words[last]
      end
      nil
    end

    # A pattern for any of the endings. The leftmost match in the word
    # is the one found, which is the longest ending.
    def ending_regex(rules)
      endings = rules.keys.sort_by{ |e| -e.size }.map{ |e| Regexp.escape(e) }
      /(#{endings.join('|')})\z/i
    end

    def inflect(word, regex, rules)
      return word.dup if word.empty? || rules.empty?
      word.sub(regex) do |ending|
        from = ending.downcase
        to   = rules[ending] || rules[from]
        # keep the letters the two endings share as they were written
        same = 0
        same += 1 while same < from.size && from[same] == to[same]
        rest = to[same..-1]
        rest = rest.upcase if ending =~ /[A-Z]/ && ending == ending.upcase
        ending[0, same] + rest
      end
    end

  end

  # Words with no plural.

  word 'equipment'
  word 'information'
  word 'money'
  word 'species'
  word 'series'
  word 'fish'
  word 'sheep'
  word 'deer'
  word 'moose'
  word 'hovercraft'
  word 'news'
  word 'rice'
  word 'Swiss'

  # Irregular words.

  word 'alias'     , 'aliases'
  word 'analysis'  , 'analyses'
  word 'bacterium' , 'bacteria'
  word 'basis'     , 'bases'
  word 'buffalo'   , 'buffaloes'
  word 'child'     , 'children'
  word 'crisis'    , 'crises'
  word 'criterion' , 'criteria'
  word 'curriculum', 'curricula'
  word 'datum'     , 'data'
  word 'foot'      , 'feet'
  word 'goose'     , 'geese'
  word 'hive'      , 'hives'
  word 'index'     , 'indices'
  word 'knife'     , 'knives'
  word 'life'      , 'lives'
  word 'louse'     , 'lice'
  word 'man'       , 'men'
  word 'matrix'    , 'matrices'
  word 'medium'    , 'media'
  word 'memorandum', 'memoranda'
  word 'mouse'     , 'mice'
  word 'movie'     , 'movies'
  word 'octopus'   , 'octopi'
  word 'ox'        , 'oxen'
  word 'person'    , 'people'
  word 'potato'    , 'potatoes'
  word 'quiz'      , 'quizzes'
  word 'shoe'      , 'shoes'
  word 'spectrum'  , 'spectra'
  word 'status'    , 'statuses'
  word 'stratum'   , 'strata'
  word 'testis'    , 'testes'
  word 'thesis'    , 'theses'
  word 'thief'     , 'thieves'
  word 'tomato'    , 'tomatoes'
  word 'tooth'     , 'teeth'
  word 'torpedo'   , 'torpedoes'
  word 'vertex'    , 'vertices'
  word 'wife'      , 'wives'
  word 'woman'     , 'women'

  # A singular for one plural, where the word has another plural.

  singular_word 'cactus', 'cacti'

  # A plural for one word, where the plural has another singular.

  plural_word 'axis', 'axes'

  # Endings.

  rule 'child'  , 'children'
  rule 'person' , 'people'
  rule 'man'    , 'men'       # fireman, woman
  rule 'human'  , 'humans'
  rule 'german' , 'germans'
  rule 'roman'  , 'romans'
  rule 'norman' , 'normans'
  rule 'ottoman', 'ottomans'
  rule 'shaman' , 'shamans'
  rule 'talisman', 'talismans'
  rule 'mouse'  , 'mice'      # dormouse
  rule 'fish'   , 'fish'      # catfish
  rule 'wife'   , 'wives'     # housewife
  rule 'knife'  , 'knives'    # penknife
  rule 'rf'     , 'rves'
  rule 'ero'    , 'eroes'
  rule 'ch'     , 'ches'
  rule 'sh'     , 'shes'
  rule 'ss'     , 'sses'
  rule 'ay'     , 'ays'
  rule 'ey'     , 'eys'
  rule 'oy'     , 'oys'
  rule 'uy'     , 'uys'
  rule 'y'      , 'ies'
  rule 'x'      , 'xes'
  rule 'lf'     , 'lves'
  rule 'ffe'    , 'ffes'
  rule 'af'     , 'aves'
  rule 'us'     , 'uses'
  rule 'ouse'   , 'ouses'
  rule 'osis'   , 'oses'
  rule 'ox'     , 'oxes'
  rule ''       , 's'

  # Endings with a singular only.

  singular_rule 'of' , 'ofs'   # proof
  singular_rule 'o'  , 'oes'   # hero, heroes

  # Endings with a plural only.

  plural_rule 's'   , 'ses'
  plural_rule 'ive' , 'ives'   # not to catch wife
  plural_rule 'fe'  , 'ves'    # not to catch perspectives

  # The methods Inflect gives to String.
  module StringMethods

    # The singular of an English word.
    #
    #     "boys".singular      #=> "boy"
    #     "tomatoes".singular  #=> "tomato"
    #
    def singular
      Inflect.singular(self)
    end

    # The plural of an English word.
    #
    #     "boy".plural     #=> "boys"
    #     "tomato".plural  #=> "tomatoes"
    #
    def plural
      Inflect.plural(self)
    end

    # ActiveSupport's name for #singular.
    def singularize
      Inflect.singular(self)
    end

    # ActiveSupport's name for #plural.
    def pluralize
      Inflect.plural(self)
    end

  end

end

class String
  include Inflect::StringMethods
end
