import gleam/int
import gleam/io
import gleam/option.{type Option, None, Some}
import simplifile

pub type Mode {
  Full
  Example
}

pub fn read(day day: Int, mode mode: Mode) -> Option(String) {
  let path = path_for(day, mode)
  case simplifile.read(path) {
    Ok(contents) -> Some(contents)
    _ -> {
      io.println_error("Could not read file: " <> path)
      None
    }
  }
}

fn path_for(day: Int, mode: Mode) -> String {
  case mode {
    Full -> "inputs/full/day_" <> int.to_string(day) <> ".txt"
    Example -> "inputs/example/day_" <> int.to_string(day) <> ".txt"
  }
}
