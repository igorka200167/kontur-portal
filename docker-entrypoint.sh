#!/bin/sh
set -e
DB="/app/runtime/portal.sqlite3"
if [ ! -f "$DB" ]; then
    if [ -z "$CONTOUR_PASSWORD" ]; then
        echo "CONTOUR_PASSWORD environment variable is required for first run" >&2
        exit 1
    fi
    python -c "
import os, sys
sys.path.insert(0, '/app')
from server import initialize
from pathlib import Path
initialize(Path('/app/runtime/portal.sqlite3'), os.environ['CONTOUR_PASSWORD'])
print('Database initialized')
"
fi
exec python server.py --port "${PORT:-8790}"
