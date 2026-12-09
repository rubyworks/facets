covers 'facets/inflect'

test_case Inflect do

  WORDS = [
    %w[American Americans], %w[analysis analyses], %w[archive archives],
    %w[baby babies], %w[bay bays], %w[box boxes], %w[bureau bureaus],
    %w[bus buses], %w[business businesses], %w[calf calves],
    %w[chief chiefs], %w[child children], %w[chorus choruses],
    %w[church churches], %w[company companies], %w[course courses],
    %w[crash crashes], %w[criterion criteria], %w[disco discos],
    %w[factory factories], %w[fax faxes], %w[fireman firemen],
    %w[fish fish], %w[foot feet], %w[fox foxes], %w[garage garages],
    %w[goose geese], %w[grown-up grown-ups], %w[half halves],
    %w[hero heroes], %w[highway highways], %w[hive hives],
    %w[horse horses], %w[hovercraft hovercraft], %w[kiss kisses],
    %w[knife knives], %w[life lives], %w[loaf loaves], %w[man men],
    %w[memo memos], %w[mouse mice], %w[ox oxen], %w[party parties],
    %w[penny pennies], %w[person people], %w[potato potatoes],
    %w[prize prizes], %w[proof proofs], %w[quiz quizzes],
    %w[scarf scarves], %w[series series], %w[status statuses],
    %w[Swiss Swiss], %w[take-off take-offs], %w[thesis theses],
    %w[thief thieves], %w[tomato tomatoes], %w[tooth teeth],
    %w[video videos], %w[watch watches], %w[wife wives], %w[woman women],
    %w[camera cameras], %w[delta deltas], %w[mafia mafias], %w[zebra zebras],
    %w[datum data], %w[medium media], %w[bacterium bacteria],
    %w[spectrum spectra], %w[drum drums], %w[album albums],
    %w[price prices], %w[human humans], %w[German Germans],
    %w[blouse blouses], %w[virus viruses], %w[snowman snowmen],
    %w[policewoman policewomen], %w[talisman talismans],
    %w[dormouse dormice], %w[housewife housewives], %w[catfish catfish],
    %w[grandchild grandchildren], %w[chairperson chairpeople],
    %w[olive olives], %w[wolf wolves], %w[leaf leaves], %w[half-life half-lives]
  ]

  class_method :plural do

    test "plurals" do
      WORDS.each do |singular, plural|
        Inflect.plural(singular).assert == plural
      end
    end

    test "a word with another plural" do
      Inflect.plural("cactus").assert == "cactuses"
      Inflect.plural("axis").assert == "axes"
    end

    test "capitals are kept" do
      Inflect.plural("Goose").assert == "Geese"
      Inflect.plural("FOX").assert == "FOXES"
      Inflect.plural("Fireman").assert == "Firemen"
      Inflect.plural("City").assert == "Cities"
    end

    test "an empty string" do
      Inflect.plural("").assert == ""
    end

    test "the word is not changed, nor the answer shared" do
      word = "goose".freeze
      a = Inflect.plural(word)
      a << "!"
      Inflect.plural(word).assert == "geese"
    end

  end

  class_method :singular do

    test "singulars" do
      WORDS.each do |singular, plural|
        Inflect.singular(plural).assert == singular
      end
    end

    test "a plural with another singular" do
      Inflect.singular("cacti").assert == "cactus"
      Inflect.singular("indexes").assert == "index"
      Inflect.singular("indices").assert == "index"
    end

    test "capitals are kept" do
      Inflect.singular("Geese").assert == "Goose"
      Inflect.singular("FOXES").assert == "FOX"
    end

    test "an empty string" do
      Inflect.singular("").assert == ""
    end

  end

  class_method :word do

    test "adds an irregular word, which is an ending too" do
      Inflect.word 'facetus', 'faceti'
      Inflect.plural("facetus").assert == "faceti"
      Inflect.singular("faceti").assert == "facetus"
      Inflect.plural("big_facetus").assert == "big_faceti"
    end

    test "with one argument adds a word with no plural" do
      Inflect.word 'facetware'
      Inflect.plural("facetware").assert == "facetware"
      Inflect.singular("facetware").assert == "facetware"
    end

  end

  class_method :rule do

    test "the longest ending is the one used" do
      Inflect.plural("hoof").assert == "hoofs"
      Inflect.rule 'oof', 'ooves'
      Inflect.plural("hoof").assert == "hooves"
      Inflect.singular("hooves").assert == "hoof"
    end

  end

end

test_case String do

  method :plural do
    test do
      "boy".plural.assert == "boys"
      "tomato".plural.assert == "tomatoes"
    end
  end

  method :singular do
    test do
      "boys".singular.assert == "boy"
      "tomatoes".singular.assert == "tomato"
    end
  end

  method :pluralize do
    test do
      "goose".pluralize.assert == "geese"
    end
  end

  method :singularize do
    test do
      "geese".singularize.assert == "goose"
    end
  end

end
