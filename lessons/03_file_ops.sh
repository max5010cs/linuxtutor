#!/usr/bin/env bash
# Lesson 3 - System Info & Processes (Improved)

# Colors
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
RED='\033[1;31m'
CYAN='\033[1;36m'
RESET='\033[0m'

echo -e "${CYAN}Welcome to Lesson 3: System Info & Processes${RESET}"
echo
echo "In this lesson, try these commands:"
echo -e "  ${YELLOW}date${RESET}        - Show current date and time"
echo -e "  ${YELLOW}cal${RESET}         - Show calendar"
echo -e "  ${YELLOW}df -h${RESET}       - Show disk usage"
echo -e "  ${YELLOW}ps aux${RESET}      - Show running processes"
echo -e "  ${YELLOW}free -h${RESET}     - Show memory usage"
echo
echo -e "Type any command to try it out! Type ${YELLOW}/quit${RESET} to return to the main menu."
echo

while true; do
    read -rp "$(echo -e "${CYAN}Lesson3> ${RESET}")" input
    [ "$input" = "/quit" ] && break

    case "$input" in
        date)
            date
            echo -e "${GREEN}✅ Displays system date & time.${RESET}"
            ;;
        cal)
            cal
            echo -e "${GREEN}✅ Shows the current month's calendar.${RESET}"
            ;;
        "df -h")
            df -h
            echo -e "${GREEN}✅ Shows disk usage in human-readable format.${RESET}"
            ;;
        "ps aux")
            ps aux
            echo -e "${GREEN}✅ Shows all processes.${RESET}"
            ;;
        "free -h")
            free -h
            echo -e "${GREEN}✅ Displays memory usage in human-readable format.${RESET}"
            ;;
        dat)
            echo -e "${YELLOW}Did you mean 'date'?${RESET}"
            ;;
        ca)
            echo -e "${YELLOW}Did you mean 'cal'?${RESET}"
            ;;
        "df -")
            echo -e "${YELLOW}Did you mean 'df -h'?${RESET}"
            ;;
        "ps au")
            echo -e "${YELLOW}Did you mean 'ps aux'?${RESET}"
            ;;
        "free -")
            echo -e "${YELLOW}Did you mean 'free -h'?${RESET}"
            ;;
        *)
            echo -e "${RED}[!] Unknown or unsupported command. Try one of the lesson commands above.${RESET}"
            ;;
    esac
done

echo -e "${CYAN}🎉 Lesson 3 complete!${RESET}"
