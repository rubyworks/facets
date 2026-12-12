# @deprecated It no longer does anything: monkey-patching require and load
#   globally was dangerous. To see which files have been loaded, look at
#   $LOADED_FEATURES. Scheduled for removal after 2027-09-30.
warn "facets/load_monitor is deprecated. It no longer does anything; to see which files " \
     "have been loaded, look at $LOADED_FEATURES. It will be removed after 2027-09-30.", uplevel: 1
