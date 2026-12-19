# problem 1

input = File.read('15.input')

discs = []

input.split("\n").each do |line|
  parts = line.gsub('.', '').gsub('#', '').gsub('=', ' ').gsub(',', '').split(' ')

  disc_nr, nr_of_positions, position_at_zero = [parts[1].to_i, parts[3].to_i, parts[12].to_i]

  discs.push([nr_of_positions, position_at_zero])
end

extra_wait_time = 0

while true
  passes_through = discs.map.with_index { |disc, idx| ((disc[1] + idx + 1 + extra_wait_time) % disc[0]) == 0 }.all? { |v| v }

  if passes_through
    puts extra_wait_time
    break
  end

  extra_wait_time += 1
end

# problem 2

discs.push([11, 0])

extra_wait_time = 0

while true
  passes_through = discs.map.with_index { |disc, idx| ((disc[1] + idx + 1 + extra_wait_time) % disc[0]) == 0 }.all? { |v| v }

  if passes_through
    puts extra_wait_time
    break
  end

  extra_wait_time += 1
end
