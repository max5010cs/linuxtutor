#!/usr/bin/env bash
# LinuxTutor Entry Point - Global CLI

# --- 1. Resolve script's real directory (support symlinks) ---
SOURCE="${BASH_SOURCE[0]}"
while [ -h "$SOURCE" ]; do
    DIR="$( cd -P "$( dirname "$SOURCE" )" >/dev/null 2>&1 && pwd )"
    SOURCE="$(readlink "$SOURCE")"
    [[ $SOURCE != /* ]] && SOURCE="$DIR/$SOURCE"
done
SCRIPT_DIR="$( cd -P "$( dirname "$SOURCE" )" >/dev/null 2>&1 && pwd )"

cd "$SCRIPT_DIR" || {
    echo "[!] Could not find LinuxTutor directory."
    exit 1
}

# --- 2. Check for proot dependency ---
if ! command -v proot >/dev/null 2>&1; then
    echo "[!] 'proot' is required but not installed."
    echo "    Install it with: sudo apt install proot"
    exit 1
fi

# --- 3. Make all scripts executable ---
find "$SCRIPT_DIR/core" "$SCRIPT_DIR/lessons" -type f -name "*.sh" -exec chmod +x {} \;

# --- 4. Setup sandbox variables ---
SANDBOX_DIR="/tmp/linuxtutor_sandbox_$$"
PROJECT_MOUNT="$SCRIPT_DIR"
USER_HOME_INSIDE="/home/$USER"

# --- 5. Cleanup function ---
cleanup() {
    if [ -d "$SANDBOX_DIR" ]; then
        rm -rf "$SANDBOX_DIR"
        echo "✅ Sandbox removed."
    fi
}
trap cleanup EXIT INT TERM

# --- 6. Prepare sandbox HOME ---
mkdir -p "$SANDBOX_DIR"
chmod 700 "$SANDBOX_DIR"

# --- 7. Startup instructions ---
clear
cat <<EOF
[LinuxTutor] Starting safe sandbox environment...

✅ Your HOME directory is now isolated in: $SANDBOX_DIR
📂 Lessons and core files are available inside the sandbox at: $PROJECT_MOUNT
💡 Any files you create here are temporary and will be deleted on exit.
🔒 All commands and lessons run inside the sandbox. Your real system is safe.
🔙 Type '/quit' inside a lesson to return to menu.
❌ Type 'exit' in main menu to close LinuxTutor.

EOF

# --- 8. Start proot sandbox ---
proot -b "$SANDBOX_DIR":"$USER_HOME_INSIDE" -b "$PROJECT_MOUNT":"$PROJECT_MOUNT" -w "$PROJECT_MOUNT" /bin/bash --norc --noprofile -c "
    export HOME='$USER_HOME_INSIDE'
    cd '$PROJECT_MOUNT'
    bash core/tutor_core.sh
"
# Cleanup will run via trap
