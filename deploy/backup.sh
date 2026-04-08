#!/bin/sh
set -e

DATE=$(date +"%Y-%m-%d_%H-%M-%S")
FILE="/backups/${POSTGRES_DB}_${DATE}.dump"

pg_dump \
  -h postgres \
  -U "${POSTGRES_USER}" \
  -d "${POSTGRES_DB}" \
  -F c \
  -f "${FILE}"

find /backups -type f -name "*.dump" -mtime +7 -delete