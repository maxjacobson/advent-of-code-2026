import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/option.{None, Some}
import puzzle_inputs.{type PuzzleMode, FullInput}

pub fn run() {
  io.println("Day one")
  io.println("Part 1 result: " <> part_1(mode: FullInput) |> int.to_string)
  io.println("Part 2 result: " <> part_2(mode: FullInput) |> int.to_string)
}

pub fn part_1(mode mode: PuzzleMode) -> Int {
  sorted_container_ids(mode: mode)
  |> list.reverse
  |> list.take(3)
  |> product
}

pub fn part_2(mode mode: PuzzleMode) -> Int {
  sorted_container_ids(mode: mode)
  |> list.take(3)
  |> product
}

fn sorted_container_ids(mode mode: PuzzleMode) -> List(Int) {
  puzzle_inputs.read(day: 1, mode: mode)
  |> puzzle_inputs.to_ints
  |> list.fold(dict.new(), tally_frequency)
  |> dict.to_list
  |> list.sort(fn(a, b) { int.compare(a.1, b.1) })
  |> list.map(fn(pair) { pair.0 })
}

fn product(nums) {
  nums |> list.fold(1, fn(a, b) { a * b })
}

fn tally_frequency(acc, id) {
  acc
  |> dict.upsert(id, increment)
}

fn increment(count) {
  case count {
    Some(n) -> n + 1
    None -> 1
  }
}
