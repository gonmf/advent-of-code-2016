# problem 1

input = File.read('23.input')

def is_register_name(name)
  name == 'a' || name == 'b' || name == 'c' || name == 'd'
end

instructions = input.split("\n").map do |line|
  line.split(' ').map.with_index { |v, i| i == 0 || is_register_name(v) ? v : v.to_i }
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
    parts = instructions[idx]
    idx += 1

    if parts[0] == 'special'
      a, b, c, d = registers
      a = b * a
      b -= 1
      c = b * 2
      d = 0
      registers = [a, b, c, d]
      next
    end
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
      insp = instructions[insidx]
      next if insp.nil?

      if insp.count == 2
        if insp[0] == 'inc'
          insp[0] = 'dec'
        else
          insp[0] = 'inc'
        end
      else
        if insp[0] == 'jnz'
          insp[0] = 'cpy'
        else
          insp[0] = 'jnz'
        end
      end
      next
    end
  end

  registers
end

puts run_program(instructions.map { |l| l.dup }, [7, 0, 0, 0])[0]

# problem 2

puts run_program(instructions, [12, 0, 0, 0])[0]
