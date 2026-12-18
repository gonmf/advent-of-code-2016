require 'set'

# problem 1

input = File.read('12.input')

instructions = input.split("\n")

def value_of(registers, register_or_value)
  if register_or_value == 'a' || register_or_value == 'b' || register_or_value == 'c' || register_or_value == 'd'
    registers[register_or_value.ord - 'a'.ord]
  else
    register_or_value.to_i
  end
end

def run_program(instructions, registers)
  idx = 0

  while idx < instructions.count
    # p registers
    line = instructions[idx]
    # puts "< #{line}"
    idx += 1

    parts = line.split(' ')

    if parts[0] == 'cpy'
      registers[parts[2].ord - 'a'.ord] = value_of(registers, parts[1])
      next
    end
    if parts[0] == 'inc'
      registers[parts[1].ord - 'a'.ord] = registers[parts[1].ord - 'a'.ord] + 1
      next
    end
    if parts[0] == 'dec'
      registers[parts[1].ord - 'a'.ord] = registers[parts[1].ord - 'a'.ord] - 1
      next
    end
    if parts[0] == 'jnz'
      if value_of(registers, parts[1]) != 0
        idx += value_of(registers, parts[2]) - 1
      end
      next
    end
  end

  registers
end

puts run_program(instructions, [0, 0, 0, 0])[0]

# problem 2

puts run_program(instructions, [0, 0, 1, 0])[0]
