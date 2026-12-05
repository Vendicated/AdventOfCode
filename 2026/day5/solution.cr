require "../lib/day"

alias Buttons = Array(Int32 -> Int32)

class Day5 < DaySingle(Buttons)
  def parse_input(lines : Array(String)) : Buttons
    btns = lines[0]

    btns.scan(/\[(.+?)\]/).map do |match|
      case s = match[1]
      when "oct"
        ->(i : Int32) { i.to_s(8).to_i }
      when "bksp"
        ->(i : Int32) { i // 10 }
      when /^\*/
        n = s[1].to_i
        ->(i : Int32) { i * n }
      when /^\//
        n = s[1].to_i
        ->(i : Int32) { i // n }
      when /\d->\d/
        find, replace = s[0], s[3]
        ->(i : Int32) { i.to_s.gsub(find, replace).to_i }
      else
        n = s[0].to_i
        ->(i : Int32) { i * 10 + n }
      end
    end
  end

  def sums(x, buttons : Buttons, seen : Set(Int32))
    results = [] of Int32

    buttons.each do |fn|
      y = fn.call(x)
      next if x == y || y > 9999 || seen.includes? y

      results << y
      seen << y

      results.concat sums(y, buttons, seen)
    end

    results
  end

  def run(input) : Tuple(Printable, Printable)
    outcomes = Set(Int32).new

    input.each_repeated_permutation(3) do |(fn1, fn2, fn3)|
      a = fn1.call(0)
      b = fn1.call(fn2.call(0))
      outcomes << a << b << fn3.call(b)
    end

    outcomes2 = sums(1, input, Set(Int32).new)

    {outcomes.sum, outcomes2.sum}
  end
end

Day5.new
