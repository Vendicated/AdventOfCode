require "../lib/day"

alias Input = Array(String)

class Day1 < DaySingle(Input)
  def parse_input(lines : Array(String)) : Input
    lines
  end

  def run(input) : Tuple(Printable, Printable)
    tallied = input
      .tally.to_a
      .sort_by! { |key, value| value }

    {tallied.last(3), tallied.first(3)}.map &.reduce(1) { |acc, (key)| acc * key.to_i }
  end
end

Day1.new
