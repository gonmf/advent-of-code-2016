require 'set'

# problem 1

input = File.read('11.input')

initial_floors = []

input.split("\n").each.with_index do |line, floor|
  if line.include?('nothing relevant')
    initial_floors[floor] = []
    next
  end

  line = line.gsub('and a', ' a ').gsub(',', '').gsub('promethium', 'hromethium').gsub('cobalt', 'bobalt')
  parts = line.split(' contains a ')[1].split(' a ')

  initial_floors[floor] = parts.map { |p| p.split(' ').map { |s| s[0] }.join('').upcase }
end

def join(a, b)
  [*a, *b].sort
end

def exclude(arr, to_exclude)
  arr.filter { |s| !to_exclude.include?(s) }
end

def calc_all_combos(elements)
  ret = []

  elements.each do |e|
    ret.push([e])
  end

  elements.each.with_index do |e1, i1|
    elements.each.with_index do |e2, i2|
      next if i1 >= i2
      ret.push([e1, e2])
    end
  end

  ret
end

def is_valid_floor(floor)
  unshielded_microship = floor.any? { |s| s[1] == 'M' && !floor.any? { |r| r[0] == s[0] && s != r } }
  any_generator_present = floor.any? { |s| s[1] == 'G' }

  !unshielded_microship || !any_generator_present
end

def generate_key(floors, elevator)
  microchip_replacements = {}
  generator_replacements = {}

  floors.each do |floor|
    floor.each do |s|
      if s[1] == 'M'
        if microchip_replacements[s[0]].nil?
          microchip_replacements[s[0]] = microchip_replacements.count.to_s
        end
      else
        if generator_replacements[s[0]].nil?
          generator_replacements[s[0]] = generator_replacements.count.to_s
        end
      end
    end
  end

  new_floors = floors.map do |floor|
    floor.map do |s|
      if s[1] == 'M'
        microchip_replacements[s[0]] + 'M'
      else
        generator_replacements[s[0]] + 'G'
      end
    end
  end

  new_floors.map { |floor| floor.join('') }.join('|') + (elevator + 'A'.ord).chr
end

# problem 1

def solve(floors)
  visited = Set.new
  floors = floors.map { |floor| floor.dup.sort }
  next_to_try = [[floors, 0]]
  nr_objects = floors.sum { |floor| floor.count }

  steps = -1
  while true
    steps += 1
    to_try = next_to_try
    next_to_try = []

    while to_try.count > 0
      floors, elevator = to_try.pop

      if floors[3].count == nr_objects
        return steps
      end

      key = generate_key(floors, elevator)
      next if visited.include?(key)
      visited.add(key)

      [elevator - 1, elevator + 1].each do |new_elevator|
        next if new_elevator < 0 || new_elevator > 3

        all_combos = calc_all_combos(floors[elevator])

        all_combos.each do |combo|
          new_floor_contents = join(floors[new_elevator], combo)
          old_floor_contents = exclude(floors[elevator], combo)

          if is_valid_floor(new_floor_contents) && is_valid_floor(old_floor_contents)
            new_floors = floors.map { |f| f.dup }
            new_floors[elevator] = old_floor_contents
            new_floors[new_elevator] = new_floor_contents

            next_to_try.push([new_floors, new_elevator])
          end
        end
      end
    end
  end
end

puts solve(initial_floors)

# problem 2

initial_floors[0].push('EM')
initial_floors[0].push('EG')
initial_floors[0].push('DM')
initial_floors[0].push('DG')

puts solve(initial_floors)
