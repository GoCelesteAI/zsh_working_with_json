#!/bin/zsh
# Practical jq

# Build new objects
echo "=== Construct objects ==="
jq '.[] | {user: .name, is_admin: (.role == "admin")}' users.json
echo "-> Construct new objects from existing data"

# Filter and format
echo "\n=== Filter + format ==="
jq -r '.[] | select(.active) | "\(.name) <\(.email)>"' users.json
echo "-> String interpolation with \\()"

# Count with conditions
echo "\n=== Count active users ==="
jq '[.[] | select(.active)] | length' users.json
echo "-> Wrap in [] to collect, then count"

# API response: extract nested data
echo "\n=== API nested data ==="
jq -r '.results[] | "\(.title): \(.views) views"' api_response.json
echo "-> Navigate nested API responses easily"

# Sort by field
echo "\n=== Sort by views ==="
jq '.results | sort_by(.views) | reverse | .[].title' api_response.json
echo "-> sort_by() and reverse for ordering"

# CSV output
echo "\n=== CSV output ==="
jq -r '.[] | [.name, .email, .age] | @csv' users.json
echo "-> @csv formats arrays as CSV rows"
