require "net/http"
require "tempfile"

def ensure_input(day)
    year = File.basename(__dir__)
    folder = File.join(__dir__, "day#{day}")
    path = File.join(folder, "input.txt")
    return if File.file?(path)

    require "dotenv"
    Dotenv.load(File.join(__dir__, ".env"))
    cookie = ENV["AOC_COOKIE"]
    if cookie.to_s.empty?
        abort "Set AOC_COOKIE=session=<your session value> in #{year}/.env"
    end

    uri = URI("https://adventofcode.com/#{year}/day/#{day}/input")
    response = Net::HTTP.get_response(uri, {
        "Cookie" => cookie,
        "User-Agent" => "https://github.com/Vendicated/AdventOfCode <vendicated+aoc@riseup.net>"
    })
    unless response.is_a?(Net::HTTPSuccess)
        abort "Could not download input for day #{day} (HTTP #{response.code} #{response.message})"
    end

    Tempfile.create("input", folder) do |file|
        file.binmode
        file.write(response.body)
        file.close
        File.rename(file.path, path)
    end
end
