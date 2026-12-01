module AdventOfCode
  struct New
    record FileTemplate, day : DayNumber, root : Path, type : Type do
      enum Type
        Solution
        Spec
      end

      def contents : String
        case type
        in .solution?
          solution_template
        in .spec?
          spec_template
        end
      end

      def path : Path
        case type
        in .solution?
          root / "src" / "days" / "#{day_name}.cr"
        in .spec?
          root / "spec" / "days" / "#{day_name}_spec.cr"
        end
      end

      def relative_path : Path
        path.relative_to(root)
      end

      private getter padded_day : String do
        day.padded
      end

      private getter class_name : String do
        "Day#{padded_day}"
      end

      private getter day_name : String do
        "day#{padded_day}"
      end

      private def solution_template : String
        <<-CRYSTAL
          module AdventOfCode
            class #{class_name} < Solution
              def part1(input : Input)
                nil
              end

              def part2(input : Input)
                nil
              end
            end
          end

          CRYSTAL
      end

      private def spec_template : String
        <<-CRYSTAL
          require "../spec_helper"

          private def solution : AdventOfCode::#{class_name}
            AdventOfCode::#{class_name}.new
          end

          describe AdventOfCode::#{class_name} do
            example = AdventOfCode::Input.new(<<-INPUT)
              INPUT

            pending "solves part 1" do
              solution.part1(example).should be_nil
            end

            pending "solves part 2" do
              solution.part2(example).should be_nil
            end
          end

          CRYSTAL
      end
    end
  end
end
