require "../lib/day"

alias Instruction = Array(String)
alias Input = Hash(String, Instruction)

def resolve_relative(instruction, other)
  x, y = other
  l, r = instruction.split ','

  return x + (l[0] == '-' ? -1 : 1) * l[1..].to_i, y + (r[0] == '-' ? -1 : 1) * r[1..].to_i
end

def resolve_between(left, right)
  x1, y1 = left
  x2, y2 = right

  return x1 + (x2 - x1) // 2, y1 + (y2 - y1) // 2
end

# TODO: Resolve missing ones by matching them against other rules
def resolve_missing
end

def resolve(location : String, locations : Input)
  instruction = locations[location]

  case instruction.first
  when "at"
    l, r = instruction[1].split ','
    return l.to_i, r.to_i
  when "between"
    return resolve_between(resolve(instruction[1], locations), resolve(instruction[3], locations))
  else
    return resolve_relative(instruction[0], resolve(instruction[2], locations))
  end
end

class Day7 < Day(Input)
  def parse_input(lines : Array(String)) : Input
    lines.to_h do |line|
      key, unusedIs, *rest = line.split(" ")

      {key, rest}
    end
  end

  def part1(input) : Printable
    resolve("SHOVEL", input).join ','
  end

  def part2(input) : Printable
    return "No" if @is_example

    # resolve_missing(input)
    resolve("X", input).join ','
  end
end

Day7.new
