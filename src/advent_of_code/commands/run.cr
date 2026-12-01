module AdventOfCode
  @[Kebab::Command(summary: "Run a day's solution against its input")]
  struct Run
    include Kebab::Parseable

    @[Kebab::Argument(converter: DayNumber, description: "Day to run")]
    getter day : DayNumber

    @[Kebab::Option(short: 'p', converter: Part, description: "Only run this part (1 or 2)")]
    getter part : Part? = nil

    @[Kebab::Option(short: 'i', description: "Input file, defaults to inputs/<day>.txt")]
    getter input : String? = nil

    def run(context : Context) : Bool
      solution = Solution.for(day)

      unless solution
        context.error.puts "No solution for day #{day}. Run `crystal run src/main.cr -- new #{day}`."
        return false
      end

      case loaded = Input.load(input_path(context), context.files)
      in Input::Missing
        context.error.puts "#{loaded}. Run `crystal run src/main.cr -- fetch #{day}` or paste it there."
        false
      in Input
        parts.each { |part| report(context.output, solution, part, loaded) }
        true
      end
    end

    private def input_path(context : Context) : Path
      if custom_path = input
        Path[custom_path].expand
      else
        context.input_path(day)
      end
    end

    private def parts : Array(Part)
      selected = part
      return [selected] if selected

      Part.values
    end

    private def report(output : IO, solution : Solution, part : Part, input : Input) : Nil
      answer = nil
      elapsed = Time.measure { answer = solution.solve(part, input) }
      output.puts "Day #{day} part #{part.value}: #{answer.nil? ? "not solved" : answer} (#{elapsed.total_milliseconds.round(3)}ms)"
    end
  end
end
