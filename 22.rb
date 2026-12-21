require 'set'

# problem 1

input = File.read('22.input')

nodes = []

input.split("\n").each.with_index do |line, idx|
  next if idx < 2

  parts = line.split(' ')

  coords = parts[0].split('dev/grid/node-x')[1].split('-y').map(&:to_i)

  nodes.push([coords, parts[1].split('T')[0].to_i, parts[2].split('T')[0].to_i])
end

viable = Set.new

nodes.each do |n1|
  nodes.each do |n2|
    next if n1 == n2

    if n1[2] > 0 && n2[1] >= n1[2] + n2[2]
      viable.add([n1[0], n2[0]].map { |p| p.join(',') }.sort.join('|'))
    end
  end
end

puts viable.count
