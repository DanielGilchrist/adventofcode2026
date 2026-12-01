module AdventOfCode
  struct Input
    record Missing, path : Path do
      def to_s(io : IO) : Nil
        io << "No input at " << path
      end
    end
  end
end
