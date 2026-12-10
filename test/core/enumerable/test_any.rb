covers 'facets/enumerable/any'

test_case Enumerable do

  method :any do

    test "operator" do
      ([1,2,3].any > 2).assert == true
      ([1,2,3].any > 3).assert == false
    end

    test "method with arguments" do
      (%w[ab cd].any.start_with?('c')).assert == true
    end

    test "empty" do
      ([].any > 0).assert == false
    end

  end

end
