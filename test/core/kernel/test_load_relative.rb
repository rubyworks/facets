covers 'facets/kernel/load_relative'

test_case Kernel do

  method :load_relative do

    # An absolute path: lemon's test scope calls the method on the test's
    # behalf, so a relative one would be taken from lemon's own directory.
    setup do
      @file = File.expand_path('tmp/load_relative.rb')
      File.write(@file, "$facets_load_relative = :loaded\n")
      $facets_load_relative = nil
    end

    test "loads the file" do
      WarningRecorder.record { load_relative(@file) }
      $facets_load_relative.assert == :loaded
    end

    test "warns that it's deprecated, naming what to use instead" do
      warnings = WarningRecorder.record { load_relative(@file) }
      warnings.size.assert == 1
      warnings.first.assert =~ /File\.expand_path/
      warnings.first.assert =~ /require_relative/
    end

  end

end
