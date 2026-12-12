covers 'facets/array/commonality'

test_case Array do

  method :commonality do

    test do
      a = [1,2,2,3,3,3]
      e = { 2 => [2,2], 3 => [3,3,3] }
      r = a.commonality
      r.assert == e
    end

    test "with block" do
      a = [1,2,2,3,3,3]
      e = {false=>[1, 2, 2], true=>[3, 3, 3]}
      r = a.commonality{ |x| x > 2 }
      r.assert == e
    end

  end

  method :collisions do

    test "old name for commonality" do
      a = [1,2,2,3,3,3]
      e = { 2 => [2,2], 3 => [3,3,3] }
      r = a.collisions
      r.assert == e
    end

    test "passes the block on" do
      r = [1,2,2,3,3,3].collisions{ |x| x > 2 }
      r.assert == {false=>[1, 2, 2], true=>[3, 3, 3]}
    end

    test "warns that it's deprecated, naming what to use instead" do
      warnings = WarningRecorder.record { [1,1].collisions }
      warnings.size.assert == 1
      warnings.first.assert =~ /commonality/
    end

  end

end

