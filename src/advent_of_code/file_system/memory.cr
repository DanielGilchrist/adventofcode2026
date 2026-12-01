require "../file_system"

module AdventOfCode
  class FileSystem
    class Memory < FileSystem
      getter contents : Hash(Path, String)

      def initialize(@contents = {} of Path => String)
      end

      def file?(path : Path) : Bool
        contents.has_key?(path)
      end

      def read(path : Path) : String
        contents.fetch(path) { raise "No file at #{path}" }
      end

      def write(path : Path, contents : String) : Nil
        @contents[path] = contents
      end
    end
  end
end
