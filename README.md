# HashMap

## Description

Custom Ruby implementation of a hash map using:

- arrays for buckets
- linked lists for collisions
- hashing for fast lookup

Goal:

- understand how hash maps work internally
- practice data structures + algorithms
- reinforce OOP and time complexity concepts

---

# Core Flow

```text id="qk2a6n"
key
  ↓
hash function
  ↓
hash code
  ↓
modulo (%)
  ↓
bucket index
  ↓
store node
```

---

# Collision Handling

```text id="m7v5pa"
bucket[3]

("apple", "red")
      ↓
("grape", "purple")
      ↓
("frog", "green")
      ↓
     nil
```

Uses:

- Separate Chaining
- Linked Lists

---

# Time Complexity

| Operation | Average Case | Worst Case |
| :-------- | :----------: | :--------: |
| Insert    | O(1)         | O(n)       |
| Retrieve  | O(1)         | O(n)       |
| Delete    | O(1)         | O(n)       |
| Resize    | O(n)         | O(n)       |

---

# Classes

## HashMap

Responsible for:

- hashing
- storage
- retrieval
- deletion
- resizing

### Data

```ruby id="v6v0g9"
@buckets
@capacity
@load_factor
@size
```

---

## Node

Stores:

```ruby id="egj7q1"
@key
@value
@next_node
```

---

# Pseudocode

## Node

```text id="r3j9lx"
CLASS Node

  initialize(key, value)
    @key = key
    @value = value
    @next_node = nil

END
```

---

## HashMap

### initialize

```text id="uwk3pf"
initialize

  @capacity = 16
  @load_factor = 0.75
  @size = 0
  @buckets = Array.new(@capacity)
```

---

### hash(key)

```text id="m9w8de"
hash(key)

  hash_code = 0
  prime_number = 31

  for each character
    hash_code = prime_number * hash_code + character.ord

  return hash_code
```

---

### set(key, value)

```text id="x8v1te"
set(key, value)

  resize if needed

  hash key
  calculate bucket index

  if bucket empty
    store node
    increase size
    return

  traverse linked list

  if key exists
    overwrite value
    return

  append node
  increase size
```

---

### get(key)

```text id="a2t7cs"
get(key)

  hash key
  calculate bucket index

  traverse linked list

  if key matches
    return value

  return nil
```

---

### has?(key)

```text id="g7l2rn"
has?(key)

  hash key
  calculate bucket index

  traverse linked list

  return true if found

  return false
```

---

### remove(key)

```text id="b4f9yu"
remove(key)

  hash key
  calculate bucket index

  handle removing head node

  traverse linked list

  if next node matches
    skip node
    return removed value

  return nil
```

---

### resize!

```text id="h5k1za"
resize!

  save old buckets

  double capacity

  create new buckets

  reset size

  reinsert all nodes
```

---

### needs_resize?

```text id="d1x8oq"
needs_resize?

  return true if:
    size >= capacity * load_factor
```

---

### clear

```text id="u9c3we"
clear

  @buckets = Array.new(@capacity)

  @size = 0
```

---

### keys

```text id="z6m0qp"
keys

  traverse all buckets

  collect all keys
```

---

### values

```text id="s4a7lt"
values

  traverse all buckets

  collect all values
```

---

### entries

```text id="f8e2nj"
entries

  traverse all buckets

  collect:
    [key, value]
```

---

# Example

```ruby id="y2n4vk"
map = HashMap.new

map.set("apple", "red")
map.set("banana", "yellow")

map.get("apple")
# => "red"

map.remove("banana")
```

---

# Key Takeaways

- Hash maps convert searching into array indexing
- Good hashing reduces collisions
- Linked lists handle collisions safely
- Resizing preserves fast performance
- Hash maps optimize lookup speed over ordering