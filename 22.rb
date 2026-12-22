require 'digest'
require 'set'

# problem 1

input = File.read('22.input')

nodes = []

input.split("\n").each.with_index do |line, idx|
  next if idx < 2

  parts = line.split(' ')

  coords = parts[0].split('dev/grid/node-x')[1].split('-y').map(&:to_i)

  nodes.push([coords[0], coords[1], parts[1].split('T')[0].to_i, parts[2].split('T')[0].to_i])
end

viable = Set.new

nodes.each do |n1|
  nodes.each do |n2|
    next if n1 == n2

    if n1[3] > 0 && n2[2] >= n1[3] + n2[3]
      viable.add([[n1[0], n1[1]], [n2[0], n2[1]]].map { |p| p.join(',') }.sort.join('|'))
    end
  end
end

puts viable.count

# problem 2

grids = []

zero_location = nil

nodes.each do |node|
  x, y, size, used = node
  grids[y] ||= []
  grids[y][x] = [size, used]

  if used == 0
    zero_location = [x, y]
  end
end

def calc_distances(grids, from)
  distances = {}

  to_search = [[from, 0]]

  while to_search.count > 0
    pos, dst = to_search.pop

    if distances[pos].nil? || distances[pos] > dst
      distances[pos] = dst
    else
      next
    end

    x, y = pos

    [[-1, 0], [1, 0], [0, -1], [0, 1]].each do |diff|
      dx, dy = diff

      nx = x + dx
      ny = y + dy
      next if nx < 0 || ny < 0

      folder = grids.dig(ny, nx)
      next if folder.nil?

      size, used = folder
      next if size >= 100

      to_search.push([[nx, ny], dst + 1])
    end
  end

  distances
end

distances = calc_distances(grids, zero_location)

puts distances[[grids[0].size - 2, 0]] + (grids[0].size - 2) * 5 + 1
