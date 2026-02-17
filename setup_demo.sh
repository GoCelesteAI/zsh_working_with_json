#!/bin/zsh
# Create demo JSON files for jq demos

cat > users.json << 'EOF'
[
  {"name": "Alice", "email": "alice@example.com", "age": 30, "active": true, "role": "admin"},
  {"name": "Bob", "email": "bob@example.com", "age": 25, "active": false, "role": "user"},
  {"name": "Charlie", "email": "charlie@example.com", "age": 35, "active": true, "role": "user"},
  {"name": "Diana", "email": "diana@example.com", "age": 28, "active": true, "role": "admin"}
]
EOF

cat > config.json << 'EOF'
{
  "database": {"host": "localhost", "port": 5432, "name": "myapp"},
  "server": {"port": 8080, "debug": true, "workers": 4},
  "logging": {"level": "info", "file": "/var/log/app.log"}
}
EOF

cat > api_response.json << 'EOF'
{
  "status": "ok",
  "total": 3,
  "results": [
    {"id": 1, "title": "First Post", "tags": ["zsh", "tutorial"], "views": 1500},
    {"id": 2, "title": "Second Post", "tags": ["linux", "shell"], "views": 3200},
    {"id": 3, "title": "Third Post", "tags": ["zsh", "jq"], "views": 800}
  ]
}
EOF

echo "Demo JSON files created!"
