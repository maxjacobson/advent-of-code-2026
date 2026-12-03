import gleam/dict.{type Dict}
import gleam/int
import gleam/io
import gleam/list
import gleam/option.{None, Some}
import gleam/string
import puzzle_inputs.{type PuzzleMode}

pub fn run() {
  io.println("Day 2")
  io.println(
    "Part 1 result: " <> part_1(mode: puzzle_inputs.FullInput) |> int.to_string,
  )

  let input =
    puzzle_inputs.read(day: 2, mode: puzzle_inputs.FullInput)
    |> string.trim_end

  io.println("Part 2 result: " <> part_2(input) |> int.to_string)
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

pub fn part_2(input: String) -> Int {
  let inventory =
    input
    |> string.split("")
    |> list.map(parse_instruction)
    |> list.fold(dict.new(), fn(inventory, color) {
      inventory |> dict.upsert(color, increment)
    })

  maximum_distance(inventory, 0, Red)
}

type Inventory =
  Dict(Color, Int)

fn maximum_distance(inventory, distance, position) -> Int {
  let new_position = best_available_move(position, inventory)
  case new_position {
    Ok(color) -> {
      let distance = distance + distance_between(position, color)
      let inventory = decrement_color(inventory, color)

      maximum_distance(inventory, distance, color)
    }
    _ -> distance
  }
}

fn best_available_move(
  position: Color,
  inventory: Inventory,
) -> Result(Color, Nil) {
  position
  |> preferred_moves
  |> list.find(fn(preferred_color) {
    case dict.get(inventory, preferred_color) {
      Ok(count) if count > 0 -> True
      _ -> False
    }
  })
}

fn preferred_moves(color: Color) -> List(Color) {
  case color {
    Red -> [Red, Violet, Blue, Green, Yellow, Orange]
    Orange -> [Orange, Red, Violet, Blue, Green, Yellow]
    Yellow -> [Yellow, Orange, Red, Green, Blue, Violet]
    Green -> [Green, Yellow, Orange, Red, Violet, Blue]
    Blue -> [Blue, Green, Yellow, Orange, Red, Violet]
    Violet -> [Violet, Blue, Green, Yellow, Orange, Red]
  }
}

fn decrement_color(inventory: Inventory, color: Color) -> Inventory {
  inventory |> dict.upsert(color, decrement)
}

fn increment(count) {
  case count {
    Some(n) -> n + 1
    None -> 1
  }
}

fn decrement(count) {
  case count {
    Some(n) -> n - 1
    None -> panic as "Tried to decrement but there was no value"
  }
}
