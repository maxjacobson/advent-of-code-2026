import gleam/int
import gleam/io
import gleam/list
import gleam/string
import puzzle_inputs.{type PuzzleMode}

pub fn run() {
  io.println("Day 2")
  io.println(
    "Part 1 result: " <> part_1(mode: puzzle_inputs.FullInput) |> int.to_string,
  )
}

type Color {
  Red
  Orange
  Yellow
  Green
  Blue
  Violet
}

fn parse_instruction(instruction: String) -> Color {
  case instruction {
    "r" -> Red
    "o" -> Orange
    "y" -> Yellow
    "g" -> Green
    "b" -> Blue
    "v" -> Violet
    _ -> panic as { "Could not parse instruction: " <> instruction }
  }
}

pub fn part_1(mode mode: PuzzleMode) -> Int {
  puzzle_inputs.read(day: 2, mode: mode)
  |> string.trim_end
  |> string.split("")
  |> list.map(parse_instruction)
  |> list.fold(#(0, Red), fn(acc, instruction) {
    let last_position = acc.1
    let distance = distance_between(last_position, instruction)

    #(acc.0 + distance, instruction)
  })
  |> fn(acc) { acc.0 }
}

fn distance_between(from: Color, to: Color) -> Int {
  distance_between_helper(from, to, 0)
}

fn distance_between_helper(from: Color, to: Color, distance: Int) -> Int {
  let next = next_color(from)

  case next == to {
    True -> distance + 1
    False -> distance_between_helper(next, to, distance + 1)
  }
}

fn next_color(color: Color) -> Color {
  case color {
    Red -> Orange
    Orange -> Yellow
    Yellow -> Green
    Green -> Blue
    Blue -> Violet
    Violet -> Red
  }
}
