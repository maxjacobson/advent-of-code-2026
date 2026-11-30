import gleam/int
import gleam/io
import gleam/option.{type Option, None, Some}
import simplifile

pub type PuzzleMode {
  FullInput
  ExampleInput
}

pub fn read(day day: Int, mode mode: PuzzleMode) -> Option(String) {
  let path = path_for(day, mode)
  case simplifile.read(path) {
    Ok(contents) -> Some(contents)
    _ -> {
      io.println_error("Could not read file: " <> path)
      None
    }
  }
}

fn path_for(day: Int, mode: PuzzleMode) -> String {
  case mode {
    FullInput -> "inputs/full/day_" <> int.to_string(day) <> ".txt"
    ExampleInput -> "inputs/example/day_" <> int.to_string(day) <> ".txt"
  }
}
