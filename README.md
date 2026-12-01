# Advent of Code 2026

```sh
shards install
cp .env.example .env   # gitignored, see #env below.

crystal run src/main.cr -- new 2         # scaffold src/days/day02.cr + spec
crystal run src/main.cr -- fetch 2       # save input to inputs/02.txt (gitignored)
crystal run src/main.cr -- run 2         # both parts
crystal run src/main.cr -- run 2 -p 1 -i other.txt
crystal spec                             # examples from the puzzle text live in spec/days
```

## .env

Real environment variables take precedence over `.env`.

- `AOC_SESSION`: log in to adventofcode.com, open devtools, then Application (Chrome) or Storage (Firefox) > Cookies > `https://adventofcode.com` and copy the `session` value.
- `AOC_USER_AGENT`: optional. AoC asks automated tools to identify themselves with contact details, e.g. `github.com/<you>/adventofcode2026 by <email>`.
