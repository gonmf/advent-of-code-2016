# problem 1

input = File.read('24.input')

map = {}
start = nil
goals = []

input.split("\n").each.with_index do |line, y|
  line.chars.each.with_index do |c, x|
    map[[x, y]] = c == '#' ? '#' : '.'
    if c != '#' && c != '.'
      if c == '0'
        start = [x, y]
      else
        goals.push([(c.to_i - 1 + 'A'.ord).chr, x, y])
      end
    end
  end
end

def fill_in_combs(arr, past, acc)
  if arr.count == 1
    acc.push(past + arr)
    return
  end

  arr.each do |v|
    other = arr.select { |c| c != v }

    fill_in_combs(other, past + [v], acc)
  end
end

combinations_of_goals = []
fill_in_combs(goals.map(&:first), [], combinations_of_goals)

def calc_distances_map(map, g1)
  to_search = [[g1[1], g1[2], 0]]
  visited = {}

  while to_search.count > 0
    x, y, steps = to_search.pop

    visit = visited[[x, y]]
    next if !visit.nil? && visit <= steps

    visited[[x, y]] = steps

    [[-1, 0], [1, 0], [0, -1], [0, 1]].each do |diff|
      dx, dy = diff

      nx = x + dx
      ny = y + dy
      m = map[[nx, ny]]
      next if m.nil? || m == '#'

      to_search.push([nx, ny, steps + 1])
    end
  end

  visited
end

distances = {}
goals.each do |g1|
  distances_map = calc_distances_map(map, g1)

  distances[['0', g1[0]]] = distances_map[start]
  distances[[g1[0], '0']] = distances_map[start]

  goals.each do |g2|
    next if g1[0] >= g2[0]

    distances[[g1[0], g2[0]]] = distances_map[[g2[1], g2[2]]]
    distances[[g2[0], g1[0]]] = distances_map[[g2[1], g2[2]]]
  end
end

best = nil

combinations_of_goals.each.with_index do |keys|
  dst = 0

  keys.each.with_index do |key, idx|
    if idx == 0
      dst += distances[['0', key]]
    else
      dst += distances[[keys[idx - 1], key]]
    end
  end

  best = best.nil? ? dst : [dst, best].min
end

puts best

# problem 2

best = nil

combinations_of_goals.each.with_index do |keys|
  dst = 0

  keys.each.with_index do |key, idx|
    if idx == 0
      dst += distances[['0', key]]
    else
      dst += distances[[keys[idx - 1], key]]
    end
  end

  dst += distances[['0', keys.last]]

  best = best.nil? ? dst : [dst, best].min
end

puts best
