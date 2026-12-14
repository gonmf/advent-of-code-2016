require 'set'

# problems 1 & 2

input = File.read('07.input')

suppor_tls = 0
supports_ssl = 0

input.split("\n").each do |line|
  in_hypernet = false

  maybe_valid = false
  invalid = false
  abas = []
  abas = []
  babs = []

  line.chars.each.with_index do |c, i|
    if c == '['
      in_hypernet = true
      next
    end
    if c == ']'
      in_hypernet = false
      next
    end

    if c == line[i + 3] && c != line[i + 1] && line[i + 1] == line[i + 2]
      if in_hypernet
        invalid = true
      else
        maybe_valid = true
      end
    end

    if c == line[i + 2] && c != line[i + 1]
      if in_hypernet
        babs.push([line[i + 1], c, line[i + 1]].join(''))
      else
        abas.push([c, line[i + 1], c].join(''))
      end
    end
  end

  if maybe_valid && !invalid
    suppor_tls += 1
  end

  abas = abas.uniq
  babs = babs.uniq
  if abas.any? { |s| babs.include?(s) }
    supports_ssl += 1
  end
end

puts suppor_tls
puts supports_ssl
