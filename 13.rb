# problem 1

input = File.read('13.input')

def equation(x, y)
  x * x + 3 * x + 2 * x * y + y + y * y
end

def bits_in_number(val)
  val.to_s(2).chars.count { |c| c == '1' }
end

def is_wall(x, y, favorite_number, maze)
  maze[[x, y]] ||= begin
    val = equation(x, y)
    val += favorite_number
    bits = bits_in_number(val)
    (bits % 2) == 1
  end
end

def distance(a, b)
  x1, y1 = a
  x2, y2 = b

  (x1 - x2).abs + (y1 - y2).abs
end

maze = { [1, 1] => false }
visited = {}
goal = input.split("\n")[1].split(',').map(&:to_i)
favorite_number = input.split("\n")[0].to_i

to_visit = [[[1, 1], distance([1, 1], goal), 0]]
best_steps = (goal[0] + goal[1]) * 2

while to_visit.count > 0
  pos, dst, steps = to_visit.pop

  next if best_steps <= steps

  if dst == 0
    best_steps = steps
    next
  end

  visited_steps = visited[pos]
  next if !visited_steps.nil? && visited_steps <= steps
  visited[pos] = steps

  x, y = pos

  any_pushed = false

  [[-1, 0], [1, 0], [0, -1], [0, 1]].each do |diff|
    dx, dy = diff
    nx = x + dx
    ny = y + dy
    if nx >= 0 && ny >= 0 && !is_wall(nx, ny, favorite_number, maze)
      to_visit.push([[nx, ny], distance([nx, ny], goal), steps + 1])
      any_pushed = true
    end
  end

  if any_pushed
    to_visit = to_visit.sort_by { |v| -v[1] }
  end
end

puts best_steps

# problem 2

maze = { [1, 1] => false }
visited = {}

to_visit = [[[1, 1], 0]]

while to_visit.count > 0
  pos, steps = to_visit.pop

  next if 50 < steps

  visited_steps = visited[pos]
  next if !visited_steps.nil? && visited_steps <= steps
  visited[pos] = steps

  x, y = pos

  [[-1, 0], [1, 0], [0, -1], [0, 1]].each do |diff|
    dx, dy = diff
    nx = x + dx
    ny = y + dy
    if nx >= 0 && ny >= 0 && !is_wall(nx, ny, favorite_number, maze)
      to_visit.push([[nx, ny], steps + 1])
    end
  end
end

puts visited.count
