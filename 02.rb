require 'set'

# problem 1

input = File.read('02.input')

keypad = [
 ['1', '2', '3'],
 ['4', '5', '6'],
 ['7', '8', '9'],
]

def valid(pos, keypad)
  x, y = pos
  return false if x < 0 || y < 0

  !keypad.dig(y, x).nil?
end

pos = [1, 1]
code = ''

input.split("\n").each do |line|

  line.chars.each do |c|
    x, y = pos

    if c == 'U'
      new_pos = [x, y - 1]
      pos = new_pos if valid(new_pos, keypad)
    end
    if c == 'D'
      new_pos = [x, y + 1]
      pos = new_pos if valid(new_pos, keypad)
    end
    if c == 'L'
      new_pos = [x - 1, y]
      pos = new_pos if valid(new_pos, keypad)
    end
    if c == 'R'
      new_pos = [x + 1, y]
      pos = new_pos if valid(new_pos, keypad)
    end
  end

  x, y = pos
  code += keypad.dig(y, x)
end

puts code

# problem 2

keypad = [
  [nil, nil, '1', nil, nil],
  [nil, '2', '3', '4', nil],
  ['5', '6', '7', '8', '9'],
  [nil, 'A', 'B', 'C', nil],
  [nil, nil, 'D', nil, nil]
]

pos = [2, 2]
code = ''

input.split("\n").each do |line|

  line.chars.each do |c|
    x, y = pos

    if c == 'U'
      new_pos = [x, y - 1]
      pos = new_pos if valid(new_pos, keypad)
    end
    if c == 'D'
      new_pos = [x, y + 1]
      pos = new_pos if valid(new_pos, keypad)
    end
    if c == 'L'
      new_pos = [x - 1, y]
      pos = new_pos if valid(new_pos, keypad)
    end
    if c == 'R'
      new_pos = [x + 1, y]
      pos = new_pos if valid(new_pos, keypad)
    end
  end

  x, y = pos
  code += keypad.dig(y, x)
end

puts code
