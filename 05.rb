require 'set'
require 'digest'

# problem 1 & 2

input = File.read('05.input')

door_id = input.strip

password1 = ''
password2 = [nil, nil, nil, nil, nil, nil, nil, nil]

found1 = 0
found2 = 0
i = 0
while found1 < 8 || found2 < 8
  hsh = Digest::MD5.hexdigest("#{door_id}#{i}")

  if hsh.slice(0, 5) == '00000'
    if found1 < 8
      password1 += hsh[5]
      found1 += 1
    end

    if found2 < 8
      pos = hsh[5]
      if pos >= '0' && pos <= '7'
        pos = pos.to_i
        if password2[pos].nil?
          password2[pos] = hsh[6]
          found2 += 1
        end
      end
    end
  end

  i += 1
end

puts password1
puts password2.join('')
