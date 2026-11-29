module Kernel

  ARCH_SIZE = (['a'].pack('P').length > 4 ? 64 : 32)

  if ARCH_SIZE == 64
    HEXID_TEMPLATE = "0x%014x"
  else
    HEXID_TEMPLATE = "0x%x"
  end

  # Returns the object id as a string in hexideciaml,
  # which is how Ruby reports them with inspect:
  #
  #   "ABC".object_hexid  #=> "0x000000000006b0"
  #
  def object_hexid
    HEXID_TEMPLATE % (__id__ << 1)
  end

end
