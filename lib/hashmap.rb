# frozen_string_lateral: true

require_relative "node"

class HashMap
  attr_accessor :size
  
  def initialize
    @capacity = 16
    @load_factor = 0.75 
    @bucket = Array.new(@capacity)
    @size = 0
  end



end

