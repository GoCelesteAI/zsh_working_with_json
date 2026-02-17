#!/bin/zsh
# jq Basics

# Pretty print JSON
echo '{"name":"Alice","age":30}' | jq '.'
echo "-> jq '.' formats JSON with colors and indentation"

# Extract a single field
echo "\n=== Extract field ==="
jq '.database.host' config.json
echo "-> Dot notation accesses nested fields"

# Extract from array
echo "\n=== Array elements ==="
jq '.[0].name' users.json
echo "-> .[0] accesses the first array element"

# Get all names from array
echo "\n=== Array iteration ==="
jq '.[].name' users.json
echo "-> .[] iterates over every array element"

# Raw output (no quotes)
echo "\n=== Raw output (-r) ==="
jq -r '.[].email' users.json
echo "-> -r removes quotes from string output"

# Multiple fields
echo "\n=== Multiple fields ==="
jq '.[] | .name, .role' users.json
echo "-> Pipe inside jq selects multiple fields"
