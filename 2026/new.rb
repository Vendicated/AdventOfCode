#!/usr/bin/ruby

require "date"
require_relative "input"

day = Integer(ARGV[0] || Date.today.day, exception: false)
abort "Expected a numeric day" unless day
folder = File.join(__dir__, "day#{day}")

Dir.mkdir folder
File.write "#{folder}/example.txt", ""

File.write "#{folder}/solution.cr", %Q(
require "../lib/day"

alias Input = Array(String)

class Day#{day} < Day(Input)
  def parse_input(lines : Array(String)) : Input
    lines
  end

  def part1(input) : Printable
    "TODO"
  end

  def part2(input) : Printable
    "TODO"
  end
end

Day#{day}.new

).strip

ensure_input(day)
