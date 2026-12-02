#!/usr/bin/ruby

require "date"
require_relative "input"

bench = ARGV.include? "--bench"
if ARGV[0] == "--bench"
    ARGV.shift
end

day = Integer(ARGV[0] || Date.today.day, exception: false)
abort "Expected a numeric day" unless day
folder = File.join(__dir__, "day#{day}")

commands = {
    "cr" => "crystal",
    "rb" => "ruby",
    "v" => "v run"
}

for ext, command in commands.entries do
    filename = "solution.#{ext}"
    next unless File.file?(File.join(folder, filename))

    ensure_input(day)
    if bench and ext == "cr"
        system "crystal build --release #{filename}", :chdir => folder
        system "./solution", :chdir => folder
        system "hyperfine ./solution", :chdir => folder
    else
        system "#{command} #{filename}", :chdir => folder
    end
end
