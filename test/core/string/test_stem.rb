covers 'facets/string/stem'

test_case String do

  method :stem do

    test "takes the endings off a word" do
      "running".stem.assert == "run"
      "connected".stem.assert == "connect"
      "caresses".stem.assert == "caress"
      "ponies".stem.assert == "poni"
    end

    test "related words come to the same stem" do
      %w[connect connected connecting connection connections].map(&:stem).uniq.assert == ["connect"]
    end

    # A sample of Martin Porter's own test vocabulary; the whole of it
    # (23,531 words) was checked when the method was added.
    test "Porter's vocabulary" do
      {
        "abandoned" => "abandon", "abilities" => "abil", "agreed" => "agre",
        "allowance" => "allow", "analogically" => "analog", "bountiful" => "bounti",
        "conditional" => "condit", "controlling" => "control", "digitizer" => "digit",
        "effective" => "effect", "electricity" => "electr", "feudalism" => "feudal",
        "formalize" => "formal", "generously" => "gener", "happy" => "happi",
        "hopefulness" => "hope", "hopping" => "hop", "meeting" => "meet",
        "motoring" => "motor", "operator" => "oper", "plastered" => "plaster",
        "probate" => "probat", "rate" => "rate", "rational" => "ration",
        "relational" => "relat", "replacement" => "replac", "roll" => "roll",
        "sensibility" => "sensibl", "sing" => "sing", "sky" => "sky",
        "triplicate" => "triplic", "troubled" => "troubl", "vietnamization" => "vietnam",
        "yearly" => "yearli"
      }.each do |word, stem|
        word.stem.assert == stem
      end
    end

    test "a short word is left alone" do
      "is".stem.assert == "is"
      "a".stem.assert == "a"
      "".stem.assert == ""
    end

    test "the word is stemmed in lower case" do
      "Running".stem.assert == "run"
    end

    test "the receiver is not changed" do
      s = "running".freeze
      s.stem
      s.assert == "running"
    end

  end

end
