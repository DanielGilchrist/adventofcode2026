module AdventOfCode
  struct DayNumber
    RANGE = 1..12

    getter value : Int32

    def self.convert(input : String) : DayNumber | Kebab::Convert::Failure
      value = input.to_i?
      return Kebab::Convert.failure("#{RANGE.begin} to #{RANGE.end}", name: "day") unless value && RANGE.includes?(value)

      new(value)
    end

    private def initialize(@value : Int32)
    end

    def padded : String
      "%02d" % value
    end

    def to_s(io : IO) : Nil
      io << value
    end
  end
end
