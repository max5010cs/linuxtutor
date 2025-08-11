#!/usr/bin/env bash
# LinuxTutor Core Menu

# Robustly resolve script directory (works inside proot sandbox)
SOURCE="${BASH_SOURCE[0]}"
while [ -h "$SOURCE" ]; do
    DIR="$( cd -P "$( dirname "$SOURCE" )" >/dev/null 2>&1 && pwd )"
    SOURCE="$(readlink "$SOURCE")"
    [[ $SOURCE != /* ]] && SOURCE="$DIR/$SOURCE"
done
SCRIPT_DIR="$( cd -P "$( dirname "$SOURCE" )" >/dev/null 2>&1 && pwd )"
LESSONS_DIR="$SCRIPT_DIR/../lessons"

# Function: show ASCII intro
show_intro() {
    clear
    cat <<'EOF'
 _      _                   _____         _             
| |    (_)                 |_   _|       | |            
| |     _ _ __  _   ___  __  | | ___  ___| |_ ___  _ __ 
| |    | | '_ \| | | \ \/ /  | |/ _ \/ __| __/ _ \| '__|
| |____| | | | | |_| |>  <   | |  __/\__ \ || (_) | |   
\_____/|_|_| |_|\__,_/_/\_\  \_/\___||___/\__\___/|_|   

Welcome to LinuxTutor — your safe Linux learning lab.
Type 'help' for available commands.
EOF
}

# Function: list available lessons
list_lessons() {
    echo "Available Lessons:"
    local count=1
    for lesson in "$LESSONS_DIR"/*.sh; do
        [ -e "$lesson" ] || continue
        # Extract lesson number and title from filename and first comment line
        local name title
        name=$(basename "$lesson" .sh)
        title=$(grep -m1 '^# Lesson' "$lesson" | sed 's/^# Lesson \([0-9]*\) - \(.*\)$/Lesson \1: \2/')
        if [ -z "$title" ]; then
            title="Lesson $count: $name"
        fi
        echo "  $count) $title"
        ((count++))
    done
}

# Function: show help
show_help() {
    echo "Commands:"
    echo "  list        - Show available lessons"
    echo "  lesson N    - Start lesson number N"
    echo "  about       - About the creator"
    echo "  exit        - Quit LinuxTutor"
    echo
    echo "Inside lessons:"
    echo "  /quit       - Return to main menu"
}

# Function: about
show_about() {
    echo "LinuxTutor created by Max — making Linux learning fun and safe."
    echo "GitHub: https://github.com/YOURNAME"
    echo "This tool runs entirely in a sandbox so your real system stays safe."
}

# Function: start lesson
start_lesson() {
    local num="$1"
    local lesson_file
    lesson_file=$(ls "$LESSONS_DIR"/*.sh | sed -n "${num}p")

    if [ -z "$lesson_file" ]; then
        echo "[!] Lesson $num not found."
        return
    fi

    bash "$lesson_file"
}

# Main menu loop
show_intro
while true; do
    echo
    read -rp "LinuxTutor> " cmd args
    case "$cmd" in
        list) list_lessons ;;
        lesson) start_lesson "$args" ;;
        about) show_about ;;
        help) show_help ;;
        exit) break ;;
        *) echo "[!] Unknown command. Type 'help'." ;;
    esac
done
