import gleam/int
import gleam/io
import gleam/option.{None, Some}
import puzzle_inputs.{type PuzzleMode, FullInput}

pub fn run() {
  io.println("Day one")
  let result = part_1(mode: FullInput) |> int.to_string
  io.println("Result: " <> result)
}

pub fn part_1(mode mode: PuzzleMode) -> Int {
  case puzzle_inputs.read(day: 1, mode: mode) {
    Some(_contents) -> 42
    None -> -1
  }
}
