module AdventOfCode
  class Day01 < Solution
    alias Pair = Tuple(Int32, Int32)

    def part1(input : Input)
      product_of(input, &.last(3))
    end

    def part2(input : Input)
      product_of(input, &.first(3))
    end

    def product_of(input : Input, & : Array(Pair) -> Array(Pair)) : Int32
      yield(input.lines.map(&.to_i).tally.to_a.sort_by(&.last)).product(&.first)
    end
  end
end
