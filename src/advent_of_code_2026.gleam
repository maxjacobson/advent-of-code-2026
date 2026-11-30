import argv
import gleam/io

pub fn main() -> Nil {
  case argv.load().arguments {
    ["1"] -> io.println("Day one")
    [day] -> io.println_error("Unknown day: " <> day)
    _ ->
      io.println_error(
        "Must provide exactly one argument (the day number to run)",
      )
  }
}
