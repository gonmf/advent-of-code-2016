# problem 1

def run_program(a)
# cpy a d
# cpy 14 c
# cpy 182 b
# inc d
# dec b
# jnz b -2
# dec c
# jnz c -5
# cpy d a
# jnz 0 0
# cpy a b
# cpy 0 a
# cpy 2 c
# jnz b 2
# jnz 1 6
# dec b
# dec c
# jnz c -4
# inc a
# jnz 1 -7
# cpy 2 b
# jnz c 2
# jnz 1 4
# dec b
# dec c
# jnz 1 -4
# jnz 0 0
# out b
# jnz a -19
# jnz 1 -21

  b = 0
  c = 0
  d = 0
  last_output = nil
  outputs = 0

  d = a
  c = 14
  begin
    b = 182
    begin
      d += 1
      b -= 1
    end until b == 0
    c -= 1
  end until c == 0

  while true
    a = d
    begin
      b = a
      a = 0
      c = 2
      while b != 0
        b -= 1
        c -= 1
        if c == 0
          a += 1
          c = 2
        end
      end
      b = 2

      while c != 0
        b -= 1
        c -= 1
      end

      if last_output == b
        return false
      else
        outputs += 1
        if outputs == 10000
          return true
        end
        last_output = b
      end
    end until a == 0
  end
end

i = 1
while true
  success = run_program(i)
  break if success

  i += 1
end

puts i
