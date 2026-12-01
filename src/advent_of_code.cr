require "kebab"
require "./advent_of_code/utils/*"
require "./advent_of_code/*"
require "./advent_of_code/commands/*"
require "./advent_of_code/file_system/*"
require "./days/*"

module AdventOfCode
  YEAR = 2026

  @[Kebab::Command(name: "aoc", summary: "Advent of Code #{YEAR}")]
  struct Cli
    include Kebab::Parseable

    @[Kebab::Subcommand]
    getter command : Run | New | Fetch
  end
end
