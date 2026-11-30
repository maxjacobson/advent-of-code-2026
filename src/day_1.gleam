import gleam/int
import gleam/io
import gleam/option
import puzzle_inputs

pub fn run() {
  io.println("Day one")
  let result = part_1(mode: puzzle_inputs.Full) |> int.to_string
  io.println("Result: " <> result)
}

pub fn part_1(mode mode: puzzle_inputs.Mode) -> Int {
  case puzzle_inputs.read(day: 1, mode: mode) {
    option.Some(_contents) -> 42
    option.None -> -1
  }
}
