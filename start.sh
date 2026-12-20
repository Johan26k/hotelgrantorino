#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MEDIA_ROOT="${MEDIA_ROOT:?Set MEDIA_ROOT to the Render persistent disk mount path, e.g. /var/data}"
export MEDIA_ROOT

mkdir -p "$MEDIA_ROOT"

if [ -d "$PROJECT_DIR/media" ] && [ "$PROJECT_DIR/media" != "$MEDIA_ROOT" ]; then
    cp -Rn "$PROJECT_DIR/media/." "$MEDIA_ROOT/"
fi

cd "$PROJECT_DIR"
exec python -m gunicorn hotelrealcaribe.asgi:application \
    -k uvicorn.workers.UvicornWorker \
    --bind "0.0.0.0:${PORT:-8000}"
