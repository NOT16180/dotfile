#!/usr/bin/python
import json
import signal
import subprocess
import sys


CONFIG = "/home/not/.config/waybar/cava.conf"
LEVELS = ("▁", "▂", "▃", "▄", "▅", "▆", "▇", "█")
IDLE_BARS = LEVELS[0] * 12
process = None


def stop(_signum, _frame):
    if process and process.poll() is None:
        process.terminate()
    raise SystemExit(0)


signal.signal(signal.SIGTERM, stop)
signal.signal(signal.SIGINT, stop)

try:
    # Keep the module visible with a stable width while Cava connects.
    print(json.dumps({"text": IDLE_BARS}, ensure_ascii=False), flush=True)
    last_bars = IDLE_BARS
    process = subprocess.Popen(
        ["cava", "-p", CONFIG],
        stdout=subprocess.PIPE,
        stderr=subprocess.DEVNULL,
        text=True,
        bufsize=1,
    )
    for frame in process.stdout:
        values = frame.strip().split(";")
        try:
            bars = "".join(LEVELS[max(0, min(7, int(value)))] for value in values if value)
        except ValueError:
            continue
        if bars and bars != last_bars:
            print(json.dumps({"text": bars}, ensure_ascii=False), flush=True)
            last_bars = bars
except BrokenPipeError:
    pass
finally:
    if process and process.poll() is None:
        process.terminate()
        try:
            process.wait(timeout=1)
        except subprocess.TimeoutExpired:
            process.kill()
