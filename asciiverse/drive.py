#!/usr/bin/env python3
"""Plays Picket Duty as captain in a tmux pane, for the catalog preview.

  python3 -I asciiverse/drive.py SOCKET SESSION

Types the orders like a person, lets the officers answer, and runs the clock
until the mission ends.
"""
import subprocess
import sys
import time

SOCKET, SESSION = sys.argv[1:3]


def tmux(*args):
    return subprocess.run(["tmux", "-L", SOCKET, *args], capture_output=True, text=True).stdout


def order(line, pause):
    for c in line:
        tmux("send-keys", "-t", SESSION, "-H", f"{ord(c):x}")  # tmux keeps a plain ;
        time.sleep(0.035)
    time.sleep(0.25)
    tmux("send-keys", "-t", SESSION, "Enter")
    time.sleep(pause)


def main():
    time.sleep(5)  # the briefing types itself out
    order("", 1)
    order("sens | ew find", 2)
    order("x", 4)
    order("x", 3)
    order("@tac roe free; sens | tac | helm attack", 2.5)
    for _ in range(14):
        order("x", 2.6)
        if "MISSION END" in tmux("capture-pane", "-p", "-t", SESSION):
            break
    time.sleep(6)


main()
