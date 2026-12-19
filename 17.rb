require 'digest'

# problems 1 & 2

input = File.read('17.input')

initial_passcode = input.strip

to_search = [[[0, 0], initial_passcode]]

shortest_path = nil
longest_path = nil

while to_search.count > 0
  pos, passcode = to_search.pop

  if pos == [3, 3]
    new_path = passcode.slice(initial_passcode.size, passcode.size)
    if shortest_path.nil? || shortest_path.size > new_path.size
      shortest_path = new_path
    end
    if longest_path.nil? || longest_path.size < new_path.size
      longest_path = new_path
    end
    next
  end

  hsh = Digest::MD5.hexdigest(passcode)

  up, down, left, right = hsh.chars

  up = ['b', 'c', 'd', 'e', 'f'].include?(up) ? 'open' : 'closed'
  down = ['b', 'c', 'd', 'e', 'f'].include?(down) ? 'open' : 'closed'
  left = ['b', 'c', 'd', 'e', 'f'].include?(left) ? 'open' : 'closed'
  right = ['b', 'c', 'd', 'e', 'f'].include?(right) ? 'open' : 'closed'
  doors = [up, down, left, right]

  x, y = pos

  [[-1, 0, 2, 'L'], [1, 0, 3, 'R'], [0, -1, 0, 'U'], [0, 1, 1, 'D']].each do |diff|
    dx, dy, door_i, chr = diff
    nx = x + dx
    ny = y + dy

    if nx >= 0 && ny >= 0 && nx < 4 && ny < 4 && doors[door_i] == 'open'
      to_search.push([[nx, ny], passcode + chr])
    end
  end
end

puts shortest_path

puts longest_path.size
