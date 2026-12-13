require 'set'

# problem 1

input = File.read('03.input')
possible = 0

input.split("\n").each do |line|
  triangle = line.strip.split(' ').select { |s| s.size > 0 }.map { |s| s.to_i }.sort

  if triangle[0] + triangle[1] > triangle[2]
    possible += 1
  end
end

puts possible

# problem 2

input = File.read('03.input')
possible = 0

input.split("\n").each_slice(3) do |lines|
  line0 = lines[0].strip.split(' ').select { |s| s.size > 0 }.map { |s| s.rjust(3, '0') }.map(&:to_i)
  line1 = lines[1].strip.split(' ').select { |s| s.size > 0 }.map { |s| s.rjust(3, '0') }.map(&:to_i)
  line2 = lines[2].strip.split(' ').select { |s| s.size > 0 }.map { |s| s.rjust(3, '0') }.map(&:to_i)

  matrix = [line0, line1, line2]

  matrix2 = [
    [line0[0], line1[0], line2[0]],
    [line0[1], line1[1], line2[1]],
    [line0[2], line1[2], line2[2]],
  ]

  matrix2.each do |triangle|
    a, b, c = triangle.sort

    if a + b > c
      possible += 1
    end
  end
end

puts possible
