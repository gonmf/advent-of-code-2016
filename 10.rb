# problems 1 & 2

input = File.read('10.input')

bots = {}
outputs = {}

instructions = []

input.split("\n").each do |line|
  parts = line.split(' ')

  if parts[0] == 'value'
    # value 5 goes to bot 2
    value_nr = parts[1].to_i
    to_bot_nr = parts[5].to_i

    bots[to_bot_nr] ||= []
    bots[to_bot_nr].push(value_nr)
  else
    # bot 2 gives low to bot 1 and high to bot 0
    bot_nr = parts[1]
    to_low_type = parts[5]
    to_low_nr = parts[6]
    to_high_type = parts[10]
    to_high_nr = parts[11]

    instructions.push([bot_nr.to_i, to_low_type, to_low_nr.to_i, to_high_type, to_high_nr.to_i])
  end
end

repeat = true

while repeat
  repeat = false

  instructions.each do |i|
    bot_nr, to_low_type, to_low_nr, to_high_type, to_high_nr = i

    bot_circuits = bots[bot_nr] || []
    next if bot_circuits.count != 2

    repeat = true

    low, high = bot_circuits.sort
    puts bot_nr if low == 17 && high == 61
    bots[bot_nr] = []

    if to_low_type == 'output'
      outputs[to_low_nr] ||= []
      outputs[to_low_nr].push(low)
    else
      bots[to_low_nr] ||= []
      bots[to_low_nr].push(low)
    end

    if to_high_type == 'output'
      outputs[to_high_nr] ||= []
      outputs[to_high_nr].push(high)
    else
      bots[to_high_nr] ||= []
      bots[to_high_nr].push(high)
    end

    break
  end
end

puts outputs[0][0] * outputs[1][0] * outputs[2][0]
