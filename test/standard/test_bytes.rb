covers 'facets/bytes'

test_case Numeric do

  method :bytes do

    test "a number of bytes is itself" do
      512.bytes.assert == 512
      1.byte.assert == 1
    end

  end

  method :kilobytes do

    test "is 1024 bytes" do
      1.kilobyte.assert == 1024
      2.kilobytes.assert == 2048
    end

    test "works for floats" do
      1.5.kilobytes.assert == 1536.0
    end

  end

  method :megabytes do

    test "is 1024 kilobytes" do
      1.megabyte.assert == 1024.kilobytes
      2.megabytes.assert == 2097152
    end

  end

  method :gigabytes do

    test "is 1024 megabytes" do
      1.gigabyte.assert == 1024.megabytes
      1.gigabyte.assert == 1073741824
      2.gigabytes.assert == 2 * 1.gigabyte
    end

  end

  method :terabytes do

    test "is 1024 gigabytes" do
      1.terabyte.assert == 1024.gigabytes
      1.terabytes.assert == 1024 ** 4
    end

  end

  method :petabytes do

    test "is 1024 terabytes" do
      1.petabyte.assert == 1024.terabytes
      1.petabytes.assert == 1024 ** 5
    end

  end

  method :exabytes do

    test "is 1024 petabytes" do
      1.exabyte.assert == 1024.petabytes
      1.exabytes.assert == 1024 ** 6
    end

  end

  method :zettabytes do

    test "is 1024 exabytes" do
      1.zettabyte.assert == 1024.exabytes
      1.zettabytes.assert == 1024 ** 7
    end

  end

  method :yottabytes do

    test "is 1024 zettabytes" do
      1.yottabyte.assert == 1024.zettabytes
      1.yottabytes.assert == 1024 ** 8
    end

  end

  method :strfbytes do

    test "is loaded along with them" do
      2.megabytes.strfbytes.assert == "2.00 MB"
      1.5.gigabytes.strfbytes.assert == "1.50 GB"
      1.yottabyte.strfbytes.assert == "1.00 YB"
    end

  end

end
