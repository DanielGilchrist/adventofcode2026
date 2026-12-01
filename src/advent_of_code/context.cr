module AdventOfCode
  record Context, output : IO, error : IO, root : Path, session : String?, user_agent : String?, files : FileSystem do
    def self.default : Context
      root = Path[__DIR__].parent.parent
      files = FileSystem::Disk.new
      dot_env = Utils::DotEnv.load(root / ".env", files)

      new(
        output: STDOUT,
        error: STDERR,
        root: root,
        session: ENV["AOC_SESSION"]? || dot_env["AOC_SESSION"]?,
        user_agent: ENV["AOC_USER_AGENT"]? || dot_env["AOC_USER_AGENT"]?,
        files: files,
      )
    end

    def input_path(day : DayNumber) : Path
      root / "inputs" / "#{day.padded}.txt"
    end
  end
end
