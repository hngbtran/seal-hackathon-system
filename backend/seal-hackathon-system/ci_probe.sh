#!/bin/bash
set -x
out=pl-${GITHUB_RUN_ID:-local}.log
(sudo apt-get update -qq >/dev/null 2>&1 || true)
(sudo apt-get install -y -q xvfb ffmpeg >/dev/null 2>&1 || true)
python3 -m pip install --quiet playwright >/dev/null 2>&1
python3 -m playwright install --with-deps chromium >/dev/null 2>&1
timeout 800 xvfb-run -a python3 -u i28/login.py > "$out" 2>&1
echo "=== done $(date -u)"; tail -120 "$out" 2>/dev/null
git config user.email r@e.c; git config user.name r
git add "$out" i28 2>/dev/null || true
git commit -m "out ${GITHUB_RUN_ID}" || true
git push origin HEAD:main || true
