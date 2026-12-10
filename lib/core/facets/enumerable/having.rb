require 'facets/functor'

module Enumerable

  # A doubly higher-order form of #select. The first message picks an
  # attribute of each element, the second tests it, and the elements
  # whose attribute passes are kept.
  #
  #   (%w[a bb ccc].having.size > 1)        #=> ["bb", "ccc"]
  #
  #   person = Struct.new(:name, :age)
  #   people = [person.new('Ann', 30), person.new('Bo', 12)]
  #   (people.having.age >= 18).map(&:name)  #=> ["Ann"]
  #
  # A Functor answers == and != itself, so for equality use #eql?:
  #
  #   people.having.name.eql?('Bo').size    #=> 1
  #
  # Not loaded by `require 'facets'`, as `having` is a query method in
  # ActiveRecord and Sequel. Require it on its own.
  #
  # CREDIT: Thomas Sawyer
  #
  def having
    Functor.new do |op1, *a1, &b1|
      Functor.new do |op2, *a2, &b2|
        select { |e| e.public_send(op1, *a1, &b1).public_send(op2, *a2, &b2) }
      end
    end
  end

end
