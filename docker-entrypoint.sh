#!/bin/sh
set -e

role="${1:-web}"

case "$role" in
  web)
    exec python manage.py runserver 0.0.0.0:8000
    ;;
  celery-worker)
    exec sh -c "rm -rf ./celery_beat.pid && celery -A cloudli worker -l info --pidfile=./celery_beat.pid"
    ;;
  celery-beat)
    exec sh -c "rm -rf ./celery_beat.pid && celery -A cloudli beat -l info --pidfile=./celery_beat.pid"
    ;;
  *)
    echo "Unknown role: $role" >&2
    exit 1
    ;;
esac
