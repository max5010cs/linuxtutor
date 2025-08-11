#!/usr/bin/env bash

SANDBOX_BASE="/tmp/linuxtutor_sandbox"

if [ -d "$SANDBOX_BASE" ]; then
    echo "[LinuxTutor] Cleaning up all sandboxes..."
    rm -rf "$SANDBOX_BASE"
    echo "✅ All sandboxes removed."
else
    echo "[LinuxTutor] No sandbox found."
fi
