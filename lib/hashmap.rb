# frozen_string_lateral: true

require_relative "node"

class HashMap
  attr_accessor :size, :capacity
  
  def initialize
    @capacity = 16
    @load_factor = 0.75 
    @buckets = Array.new(@capacity)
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

  def set(key, value)

    if needs_resize?
      resize!
    end

    hash_code = hash(key)
    bucket_index = hash_code % @capacity
    bucket = @buckets[bucket_index]
    node = Node.new(key, value)

    # Store if bucket/index location is empty
    if bucket.nil?
      @buckets[bucket_index] = node
      # increase count for every key added to a bucket/index
      @size += 1
    end

    current = bucket
    
    while current
      # if key is matched override the value
      if current.key == key
        current.value = value
        return
      end

      if current.next_node == nil
        # if no key is found, add reference to the new node to the 
        # last node in the bucket
        current.next_node = node
        # increase count for every key added to a bucket/index
        @size += 1
        return
      end

      current = current.next_node
    end
  end

  def get(key)
    hash_code = hash(key)
    bucket_index = hash_code % @capacity
    bucket = @buckets[bucket_index]

    current = bucket

    while current
      if current.key == key
        return current.value
      end

      current = current.next_node
    end

    nil
  end

  def needs_resize?
    @size >= @capacity * @load_factor
  end

  def resize!
    # create a copy for buckets array before erasing and creating new array
    old_buckets = @buckets
    @capacity *= 2
    @buckets = Array.new(@capacity)
    @size = 0

    # iterate through all the nodes in the bucket array and rehash
    old_buckets.each do |bucket|
      current = bucket
      
      # traverse single bucket node and store in a newly created bucket
      while current
        set(current.key, current.value)

        current = current.next_node
      end
    end
  end

  def has?(key)
    hash_code = hash(key)
    bucket_index = hash_code % @capacity
    bucket = @buckets[bucket_index]

    current = bucket

    while current
      if current.key == key
        return true
      end

      current = current.next_node
    end
    false
  end

  def remove(key)
    hash_code = hash(key)
    bucket_index = hash_code % @capacity
    bucket = @buckets[bucket_index]

    current = bucket

    while current
      if current.key == key
        removed_value = current.value
        next_node = current.next_node
        @buckets[bucket_index] = next_node
        return removed_value
      end

      if current.next_node == nil
        return nil
      end

      if current.next_node.key == key
        removed_value = current.next_node.value
        current.next_node = current.next_node.next_node
        return removed_value
      end

      current = current.next_node
    end
    nil
  end

  def clear
    @buckets = Array.new(@capacity)
    @size = 0
  end

  def keys
    keys = []

    @buckets.each do |bucket|
      current = bucket

      while current
        keys << current.key

        current = current.next_node
      end
    end

    keys
  end

  def values
    values = []
    
    @buckets.each do |bucket|
      current = bucket

      while current
        values << current.value

        current = current.next_node
      end
    end

    values
  end

  def entries
    all_entries = []
    single_entry = []

    @buckets.each do |bucket|
      current = bucket

      while current
        single_entry << current.key << current.value
        all_entries << single_entry
        # reset sing_entry 
        single_entry = []
        current = current.next_node
      end
    end

    all_entries
  end
end

