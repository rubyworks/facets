require 'facets/functor'

module Enumerable

  # A higher-order form of #inject. The message sent to the result
  # combines the elements in turn, the first element being the start.
  #
  #   [1,2,3].accrue.+               #=> 6
  #   [[1,2],[2,3]].accrue.|         #=> [1,2,3]
  #
  # Arguments and a block go along with each call, which #inject with
  # a symbol can't do:
  #
  #   [{a: 1}, {a: 2}].accrue.merge { |_, x, y| x + y }  #=> {a: 3}
  #
  # An empty enumerable gives nil. The elements are combined with
  # whatever the message does, so a method that changes its receiver,
  # such as Array#concat, changes the first element.
  #
  # CREDIT: Thomas Sawyer
  #
  def accrue
    Functor.new do |op, *a, &b|
      inject do |c, e|
        c.public_send(op, e, *a, &b)
      end
    end
  end

end
