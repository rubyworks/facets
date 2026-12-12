covers 'facets/enumerable/having'

test_case Enumerable do

  method :having do

    test "attribute then operator" do
      (%w[a bb ccc].having.size > 1).assert == ['bb', 'ccc']
    end

    test "attribute then equality by eql?" do
      r = %w[a bb cc].having.size.eql?(2)
      r.assert == ['bb', 'cc']
    end

    test "arguments and blocks at both steps" do
      r = [[1,5],[2,1],[3,9]].having.fetch(1).between?(2, 9)
      r.assert == [[1,5],[3,9]]
      r = [[1,5],[2,1]].having.map { |x| x * 2 }.include?(10)
      r.assert == [[1,5]]
    end

  end

end
