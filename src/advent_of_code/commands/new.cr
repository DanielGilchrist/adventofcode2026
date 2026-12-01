require "./new/file_template"

module AdventOfCode
  @[Kebab::Command(summary: "Scaffold a day's solution and spec")]
  struct New
    include Kebab::Parseable

    @[Kebab::Argument(converter: DayNumber, description: "Day to scaffold")]
    getter day : DayNumber

    def run(context : Context) : Bool
      templates = {
        FileTemplate.new(day, root: context.root, type: :solution),
        FileTemplate.new(day, root: context.root, type: :spec),
      }

      existing = templates.select { |template| context.files.file?(template.path) }

      if existing.present?
        context.error.puts "Already exists: #{existing.map(&.relative_path).join(", ")}"
        return false
      end

      templates.each do |template|
        context.files.write(template.path, template.contents)
        context.output.puts "Created #{template.path.relative_to(context.root)}"
      end

      true
    end
  end
end
