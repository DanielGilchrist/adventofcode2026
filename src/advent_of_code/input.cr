require "./input/missing"

module AdventOfCode
  struct Input
    getter text : String

    def self.load(path : Path, files : FileSystem) : Input | Missing
      return Missing.new(path) unless files.file?(path)

      new(files.read(path))
    end

    def initialize(text : String)
      @text = text.chomp
    end

    def lines : Array(String)
      text.lines
    end
  end
end
