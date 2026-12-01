import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/option.{None, Some}
import gleam/string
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
  |> list.fold(1, fn(a, b) { a * b })
}

pub fn part_2(mode mode: PuzzleMode) -> Int {
  sorted_container_ids(mode: mode)
  |> list.take(3)
  |> list.fold(1, fn(a, b) { a * b })
}

fn sorted_container_ids(mode mode: PuzzleMode) -> List(Int) {
  case puzzle_inputs.read(day: 1, mode: mode) {
    Some(contents) -> {
      case
        contents
        |> string.trim
        |> string.split("\n")
        |> list.try_map(fn(line) { int.parse(line) })
      {
        Ok(ids) -> {
          let tally = dict.new()

          ids
          |> list.fold(tally, fn(acc, id) {
            acc
            |> dict.upsert(id, fn(count) {
              case count {
                Some(n) -> n + 1
                None -> 1
              }
            })
          })
          |> dict.to_list
          |> list.sort(fn(a, b) { int.compare(a.1, b.1) })
          |> list.map(fn(pair) { pair.0 })
        }
        _ -> {
          io.println_error("Could not parse all lines as integers")
          panic
        }
      }
    }
    None -> panic
  }
}
