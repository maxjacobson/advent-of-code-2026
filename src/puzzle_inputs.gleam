import gleam/int
import gleam/list
import gleam/string
import simplifile

pub type PuzzleMode {
  FullInput
  ExampleInput
}

pub fn read(day day: Int, mode mode: PuzzleMode) -> String {
  let path = path_for(day, mode)
  case simplifile.read(path) {
    Ok(contents) -> contents
    _ -> {
      panic as { "Could not read file: " <> path }
    }
  }
}

pub fn to_ints(contents: String) -> List(Int) {
  case
    contents
    |> string.trim
    |> string.split("\n")
    |> list.try_map(fn(line) { int.parse(line) })
  {
    Ok(ints) -> ints
    _ -> {
      panic as "could not parse each line as an Int"
    }
  }
}

pub fn to_chars(contents: String) -> List(String) {
  contents
  |> string.trim
  |> string.split("")
}

fn path_for(day: Int, mode: PuzzleMode) -> String {
  case mode {
    FullInput -> "inputs/full/day_" <> int.to_string(day) <> ".txt"
    ExampleInput -> "inputs/example/day_" <> int.to_string(day) <> ".txt"
  }
}
