require 'facets/functor'

module Kernel

  # Same as using NOT operator '!'.
  #
  #  true.nil?.not? == !true.nil?
  #
  def not?
    !self
  end

  # Inversion functor.
  #
  #   true.not.nil?                    #=> true
  #   [1,2].not.any? { |x| x > 5 }     #=> true
  #
  def not
    Functor.new do |op, *a, &b|
      !__send__(op, *a, &b)
    end
  end

end

