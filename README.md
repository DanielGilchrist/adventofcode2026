# Advent of Code 2026

```sh
shards install
cp .env.example .env # see .env section below

# scaffold src/days/day02.cr + spec
crystal run src/main.cr -- new 2

# save input to inputs/02.txt (gitignored)
crystal run src/main.cr -- fetch 2

# run both parts
crystal run src/main.cr -- run 2

# run only one part with a custom input
crystal run src/main.cr -- run 2 -p 1 -i other.txt

# run specs
crystal spec
crystal spec spec/days/day01_spec.cr
```

## .env

Either set these as environment variables or in `.env`. Environment variables take precedence.

- `AOC_SESSION`: log in to adventofcode.com, open devtools, then Application (Chrome) or Storage (Firefox) > Cookies > `https://adventofcode.com` and copy the `session` value.
- `AOC_USER_AGENT`: AoC asks automated tools to identify themselves with contact details, e.g. `github.com/<you>/adventofcode2026 by <email>` or some other identifier.
