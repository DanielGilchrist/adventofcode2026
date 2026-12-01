require "./advent_of_code"

context = AdventOfCode::Context.default

case result = AdventOfCode::Cli.parse(ARGV)
in AdventOfCode::Cli
  exit(1) unless result.command.run(context)
in Kebab::Help
  puts result
in Kebab::Errors
  STDERR.puts result
  exit(1)
end
