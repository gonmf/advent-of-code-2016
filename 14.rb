require 'digest'
require 'set'

# problem 1

input = File.read('14.input')

def has_three_in_a_row(str)
  (0...str.size).each do |i|
    if str[i] == str[i + 1] && str[i] == str[i + 2]
      return str[i]
    end
  end

  nil
end

def has_five_in_a_row(str, c)
  str.include?(c * 5)
end

def generate_hash(str)
  Digest::MD5.hexdigest(str)
end

salt = input.strip
idx = 0
keys_found = Set.new
to_find = []

while keys_found.count < 70
  hsh = generate_hash("#{salt}#{idx}")

  c = has_three_in_a_row(hsh)
  if !c.nil?
    to_find.push([c, idx + 1000])
  end

  to_find = to_find.select { |s| s[1] >= idx }

  to_find.each do |tf|
    c2, max_idx = tf
    next if c == c2 && max_idx == idx + 1000

    if has_five_in_a_row(hsh, c2)
      keys_found.add(max_idx - 1000)
    end
  end

  idx += 1
end

puts keys_found.to_a.sort[0...64].last

# problem 2

def generate_hash(str)
  (0...2017).each do
    str = Digest::MD5.hexdigest(str)
  end

  str
end

idx = 0
keys_found = Set.new
to_find = []

while keys_found.count < 70
  hsh = generate_hash("#{salt}#{idx}")

  c = has_three_in_a_row(hsh)
  if !c.nil?
    to_find.push([c, idx + 1000])
  end

  to_find = to_find.select { |s| s[1] >= idx }

  to_find.each do |tf|
    c2, max_idx = tf
    next if c == c2 && max_idx == idx + 1000

    if has_five_in_a_row(hsh, c2)
      keys_found.add(max_idx - 1000)
    end
  end

  idx += 1
end

puts keys_found.to_a.sort[0...64].last
