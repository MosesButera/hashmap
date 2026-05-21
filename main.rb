# frozen_string_lateral: true

require_relative "lib/hashmap"
require_relative "lib/node"

test = HashMap.new

test.set('apple', 'red')
test.set('banana', 'yellow')
test.set('carrot', 'orange')
test.set('dog', 'brown')
test.set('elephant', 'gray')
test.set('frog', 'green')
test.set('grape', 'purple')
test.set('hat', 'black')
test.set('ice cream', 'white')
test.set('jacket', 'blue')
test.set('kite', 'pink')
test.set('lion', 'golden')
puts "Size: #{test.size}"
puts "Capacity: #{test.capacity}"

# Overwrite test
test.set('lion', 'golden')
puts " Size: #{test.size}"
puts "Capacity: #{test.capacity}"

# Test resizing and rehashing
test.set('moon', 'silver')
puts " Size: #{test.size}"
puts "Capacity: #{test.capacity}"

puts "has key: moon?: #{test.has?('moon')}"
p test.keys
p test.values
p test.entries

# Test remove
test.remove('moon')
puts "has key: moon?: #{test.has?('moon')}"
p test.keys

# Test clear
test.clear
puts " Size: #{test.size}"
puts "Capacity: #{test.capacity}"
p test.keys
p test.values
p test.entries