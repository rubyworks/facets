require 'facets/functor'

module Enumerable

  # A higher-order form of #any?. The message sent to the result is
  # sent to each element, and the answer is whether any element
  # answered true.
  #
  #   ([1,2,3].any > 2)       #=> true
  #   ([1,2,3].any > 3)       #=> false
  #   %w[ab cd].any.start_with?('c')  #=> true
  #
  # Not loaded by `require 'facets'`, so as to keep company with #all.
  # Require it on its own.
  #
  # CREDIT: Thomas Sawyer
  #
  def any
    Functor.new do |op, *a, &b|
      any? { |e| e.public_send(op, *a, &b) }
    end
  end

end
