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

  def hash(key)
    return puts "Enter valid key" unless key.is_a?(String) 

    hash_code = 0
    prime_number = 31

    key.each_char do |char|
      hash_code = prime_number * hash_code + char.ord
    end

    hash_code
  end

end

