#!/usr/bin/env bash
set -e

echo ">>> Stopping & removing MySQL + phpMyAdmin..."
docker compose down -v

echo ">>> Rebuilding MySQL + phpMyAdmin..."
docker compose up -d --build

echo ">>> Done! Containers reset."
