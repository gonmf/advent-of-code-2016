require 'digest'
require 'set'

# problem 1

input = File.read('20.input')

ranges = input.split("\n").map { |s| s.split('-').map(&:to_i) }

modified = true
while modified
  modified = false

  ranges.each do |range|
    a, b = range
    enclosed_range_i = ranges.find_index { |r| r != range && r[0] >= a && r[1] <= b }
    if !enclosed_range_i.nil?
      enclosed_range = ranges[enclosed_range_i]
      ranges.delete_at(enclosed_range_i)
      modified = true
      next
    end

    touching_range_i = ranges.find_index { |r| r[1] == a - 1 || r[0] == b + 1 }
    if !touching_range_i.nil?
      touching_range = ranges[touching_range_i]
      range[0] = [range[0], touching_range[0]].min
      range[1] = [range[1], touching_range[1]].max
      ranges.delete_at(touching_range_i)
      modified = true
      next
    end

    overlapping_range_i = ranges.find_index { |r| (r[0] < a && r[1] < b && r[1] >= a) || (a < r[0] && b < r[1] && b >= r[0]) }
    if !overlapping_range_i.nil?
      overlapping_range = ranges[overlapping_range_i]
      range[0] = [range[0], overlapping_range[0]].min
      range[1] = [range[1], overlapping_range[1]].max
      ranges.delete_at(overlapping_range_i)
      modified = true
      next
    end
  end
end

sorted = ranges.sort_by { |r| r[0] }
puts sorted[0][1] + 1

# problem 2

total = 0

sorted.each.with_index do |range, idx|
  next_range = sorted[idx + 1]
  next if next_range.nil?

  total += next_range[0] - range[1] - 1
end

puts total
