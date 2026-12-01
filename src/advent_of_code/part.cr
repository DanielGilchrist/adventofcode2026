module AdventOfCode
  enum Part
    One = 1
    Two = 2

    def self.convert(input : String) : Part | Kebab::Convert::Failure
      input.to_i?.try { |value| from_value?(value) } || Kebab::Convert.failure("1 or 2", name: "part")
    end
  end
end
