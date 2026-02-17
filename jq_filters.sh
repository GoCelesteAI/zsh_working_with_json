#!/bin/zsh
# Filtering & Transforming

# Select with condition
echo "=== select() ==="
jq '.[] | select(.active == true)' users.json
echo "-> select() keeps elements matching a condition"

# Map to transform
echo "\n=== map() ==="
jq 'map(.name)' users.json
echo "-> map() applies an expression to every element"

# Length
echo "\n=== length ==="
jq 'length' users.json
echo "-> length counts array elements or object keys"

# Keys of an object
echo "\n=== keys ==="
jq 'keys' config.json
echo "-> keys returns all top-level key names"

# Array slicing
echo "\n=== Array slice ==="
jq '.[:2]' users.json
echo "-> .[:2] gets the first 2 elements"

# Type checking
echo "\n=== type ==="
jq '.[] | .name, (.age | type)' users.json
echo "-> type returns the JSON type of a value"
