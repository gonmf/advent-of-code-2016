require 'set'

# problems 1

input = File.read('08.input')

screen_width = 50
screen_height = 6

matrix = (0...screen_height).to_a.map { (0...screen_width).to_a.map { ' ' } }

input.split("\n").each do |line|
  tokens = line.split(' ')

  if tokens[0] == 'rect'
    w, h = tokens[1].split('x')
    w = w.to_i
    h = h.to_i

    (0...h).each do |y|
      (0...w).each do |x|
        matrix[y][x] = '#'
      end
    end
    next
  end

  if tokens[1] == 'column'
    _, column = tokens[2].split('=')
    x = column.to_i
    amount = tokens[4].to_i

    new_column_values = (0...screen_height).to_a.map { nil }

    (0...screen_height).each do |y|
      new_column_values[y] = matrix[(y - amount) % screen_height][x]
    end
    (0...screen_height).each do |y|
      matrix[y][x] = new_column_values[y]
    end
    next
  end

  if tokens[1] == 'row'
    _, row = tokens[2].split('=')
    y = row.to_i
    amount = tokens[4].to_i

    new_row_values = (0...screen_width).to_a.map { nil }

    (0...screen_width).each do |x|
      new_row_values[x] = matrix[y][(x - amount) % screen_width]
    end
    (0...screen_width).each do |x|
      matrix[y][x] = new_row_values[x]
    end
    next
  end
end

puts matrix.sum { |l| l.count { |v| v == '#' } }

# problem 2

def print(matrix)
  puts
  matrix.each do |row|
    puts row.join('')
  end
end

print(matrix)
