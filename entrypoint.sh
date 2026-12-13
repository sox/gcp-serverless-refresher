#!/bin/bash
set -e

APP_PORT=${PORT:-8000}

cd /app/

# gunicorn is resolved via PATH (/opt/venv/bin:$PATH)
exec gunicorn \
    -k uvicorn.workers.UvicornWorker \
    main:app \
    --bind "0.0.0.0:${APP_PORT}" \
    --workers 1 \
    --threads 8 \
    --timeout 0 \
    --access-logfile - \
    --error-logfile -