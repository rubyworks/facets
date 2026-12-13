module Enumerable

  # Similar to #group_by but returns an array of the groups.
  # Returned elements are sorted by block.
  #
  #    %w{this is a test}.organize_by {|x| x[0]}
  #    #=> [ ['a'], ['is'], ['this', 'test'] ]
  #
  # CREDIT: Erik Veenstra

  def organize_by(&b)
    group_by(&b).sort.transpose.pop || []   # group_by(&b).values ?
  end

  # @deprecated Use #organize_by instead, renamed to avoid confusion
  #   with #cluster. Scheduled for removal after 2027-09-30.
  def cluster_by(&b)
    warn "Enumerable#cluster_by is deprecated. Use Enumerable#organize_by instead. It will be removed after 2027-09-30.", uplevel: 1
    organize_by(&b)
  end

end

