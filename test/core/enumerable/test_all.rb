covers 'facets/enumerable/all'

test_case Enumerable do

  method :all do

    test "operator" do
      ([1,2,3].all > 0).assert == true
      ([1,2,3].all > 1).assert == false
    end

    test "method with arguments" do
      (%w[ab abc].all.start_with?('a')).assert == true
    end

    test "empty" do
      ([].all > 0).assert == true
    end

  end

end
