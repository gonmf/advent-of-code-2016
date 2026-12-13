require 'set'

# problem 1

input = File.read('04.input')

total = 0

valid = []

input.split("\n").each do |line|
  *enc_name, sector_id = line.split('-')
  enc_name = enc_name.join('-')
  sector_id, checksum = sector_id.split('[')
  sector_id = sector_id.to_i
  checksum = checksum.split(']')[0]

  groups = enc_name.gsub('-', '').chars.group_by { |c| c }

  grouped = groups.map { |k, v| [k, v.count] }.sort_by { |v| v[1] * 1000 - v[0].ord }.reverse
  check = grouped.map(&:first).slice(0, 5).join

  if checksum == check
    total += sector_id
    valid.push([enc_name, sector_id])
  end
end

puts total

# problem 2

valid.each do |data|
  enc_name, sector_id = data
  decoded = enc_name.chars.map { |c| c == '-' ? ' ' : ((((c.ord - 'a'.ord) + sector_id) % 26) + 'a'.ord).chr }.join('')

  if decoded == 'northpole object storage'
    puts sector_id
    break
  end
end
