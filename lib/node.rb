# frozen_string_lateral: true

class Node
  attr_accessor :key, :value  
  def initialize(key, value, next_node = nil)
    @key = key
    @value = value
    next_node = nil
  end
end