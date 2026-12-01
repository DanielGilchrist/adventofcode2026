require "../file_system"

module AdventOfCode
  class FileSystem
    class Disk < FileSystem
      def file?(path : Path) : Bool
        File.file?(path)
      end

      def read(path : Path) : String
        File.read(path)
      end

      def write(path : Path, contents : String) : Nil
        Dir.mkdir_p(path.parent)
        File.write(path, contents)
      end
    end
  end
end
