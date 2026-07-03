#!/usr/bin/env bash
# Boot the HamsterOS image headless in QEMU, capture a screenshot, and quit.
# Usage: scripts/screenshot.sh [image] [out.png] [boot-wait-seconds]
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
IMG="${1:-$ROOT/build/hamsteros.img}"
OUT="${2:-$ROOT/build/hamsteros.png}"
WAIT="${3:-4}"
PPM="${OUT%.png}.ppm"
MON="$(mktemp -u /tmp/hamsteros-mon.XXXXXX).sock"

# Launch QEMU with the monitor on a unix socket, no display.
qemu-system-i386 -drive file="$IMG",format=raw,if=floppy -boot a -display none \
  -monitor "unix:$MON,server,nowait" &
QPID=$!
trap 'kill "$QPID" 2>/dev/null || true; rm -f "$MON"' EXIT

# Wait for the monitor socket to appear.
for _ in $(seq 1 50); do [ -S "$MON" ] && break; sleep 0.1; done

# Let the OS boot and paint its screen.
sleep "$WAIT"

# Drive the monitor: dump the framebuffer, then quit.
{ printf 'screendump %s\n' "$PPM"; sleep 1; printf 'quit\n'; sleep 0.3; } \
  | nc -U "$MON" >/dev/null 2>&1 || \
  { printf 'screendump %s\nquit\n' "$PPM" | socat - "UNIX-CONNECT:$MON" >/dev/null 2>&1; }

wait "$QPID" 2>/dev/null || true

# Convert PPM -> PNG if possible (sips is built into macOS).
if [ -f "$PPM" ]; then
  sips -s format png "$PPM" --out "$OUT" >/dev/null 2>&1 && rm -f "$PPM" \
    && echo "Screenshot: $OUT" || echo "Screenshot (ppm): $PPM"
else
  echo "ERROR: no framebuffer captured" >&2
  exit 1
fi
