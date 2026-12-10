covers 'facets/enumerable/where'

test_case Enumerable do

  method :where do

    test "operator" do
      ([1,2,3].where > 1).assert == [2,3]
    end

    test "method with arguments" do
      r = %w[apple kiwi plum].where.include?('p')
      r.assert == ['apple', 'plum']
    end

    test "equality by eql?" do
      ([1,2,3].where.eql?(2)).assert == [2]
    end

    test "with a block" do
      r = [[1,2],[3]].where.any? { |x| x > 2 }
      r.assert == [[3]]
    end

    test "on a Range" do
      ((1..5).where.even?).assert == [2,4]
    end

  end

end
