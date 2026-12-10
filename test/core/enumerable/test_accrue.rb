covers 'facets/enumerable/accrue'

test_case Enumerable do

  method :accrue do

    test "operator" do
      ([1,2,3].accrue.+).assert == 6
      ([[1,2],[2,3]].accrue.|).assert == [1,2,3]
    end

    test "with a block" do
      r = [{a: 1}, {a: 2, b: 3}].accrue.merge { |_, x, y| x + y }
      r.assert == {a: 3, b: 3}
    end

    test "with arguments" do
      r = [2,3].accrue.pow(5)   # 2.pow(3, 5)
      r.assert == 3
    end

    test "empty" do
      ([].accrue.+).assert == nil
    end

    test "on a Hash" do
      r = {a: 1, b: 2}.accrue.+
      r.assert == [:a, 1, :b, 2]
    end

  end

end
