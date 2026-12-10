require 'facets/functor'

module Enumerable

  # A higher-order form of #all?. The message sent to the result is
  # sent to each element, and the answer is whether every element
  # answered true.
  #
  #   [1,2,3].all > 0         #=> true
  #   [1,2,3].all > 1         #=> false
  #   %w[ab abc].all.start_with?('a')  #=> true
  #
  # Not loaded by `require 'facets'`, as `all` is a query method in
  # ActiveRecord and Sequel. Require it on its own.
  #
  # CREDIT: Thomas Sawyer
  #
  def all
    Functor.new do |op, *a, &b|
      all? { |e| e.public_send(op, *a, &b) }
    end
  end

end
