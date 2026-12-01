module AdventOfCode
  abstract class Solution
    def self.for(day : DayNumber) : Solution?
      {% for subclass in Solution.subclasses %}
        return {{ subclass }}.new if "Day#{day.padded}" == {{ subclass.name.split("::").last }}
      {% end %}

      nil
    end

    abstract def part1(input : Input)
    abstract def part2(input : Input)

    def solve(part : Part, input : Input)
      case part
      in .one? then part1(input)
      in .two? then part2(input)
      end
    end
  end
end
