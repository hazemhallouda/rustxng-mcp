#!/bin/sh
# Write a RustXNG settings file from environment variables, then start the server.
# No secrets live in this file; RX_TOKEN / RX_SECRET come from the platform's env vars.
set -e

PORT="${PORT:-29483}"
HOST="${RAILWAY_PUBLIC_DOMAIN:-}"

{
  echo '[server]'
  echo "secret_key = \"${RX_SECRET}\""
  echo 'limiter = true'
  echo 'limiter_window = 60'
  echo 'limiter_max = 30'
  echo ''
  echo '[mcp]'
  echo 'http = true'
  echo "auth_token = \"${RX_TOKEN}\""
  if [ -n "$HOST" ]; then
    echo "allowed_hosts = [\"${HOST}\"]"
  else
    echo 'allowed_hosts = []'
  fi
} > /tmp/settings.toml

exec /usr/local/bin/rustxng --config /tmp/settings.toml --bind 0.0.0.0 --port "$PORT"
