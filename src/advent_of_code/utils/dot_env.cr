module AdventOfCode
  module Utils::DotEnv
    extend self

    def load(path : Path, files : FileSystem) : Hash(String, String)
      return {} of String => String unless files.file?(path)

      files.read(path).lines.each_with_object(Hash(String, String).new) do |line, values|
        line = line.strip
        next if line.empty? || line.starts_with?('#')

        key, separator, value = line.partition('=')
        next if separator.empty?

        value = unquote(value.strip)
        next if value.empty?

        values[key.strip] = value
      end
    end

    private def unquote(value : String) : String
      return value[1...-1] if value.size >= 2 && value[0] == value[-1] && value[0].in?('"', '\'')

      value
    end
  end
end
