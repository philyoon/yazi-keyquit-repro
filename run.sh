#!/usr/bin/env bash
# Starts Yazi in a detached tmux session with only the two plugins in cfg/, presses q,
# and prints whether saver's key-quit handler ran. Needs tmux.
#
#   ./run.sh [path/to/yazi] [runs]
set -u
R=$(cd "$(dirname "$0")" && pwd)
B=${1:-yazi}
N=${2:-5}
for _ in $(seq 1 "$N"); do
	T=$(mktemp -d /tmp/kq.XXXX)
	S=kq$$
	tmux -L "$S" new-session -d -s r -x 120 -y 30 \
		"cd '$T' && SAVER_LOG='$T/log' TMPDIR='$T/' YAZI_CONFIG_HOME='$R/cfg' '$B'"
	sleep 2
	tmux -L "$S" send-keys -t r q
	for _ in $(seq 1 50); do
		tmux -L "$S" has-session -t r 2>/dev/null || break
		# locker's job is an ongoing task when it quits, so Yazi may ask first.
		tmux -L "$S" capture-pane -p -t r | grep -q "\[Y\]es" && tmux -L "$S" send-keys -t r y
		sleep 0.2
	done
	if tmux -L "$S" has-session -t r 2>/dev/null; then quit=no; else quit=yes; fi
	if [ -s "$T/log" ]; then saver=ran; else saver=skipped; fi
	echo "quit=$quit saver=$saver"
	tmux -L "$S" kill-server 2>/dev/null
	rm -rf "$T"
done
