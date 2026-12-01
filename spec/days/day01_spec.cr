require "../spec_helper"

private def solution : AdventOfCode::Day01
  AdventOfCode::Day01.new
end

describe AdventOfCode::Day01 do
  example = AdventOfCode::Input.new(<<-INPUT)
    INPUT

  pending "solves part 1" do
    solution.part1(example).should be_nil
  end

  pending "solves part 2" do
    solution.part2(example).should be_nil
  end
end
