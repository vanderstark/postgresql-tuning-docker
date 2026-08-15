#!/bin/bash
#
# pg_tune.sh — Auto-tune PostgreSQL dalam Docker container
# Di-run via docker-entrypoint-initdb.d
#
set -e

POSTGRESQL_CONF="/var/lib/postgresql/data/postgresql.conf"
TUNING_FILE="/etc/postgresql/tuning.conf"

if [ -n "$POSTGRESQL_CONF" ] && [ -f "$TUNING_FILE" ]; then
  echo "[PostgreSQL Tuning] Applying tuning config..."
  cat "$TUNING_FILE" >> "$POSTGRESQL_CONF"
  echo "[PostgreSQL Tuning] Applied! Shared buffers & memory settings updated."
else
  echo "[PostgreSQL Tuning] Config file not found, using defaults."
fi
