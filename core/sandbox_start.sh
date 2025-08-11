#!/usr/bin/env bash

SANDBOX_BASE="/tmp/linuxtutor_sandbox"
RUN_ID=$(date +%s)   # unique folder for this run
SANDBOX_DIR="$SANDBOX_BASE/$RUN_ID"

if ! command -v proot >/dev/null 2>&1; then
    echo "[!] proot is not installed. Install it with:"
    echo "    sudo apt install proot"
    exit 1
fi

# Prepare fresh sandbox
mkdir -p "$SANDBOX_DIR/home/$USER"
mkdir -p "$SANDBOX_DIR/tmp"
chmod -R 700 "$SANDBOX_DIR"

clear
echo "[LinuxTutor] Starting safe sandbox environment..."
echo
echo "✅ Sandbox session: $RUN_ID"
echo "📂 Location: $SANDBOX_DIR"
echo "💡 Any changes here will be deleted after you exit."
echo "🔙 Type '/quit' inside a lesson to return to menu."
echo "❌ Type 'exit' in main menu to close LinuxTutor."

# Run bash in isolated root filesystem
proot \
    -R "$SANDBOX_DIR" \
    -b /usr \
    -b /bin \
    -b /lib \
    -b /lib64 \
    -b /etc \
    /bin/bash --norc --noprofile
