require "http/client"

module AdventOfCode
  @[Kebab::Command(summary: "Download a day's input using AOC_SESSION")]
  struct Fetch
    include Kebab::Parseable

    @[Kebab::Argument(converter: DayNumber, description: "Day to fetch")]
    getter day : DayNumber

    @[Kebab::Option(short: 'f', description: "Overwrite an existing input")]
    getter? force : Bool = false

    def run(context : Context) : Bool
      path = context.input_path(day)

      if context.files.file?(path) && !force?
        context.error.puts "#{path.relative_to(context.root)} already exists. Pass --force to overwrite."
        return false
      end

      unless session = context.session
        context.error.puts "Set AOC_SESSION to your adventofcode.com session cookie."
        return false
      end

      unless user_agent = context.user_agent
        context.error.puts "Set AOC_USER_AGENT e.g. `github.com/<you>/adventofcode2026 by <email>`"
        return false
      end

      headers = build_headers(session, user_agent)
      response = fetch(day, headers)

      unless response.success?
        context.error.puts "Fetch failed (#{response.status_code}): #{response.body.strip}"
        return false
      end

      context.files.write(path, response.body)

      context.output.puts "Saved #{path.relative_to(context.root)}"

      true
    end

    private def build_headers(session : String, user_agent : String) : HTTP::Headers
      HTTP::Headers{"Cookie" => "session=#{session}", "User-Agent" => user_agent}
    end

    private def fetch(day : DayNumber, headers : HTTP::Headers) : HTTP::Client::Response
      HTTP::Client.get("https://adventofcode.com/#{YEAR}/day/#{day}/input", headers: headers)
    end
  end
end
