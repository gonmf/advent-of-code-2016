# problem 1

input = File.read('21.input')

operations = input.split("\n").map do |line|
  parts = line.split(' ')

  if parts[0] == 'swap'
    if parts[1] == 'position'
      ['swp', parts[2].to_i, parts[5].to_i]
    else
      ['swl', parts[2], parts[5]]
    end
  elsif parts[0] == 'rotate'
    if parts[1] == 'based'
      ['rbo', parts[6]]
    else
      val = parts[2].to_i
      if parts[1] == 'right'
        ['rot', val]
      else
        ['rot', -val]
      end
    end
  elsif parts[0] == 'reverse'
    ['rev', parts[2].to_i, parts[4].to_i]
  elsif parts[0] == 'move'
    ['mov', parts[2].to_i, parts[5].to_i]
  end
end

def swap_positions(value, x, y)
  c = value[x]
  value[x] = value[y]
  value[y] = c
  value
end

def swap_letters(value, x, y)
  x_i = value.chars.find_index { |c| c == x }
  y_i = value.chars.find_index { |c| c == y }
  c = value[x_i]
  value[x_i] = value[y_i]
  value[y_i] = c
  value
end

def rotate_right(value, x)
  while x > 0
    value = value[value.size - 1] + value.slice(0, value.size - 1)
    x -= 1
  end

  while x < 0
    value = value.slice(1, value.size) + value[0]
    x += 1
  end

  value
end

def rotate_based_on_position(value, x)
  i = value.chars.find_index { |c| c == x }

  i = i + 1 + (i >= 4 ? 1 : 0)

  rotate_right(value, i)
end

def reverse(value, x, y)
  y += 1
  value.slice(0, x) + value.slice(x, y - x).reverse + value.slice(y, value.size)
end

def move(value, x, y)
  c = value[x]
  value = value.slice(0, x) + value.slice(x + 1, value.size)
  value = value.slice(0, y) + c + value.slice(y, value.size)
  value
end

value = 'abcdefgh'

operations.each do |operation|
  case operation[0]
  when 'swp'
    value = swap_positions(value, operation[1], operation[2])
  when 'swl'
    value = swap_letters(value, operation[1], operation[2])
  when 'rbo'
    value = rotate_based_on_position(value, operation[1])
  when 'rot'
    value = rotate_right(value, operation[1])
  when 'rev'
    value = reverse(value, operation[1], operation[2])
  when 'mov'
    value = move(value, operation[1], operation[2])
  end
end

puts value

# problem 2

def revert_rotate_based_on_position(value, x)
  i = value.chars.find_index { |c| c == x }

  candidates = []
  (0..value.size).each do |j|
    if ((j + j + 1 + (j >= 4 ? 1 : 0)) % value.size) == i
      candidates.push(j)
    end
  end

  i = candidates[0]
  i = i + 1 + (i >= 4 ? 1 : 0)

  rotate_right(value, -i)
end

value = 'fbgdceah'

operations.reverse.each do |operation|
  case operation[0]
  when 'swp'
    value = swap_positions(value, operation[1], operation[2])
  when 'swl'
    value = swap_letters(value, operation[1], operation[2])
  when 'rbo'
    value = revert_rotate_based_on_position(value, operation[1])
  when 'rot'
    value = rotate_right(value, -operation[1])
  when 'rev'
    value = reverse(value, operation[1], operation[2])
  when 'mov'
    value = move(value, operation[2], operation[1])
  end
end

puts value
