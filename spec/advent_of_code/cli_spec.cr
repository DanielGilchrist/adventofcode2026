require "../spec_helper"

private def with_context(session : String? = nil, user_agent : String? = "spec", &)
  output = IO::Memory.new
  error = IO::Memory.new
  files = AdventOfCode::FileSystem::Memory.new
  root = Path["/repo"]
  context = AdventOfCode::Context.new(output: output, error: error, root: root, session: session, user_agent: user_agent, files: files)
  yield context, output, error, files
end

private def day(value : String) : AdventOfCode::DayNumber
  AdventOfCode::DayNumber.convert(value).as(AdventOfCode::DayNumber)
end

describe AdventOfCode::DayNumber do
  it "accepts days in range" do
    day("1").padded.should eq("01")
  end

  it "rejects days out of range" do
    AdventOfCode::DayNumber.convert("13").should be_a(Kebab::Convert::Failure)
    AdventOfCode::DayNumber.convert("one").should be_a(Kebab::Convert::Failure)
  end
end

describe AdventOfCode::Input do
  it "returns Missing when the file doesn't exist" do
    AdventOfCode::Input.load(Path["/nonexistent/01.txt"], AdventOfCode::FileSystem::Memory.new).should be_a(AdventOfCode::Input::Missing)
  end

  it "drops the trailing newline" do
    AdventOfCode::Input.new("a\nb\n").lines.should eq(["a", "b"])
  end
end

describe AdventOfCode::Cli do
  it "rejects an invalid part" do
    AdventOfCode::Cli.parse(["run", "1", "-p", "3"]).should be_a(Kebab::Errors)
  end

  it "scaffolds a day and refuses to overwrite it" do
    with_context do |context, output, error, files|
      AdventOfCode::Cli.parse(["new", "5"]).as(AdventOfCode::Cli).command.run(context).should be_true
      output.to_s.should contain("src/days/day05.cr")
      files.read(context.root / "src/days/day05.cr").should contain("class Day05 < Solution")

      AdventOfCode::Cli.parse(["new", "5"]).as(AdventOfCode::Cli).command.run(context).should be_false
      error.to_s.should contain("Already exists: src/days/day05.cr")
    end
  end

  it "fails to fetch without a session" do
    with_context(session: nil, user_agent: "abc") do |context, _output, error|
      AdventOfCode::Cli.parse(["fetch", "1"]).as(AdventOfCode::Cli).command.run(context).should be_false
      error.to_s.should contain("AOC_SESSION")
    end
  end

  it "fails to fetch without a user agent" do
    with_context(session: "abc", user_agent: nil) do |context, _output, error|
      AdventOfCode::Cli.parse(["fetch", "1"]).as(AdventOfCode::Cli).command.run(context).should be_false
      error.to_s.should contain("AOC_USER_AGENT")
    end
  end

  it "refuses to fetch over an existing input" do
    with_context(session: "abc", user_agent: "abc") do |context, _output, error, files|
      files.write(context.root / "inputs/01.txt", "x")
      AdventOfCode::Cli.parse(["fetch", "1"]).as(AdventOfCode::Cli).command.run(context).should be_false
      error.to_s.should contain("--force")
    end
  end
end

describe AdventOfCode::Utils::DotEnv do
  it "parses keys, skipping comments and stripping quotes" do
    files = AdventOfCode::FileSystem::Memory.new
    path = Path["/repo/.env"]
    files.write(path, "# comment\n\nAOC_SESSION=\"abc=123\"\nAOC_USER_AGENT='me'\nBROKEN\n")
    AdventOfCode::Utils::DotEnv.load(path, files).should eq({"AOC_SESSION" => "abc=123", "AOC_USER_AGENT" => "me"})
  end

  it "returns nothing when the file is missing" do
    AdventOfCode::Utils::DotEnv.load(Path["/nonexistent/.env"], AdventOfCode::FileSystem::Memory.new).should be_empty
  end
end
