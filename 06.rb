require 'set'

# problem 1

input = File.read('06.input')

lines = input.split("\n")

puts (0...(lines[0].size)).to_a.map { |i| lines.map { |l| l[i] }.group_by { |v| v }.map { |k, v| [k, v.count] }.sort_by { |v| -v[1] }[0] }.map { |v| v[0] }.join

# problem 2

puts (0...(lines[0].size)).to_a.map { |i| lines.map { |l| l[i] }.group_by { |v| v }.map { |k, v| [k, v.count] }.sort_by { |v| v[1] }[0] }.map { |v| v[0] }.join
