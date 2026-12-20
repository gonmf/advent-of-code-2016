# problem 1

input = File.read('18.input')

def calc_next_tiles_traps(prev, safe_tiles)
  tiles = []

  (0...prev.count).each do |nr|
    left = nr > 0 ? prev[nr - 1] : '.'
    right = prev[nr + 1] || '.'

    if left != right
      tiles[nr] = '^'
    else
      tiles[nr] = '.'
      safe_tiles[0] += 1
    end
  end

  tiles
end

row = input.strip.chars

safe_tiles = [row.count { |c| c == '.' }]

(0...(40 - 1)).each do |v|
  row = calc_next_tiles_traps(row, safe_tiles)
end

puts safe_tiles

# problem 2

row = input.strip.chars

safe_tiles = [row.count { |c| c == '.' }]

(0...(400000 - 1)).each do |v|
  row = calc_next_tiles_traps(row, safe_tiles)
end

puts safe_tiles
