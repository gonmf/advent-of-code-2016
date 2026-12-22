# problem 1

input = File.read('19.input')

nr_elves = input.strip.to_i

elves = (0...nr_elves).to_a.map { 1 }

def find_next_elve(elves, nr)
  ((nr + 1)...elves.size).each do |on|
    if elves[on] == 1
      return on
    end
  end

  (0...(nr)).each do |on|
    if elves[on] == 1
      return on
    end
  end

  nil
end

elve_found = nil

while elve_found.nil?
  (0...nr_elves).each do |nr|
    if elves[nr] == 0
      next
    end

    next_elve = find_next_elve(elves, nr)

    if next_elve.nil?
      elve_found = nr + 1
      break
    end

    elves[next_elve] = 0
  end
end

puts elve_found

# problem 2

s = 0
(10..nr_elves).each do |v|
  if s + 2 == v
    s = v
  elsif s + 2 > v
    s = 1
  elsif s >= v / 2
    s += 2
  else
    s += 1
  end
end

puts s
