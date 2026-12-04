require "../lib/day"

alias Input = Array(Array(Char))

class Day3 < Day(Input)
  def parse_input(lines : Array(String)) : Input
    map = lines.map &.chars
  end

  def part1(input) : Printable
    squares = 0

    input.each_with_index do |row, col_idx|
      row.each_with_index do |field, row_idx|
        next unless field == '#'

        (row_idx + 1...row.size).each do |idx|
          next unless row[idx] == '#'

          matching_col = input[col_idx + idx - row_idx]?
          next if matching_col.nil?

          squares += 1 if matching_col[idx] == '#' && matching_col[row_idx] == '#'
        end
      end
    end

    squares
  end

  def part2(input) : Printable
    squares = 0

    input.each_with_index do |row, col_idx|
      row.each_with_index do |field, row_idx|
        next unless field == '#'

        (row_idx + 1...row.size).each do |row_candidate|
          (col_idx + 1...input.size).each do |col_candidate|
            next unless input[col_candidate][row_candidate] == '#'

            next_col_candidate = col_candidate + (row_candidate - row_idx)
            next_row_candidate = row_candidate - (col_candidate - col_idx)
            next unless input.dig?(next_col_candidate, next_row_candidate) == '#'

            final_row_candidate = row_idx - (col_candidate - col_idx)
            final_col_candidate = col_idx + (row_candidate - row_idx)
            next if final_row_candidate < 0 || final_col_candidate < 0

            next unless input.dig?(final_col_candidate, final_row_candidate) == '#'

            squares += 1
          end
        end
      end
    end

    squares + part1(input)
  end
end

Day3.new
