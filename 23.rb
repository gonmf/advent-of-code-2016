# problem 1

input = File.read('23.input')

instructions = input.split("\n")

def is_register_name(name)
  'abcd'.include?(name)
end

def value_of(registers, register_or_value)
  if is_register_name(register_or_value)
    registers[register_or_value.ord - 'a'.ord]
  else
    register_or_value.to_i
  end
end

def run_program(instructions, registers)
  idx = 0

  while idx < instructions.count
    line = instructions[idx]
    idx += 1

    parts = line.split(' ')

    if parts[0] == 'cpy'
      if is_register_name(parts[2])
        registers[parts[2].ord - 'a'.ord] = value_of(registers, parts[1])
      end
      next
    end
    if parts[0] == 'inc'
      if is_register_name(parts[1])
        registers[parts[1].ord - 'a'.ord] += 1
      end
      next
    end
    if parts[0] == 'dec'
      if is_register_name(parts[1])
        registers[parts[1].ord - 'a'.ord] -= 1
      end
      next
    end
    if parts[0] == 'jnz'
      if value_of(registers, parts[1]) != 0
        idx += value_of(registers, parts[2]) - 1
      end
      next
    end
    if parts[0] == 'tgl'
      insidx = idx - 1 + value_of(registers, parts[1])
      ins = instructions[insidx]
      next if ins.nil?

      insp = ins.split(' ')

      if insp.count == 2
        if insp[0] == 'inc'
          instructions[insidx] = 'dec' + instructions[insidx].slice(3, instructions[insidx].size)
        else
          instructions[insidx] = 'inc' + instructions[insidx].slice(3, instructions[insidx].size)
        end
      else
        if insp[0] == 'jnz'
          instructions[insidx] = 'cpy' + instructions[insidx].slice(3, instructions[insidx].size)
        else
          instructions[insidx] = 'jnz' + instructions[insidx].slice(3, instructions[insidx].size)
        end
      end
      next
    end
  end

  registers
end

puts run_program(instructions, [7, 0, 0, 0])[0]

# problem 2

puts run_program(instructions, [12, 0, 0, 0])[0]
