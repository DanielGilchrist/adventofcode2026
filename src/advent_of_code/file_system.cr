module AdventOfCode
  abstract class FileSystem
    abstract def file?(path : Path) : Bool
    abstract def read(path : Path) : String
    abstract def write(path : Path, contents : String) : Nil
  end
end
