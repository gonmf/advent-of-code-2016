# problem 1

input = File.read('16.input')

def expand_data(a)
  b = a
  b = b.reverse
  b = b.gsub('0', ' ').gsub('1', '0').gsub(' ', '1')
  "#{a}0#{b}"
end

def checksum(str)
  arr = str.chars
  len = arr.size

  while true
    i = 0
    r = len / 2

    while i < r
      if arr[i * 2] == arr[i * 2 + 1]
        arr[i] = '1'
      else
        arr[i] = '0'
      end

      i += 1
    end

    if (r % 2) == 0
      len = r
    else
      return arr.slice(0, r).join('')
    end
  end
end

disk_length = 272

data = input.strip
while data.size < disk_length
  data = expand_data(data)
end

capped = data.slice(0, disk_length)

puts checksum(capped)

# problem 2

disk_length = 35651584

data = input.strip
while data.size < disk_length
  data = expand_data(data)
end

capped = data.slice(0, disk_length)

puts checksum(capped)
