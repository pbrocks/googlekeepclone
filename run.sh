#!/bin/bash
set -e

# -------------------------
# Defaults
# -------------------------
export HOST="${HOST:-http://0.0.0.0}"
export PORT="${PORT:-8282}"
export STATIC_DIR="${STATIC_DIR:-/static}"
export DB_FILE="${DB_FILE:-/data/keepclone.db}"

# Generate random keys if missing (single-line)
if [ -z "$COOKIE_STORE_KEY" ]; then
  export COOKIE_STORE_KEY=$(uuidgen | tr -d '\n' | base64 | tr -d '\n')
fi
if [ -z "$SESSION_STORE_KEY" ]; then
  export SESSION_STORE_KEY=$(uuidgen | tr -d '\n' | base64 | tr -d '\n')
fi

# Info
echo "====================================="
echo " Google Keep Clone starting..."
echo " HOST:              $HOST"
echo " PORT:              $PORT"
echo " DB_FILE:           $DB_FILE"
echo " STATIC_DIR:        $STATIC_DIR"
echo " COOKIE_STORE_KEY:  ${COOKIE_STORE_KEY:0:8}..."
echo " SESSION_STORE_KEY: ${SESSION_STORE_KEY:0:8}..."
echo "====================================="

# Start server
./server
