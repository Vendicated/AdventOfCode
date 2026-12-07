require "../lib/day"

alias Adj = Hash(Int32, Set(Int32))
alias Pos = Hash(Int32, Tuple(Int32, Int32))
alias Anchor = Tuple(Int32, Int32)

# Part 2 anchors: the example file uses the small ones, input.txt the real ones.
ANCHOR_SETS = [
  {1 => {11, 20}, 2 => {10, 22}, 3 => {12, 20}},
  {1 => {47, 30}, 2 => {29, 59}, 3 => {56, 35}},
]

QUERY_ID = 2026

def build_adj(lines : Array(String)) : Adj
  adj = {} of Int32 => Set(Int32)

  lines.each do |line|
    id, rest = line.split('-')
    u = id.to_i
    (adj[u] ||= Set(Int32).new)

    rest.split(',').each do |v|
      n = v.to_i
      adj[u] << n
      (adj[n] ||= Set(Int32).new) << u
    end
  end

  adj
end

def bfs(adj : Adj, start : Int32)
  dist = {start => 0}
  queue = [start] of Int32

  while (node = queue.shift?)
    adj[node].each do |nb|
      next if dist.has_key?(nb)

      dist[nb] = dist[node] + 1
      queue << nb
    end
  end

  dist
end

# Reconstruct grid coordinates from two corner lights (corners have 2 wires).
# With corner A as origin and an adjacent corner B at distance k-1 along the
# x axis, every light satisfies 0 <= x, y <= k-1, so:
#   dA = x + y, dB = (k-1-x) + y  =>  x = (dA + (k-1) - dB) / 2
def grid_coords(adj : Adj) : Pos
  corners = adj.select { |_, nbrs| nbrs.size == 2 }.keys
  n = adj.size
  k = Math.sqrt(n).to_i

  a = corners[0]
  da = bfs(adj, a)
  b = corners.find { |c| da[c] == k - 1 } || raise "no adjacent corner"
  db = bfs(adj, b)

  pos = {} of Int32 => Tuple(Int32, Int32)
  adj.each_key do |light|
    x = (da[light] + (k - 1) - db[light]) // 2
    pos[light] = {x, da[light] - x}
  end

  raise "not a square grid!" unless pos.values.uniq.size == n

  pos
end

class Day6 < Day(Adj)
  def parse_input(lines : Array(String)) : Adj
    build_adj(lines)
  end

  def part1(input) : Printable
    pos = grid_coords(input)
    k = Math.sqrt(input.size).to_i
    middle = {(k - 1) // 2, (k - 1) // 2}
    found = pos.find { |_, p| p == middle }
    raise "no middle light" unless found

    found[0]
  end

  def part2(input) : Printable
    pos = grid_coords(input)

    ANCHOR_SETS.each do |anchors|
      origin = anchors[1]
      p = {1, 2, 3}.map { |i| pos[i] }

      # the true orientation is one of 8 rotations/reflections of the grid frame
      (0..1).each do |swap|
        [1, -1].each do |sx|
          [1, -1].each do |sy|
            # rotate/reflect the grid frame: (dx, dy) -> (sx * a, sy * b)
            # where (a, b) is (dx, dy) or (dy, dx) depending on the swap
            ok = anchors.all? do |i, q|
              dx, dy = p[i - 1][0] - p[0][0], p[i - 1][1] - p[0][1]
              a, b = swap == 0 ? {dx, dy} : {dy, dx}

              {origin[0] + sx * a, origin[1] + sy * b} == q
            end
            next unless ok

            # the tiny example only goes up to light 9, so it asks about 7
            qid = input.has_key?(QUERY_ID) ? QUERY_ID : 7
            dx, dy = pos[qid][0] - p[0][0], pos[qid][1] - p[0][1]
            a, b = swap == 0 ? {dx, dy} : {dy, dx}

            return "#{origin[0] + sx * a},#{origin[1] + sy * b}"
          end
        end
      end
    end

    raise "no orientation found"
  end
end

Day6.new