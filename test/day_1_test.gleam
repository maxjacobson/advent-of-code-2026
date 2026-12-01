import day_1
import puzzle_inputs.{ExampleInput}

pub fn part_1_test() {
  assert day_1.part_1(mode: ExampleInput) == 186_276
}

pub fn part_2_test() {
  assert day_1.part_2(mode: ExampleInput) == 193_050
}
