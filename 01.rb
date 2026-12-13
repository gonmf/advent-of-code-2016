require 'set'

# problem 1

input = File.read('01.input')

steps = input.strip.split(', ')

dir = [0, -1]
pos = [0, 0]

def rotate(turn, vector)
  x, y = vector

  if turn == 'R'
    [-y, x]
  else
    [y, -x]
  end
end

visited = Set.new
problem_2_solution = nil

steps.each do |step|
  turn, *walk = step.chars
  walk = walk.join.to_i

  dir = rotate(turn, dir)
  x, y = pos

  while walk > 0
    walk -= 1
    x += dir[0]
    y += dir[1]
    pos = [x, y]

    if problem_2_solution.nil? && visited.include?(pos)
      problem_2_solution = pos
    end
    visited.add(pos)
  end
end

puts pos[0].abs + pos[1].abs

# problem 2

puts problem_2_solution[0].abs + problem_2_solution[1].abs
