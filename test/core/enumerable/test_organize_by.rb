covers 'facets/enumerable/organize_by'

test_case Enumerable do

  method :organize_by do

    test "returns the groups, sorted by the block's value" do
      r = %w{this is a test}.organize_by { |x| x[0] }
      r.assert == [['a'], ['is'], ['this', 'test']]
    end

    test "on an empty array" do
      r = [].organize_by { |x| x }
      r.assert == []
    end

  end

  method :cluster_by do

    test "old name for #organize_by" do
      r = %w{this is a test}.cluster_by { |x| x[0] }
      r.assert == [['a'], ['is'], ['this', 'test']]
    end

    test "warns that it's deprecated, naming what to use instead" do
      warnings = WarningRecorder.record { %w{a b}.cluster_by { |x| x } }
      warnings.size.assert == 1
      warnings.first.assert =~ /organize_by/
    end

  end

end
