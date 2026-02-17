# Zsh Shell Tutorial — Lesson 22: Working with JSON: jq

Source code for the Zsh Shell Tutorial series, Lesson 22.

## Scripts

| Script | Description |
|--------|-------------|
| `setup_demo.sh` | Creates demo JSON files (users, config, API response) |
| `jq_basics.sh` | Pretty print, extract values, array iteration, raw output |
| `jq_filters.sh` | select(), map(), length, keys, slicing, type |
| `jq_practical.sh` | Construct objects, string interpolation, sort, CSV output |

## Data Files

| File | Description |
|------|-------------|
| `users.json` | Array of user objects with name, email, age, active, role |
| `config.json` | Nested configuration object (database, server, logging) |
| `api_response.json` | API-style response with nested results array |

## Usage

```zsh
# Create demo JSON files
./setup_demo.sh

# Run any demo script
./jq_basics.sh
./jq_filters.sh
./jq_practical.sh
```

## Topics Covered

- `jq '.'` — pretty print JSON
- `jq '.key'` — extract a single field
- `jq '.[0]'` — access array element by index
- `jq '.[]'` — iterate over all array elements
- `jq '.a.b'` — access nested fields
- `jq -r` — raw output without quotes
- `jq pipe |` — chain multiple filters
- `select()` — filter by condition
- `map()` — transform every element
- `length` — count array elements or object keys
- `keys` — list top-level key names
- `.[:N]` — array slicing
- `type` — check JSON value type
- `{new: .old}` — construct new objects
- `"\(.name)"` — string interpolation
- `sort_by(.field)` — sort by a field
- `reverse` — reverse array order
- `@csv` — output as CSV
- `[select()] | length` — count filtered results

Taught by CelesteAI
