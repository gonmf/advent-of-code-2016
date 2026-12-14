require 'set'

# problems 1

input = File.read('09.input')

input.split("\n").each do |line|
  uncompressed = ''

  i = 0
  while i < line.size
    c = line[i]
    if c == '('
      j = i

      while j < line.size && line[j] != ')'
        j += 1
      end

      if line[j] == ')'
        s = line.slice(i + 1, j - i - 1)

        chars, nr = s.split('x')
        chars_str_len = chars.size
        chars = chars.to_i
        nr = nr.to_i
        uncompressed += line.slice(j + 1, chars) * nr
        i = j + chars
      end
    else
      uncompressed += c
    end

    i += 1
  end

  puts uncompressed.size
end

# problem 2

def decompressed_size(line)
  size = 0

  i = 0

  while i < line.size && line[i] != '('
    i += 1
    size += 1
  end

  return size if i == line.size

  j = i
  while j < line.size && line[j] != ')'
    j += 1
  end

  s = line.slice(i + 1, j - i - 1)
  chars, nr = s.split('x')
  chars_str_len = chars.size
  chars = chars.to_i
  nr = nr.to_i

  size += nr * decompressed_size(line.slice(j + 1, chars))

  size + decompressed_size(line.slice(j + chars + 1, line.size))
end

input.split("\n").each do |line|
  puts decompressed_size(line)
end
