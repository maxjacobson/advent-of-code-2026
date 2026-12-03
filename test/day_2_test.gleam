import day_2
import puzzle_inputs.{ExampleInput}

pub fn part_1_test() {
  assert day_2.part_1(mode: ExampleInput) == 16
}

pub fn part_2_test() {
  assert day_2.part_2("rybryb") == 32
  assert day_2.part_2("vrvbvg") == 33
  assert day_2.part_2("groovyyoyo") == 55
  assert day_2.part_2("roygbvroygbvroygbv") == 103
}
