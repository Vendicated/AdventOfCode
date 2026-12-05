require "../lib/day"

alias Buttons = Array(Int32 -> Int32)

def int_to_oct(i : Int32)
  res = 0
  (0..4).each do |n|
    eights = 8 ** n
    tens = 10 ** n

    break if eights > i

    res += (((i // eights)) % 8) * tens
  end
  res
end

class Day5 < DaySingle(Buttons)
  def parse_input(lines : Array(String)) : Buttons
    btns = lines[0]

    btns.scan(/\[(.+?)\]/).map do |match|
      case s = match[1]
      when "bksp"
        ->(i : Int32) { i // 10 }
      when /^\*/
        n = s[1].to_i
        ->(i : Int32) { i * n }
      when /^\//
        n = s[1].to_i
        ->(i : Int32) { i // n }
      when "oct"
        ->int_to_oct(Int32)
      when /\d->\d/
        find, replace = s[0].to_i, s[3].to_i
        ->(i : Int32) {
          (0..3).each do |n|
            mul = 10 ** n

            break if n > 0 && mul > i

            next unless (i // mul) % 10 == find

            i = i - (find * mul) + (replace * mul)
          end

          i
        }
      else
        n = s[0].to_i
        ->(i : Int32) { i * 10 + n }
      end
    end
  end

  def sums(x, buttons : Buttons, maxDepth = Int32::MAX, depth = 1, seen = Set(Int32).new)
    sum = 0

    buttons.each do |fn|
      y = fn.call(x)

      next if x == y || y > 9999

      if !seen.includes? y
        sum += y
      elsif maxDepth == Int32::MAX
        next
      end

      seen << y

      if depth < maxDepth
        sum += sums(y, buttons, maxDepth, depth + 1, seen)
      end
    end

    sum
  end

  def run(input) : Tuple(Printable, Printable)
    p1 = sums(0, input, 3)
    p2 = sums(1, input)

    {p1, p2}
  end
end

Day5.new
