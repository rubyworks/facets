require 'facets/functor'

module Enumerable

  # A higher-order form of #select. The message sent to the result is
  # sent to each element, and those that answer true are kept.
  #
  #   ([1,2,3].where > 1)                   #=> [2,3]
  #   %w[apple kiwi plum].where.include?('p')  #=> ["apple", "plum"]
  #
  # A Functor answers == and != itself, so for equality use #eql?:
  #
  #   [1,2,3].where.eql?(2)                 #=> [2]
  #
  # Not loaded by `require 'facets'`, as `where` is a query method in
  # ActiveRecord and Sequel. Require it on its own.
  #
  # CREDIT: Thomas Sawyer
  #
  def where
    Functor.new do |op, *a, &b|
      select { |e| e.public_send(op, *a, &b) }
    end
  end

end
