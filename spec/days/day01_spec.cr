require "../spec_helper"

private def solution : AdventOfCode::Day01
  AdventOfCode::Day01.new
end

describe AdventOfCode::Day01 do
  example = AdventOfCode::Input.new(<<-INPUT)
    57
    57
    55
    57
    76
    78
    57
    45
    43
    78
    43
    76
    43
    78
    57
    45
    57
    76
    43
    43
    76
    INPUT

  it "solves part 1" do
    solution.part1(example).should eq(186276)
  end

  it "solves part 2" do
    solution.part2(example).should eq(193050)
  end
end
