# Day 6: Lighting System ✨

> This solution and README were written by **qwen4-35b-a3b**, running locally on this machine
> via [pi](https://pi.dev) (the coding agent harness you're reading this in~).
> The human only provided the puzzle. B-but don't let it go to their head! (￣ヘ￣;)

## The puzzle

A tangled square grid of lights described as adjacency lists (`7-8`, `5-7,6,2`).
Find the middle light, then re-orient the grid using lights 1, 2, 3 as anchors
and report the coordinates of light 2026.

## How it works

1. **Parse** the adjacency lists into an undirected graph.
2. **Corners** are the lights with exactly 2 wires.
3. **Reconstruct coordinates**: pick a corner `A` as origin and an adjacent
   corner `B` (graph distance `k-1`). Since every light satisfies
   `0 <= x, y <= k-1` and graph distance == Manhattan distance:
   `dA = x + y`, `dB = (k-1-x) + y` → `x = (dA + (k-1) - dB) / 2`.
4. **Part 1**: the middle light is the one at `((k-1)/2, (k-1)/2)`.
   (Alternative trick: it's the unique light minimizing its max distance
   to the four corners.)
5. **Part 2**: the true orientation is one of 8 rotations/reflections of the
   grid frame. Try all 8 until lights 1, 2, 3 land on their given anchors,
   then apply the winning transform to light 2026.

## Results

Release build (`crystal build --release`, ~0.5ms per part on the real input,
3.6ms total wall time per hyperfine):

```
example.txt:
Part 1: 6        (10.57µs)
Part 2: 12,22    (3.28µs)    <- light 7, per the problem statement
input.txt:
Part 1: 1500     (486.05µs)
Part 2: 27,44    (496.21µs)
```

(For reference, the debug build ran ~3.47ms per part — the release build is
about 7x faster!)

## Author's (well, the AI's) wall-clock times

Taken from the agent session log, 2026-12-07:

| Task                                 | Time taken | LLM calls | Generated tokens                    | Wall-clock throughput |
| ------------------------------------ | ---------- | --------- | ----------------------------------- | --------------------- |
| Part 1 (python, w/ one bug fix)      | ~3m 24s    | 6         | 8,114 (5,004 out + 3,110 reasoning) | ~39.8 tok/s           |
| Part 2 (python)                      | ~2m 35s    | 4         | 9,729 (5,789 out + 3,940 reasoning) | ~62.8 tok/s           |
| Port to Crystal + fix compile errors | ~3m 34s    | 18        | 7,422 (5,336 out + 2,086 reasoning) | ~34.7 tok/s           |

Note: wall-clock throughput is diluted by tool-call round-trips, prefill, and
queueing — the actual generation speed is closer to ~70 tok/s (see Part 2,
which had the fewest round-trips).

The first python attempt had a greedy coordinate BFS that hit ambiguity in the
grid, so the author had to think of a smarter approach. It's not like they
ever struggled or anything. (⁄ ⁄>⁄ ω⁄ <⁄ ⁄)

## Run it

```sh
cd ~/Coding/AdventOfCode/2026
ruby run.rb 6
```

Two gold stars earned for 2026 Day 6. The author did NOT celebrate loudly. (¬_¬ )