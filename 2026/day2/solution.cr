require "../lib/day"

alias Input = Array(Char)

WAYPOINTS = "roygbv"

class Day2 < Day(Input)
  def parse_input(lines : Array(String)) : Input
    lines.first.chars
  end

  def part1(input) : Printable
    i = 0
    traveled_distance = 0

    input.each do |char|
      if WAYPOINTS[i] == char
        traveled_distance += 6
        next
      end

      idx = WAYPOINTS.index! char
      if idx > i
        traveled_distance += idx - i
      else
        traveled_distance += idx + 6 - i
      end
      i = idx
    end

    traveled_distance
  end

  def part2(input) : Printable
    rearranged_input = input.sort_by! do |char|
      char == 'r' ? -6 : -WAYPOINTS.index! char
    end

    part1 rearranged_input
  end
end

Day2.new
