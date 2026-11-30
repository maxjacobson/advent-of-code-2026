import gleam/int
import gleam/io
import simplifile

pub fn run() {
  io.println("Day one")
  let result = part_1(input: "inputs/full/day_1.txt") |> int.to_string
  io.println("Result: " <> result)
}

pub fn part_1(input path: String) -> Int {
  case simplifile.read(path) {
    Ok(_contents) -> 42
    Error(_) -> {
      io.println_error("Could not read file: " <> path)
      -1
    }
  }
}
