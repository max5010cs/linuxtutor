#!/usr/bin/env bash
# Lesson 1 - Absolute Basics (Improved)

# Colors
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
RED='\033[1;31m'
CYAN='\033[1;36m'
RESET='\033[0m'

echo -e "${CYAN}Welcome to Lesson 1: Linux Basics${RESET}"
echo
echo "In this lesson, you'll learn these basic commands:"
echo -e "  ${YELLOW}whoami${RESET}         - Show your username"
echo -e "  ${YELLOW}sudo apt update${RESET} - (Simulated) Update package list"
echo -e "  ${YELLOW}touch <filename>${RESET} - Create an empty file"
echo -e "  ${YELLOW}ls${RESET}              - List files in current directory"
echo -e "  ${YELLOW}pwd${RESET}             - Show current directory path"
echo
echo -e "Type any command to try it out! Type ${YELLOW}/quit${RESET} to return to the main menu."
echo

while true; do
    read -rp "$(echo -e "${CYAN}Lesson1> ${RESET}")" input
    [ "$input" = "/quit" ] && break

    case "$input" in
        whoami)
            whoami
            echo -e "${GREEN}✅ This shows the current logged-in user.${RESET}"
            ;;
        "sudo apt update")
            echo -e "${GREEN}[sandbox] Pretending to update...${RESET}"
            echo -e "${GREEN}✅ This fetches the latest package info.${RESET}"
            ;;
        ls)
            ls
            echo -e "${GREEN}✅ Lists files/folders here.${RESET}"
            ;;
        pwd)
            pwd
            echo -e "${GREEN}✅ Shows where you are in the filesystem.${RESET}"
            ;;
        touch\ *)
            filename="${input#touch }"
            if [[ -z "$filename" || "$filename" = "touch" ]]; then
                echo -e "${YELLOW}Usage: touch <filename>${RESET}"
            else
                touch "$filename"
                echo -e "${GREEN}✅ File '$filename' created in the sandbox.${RESET}"
            fi
            ;;
        whoam)
            echo -e "${YELLOW}Did you mean 'whoami'?${RESET}"
            ;;
        "sudo apt updat")
            echo -e "${YELLOW}Did you mean 'sudo apt update'?${RESET}"
            ;;
        l)
            echo -e "${YELLOW}Did you mean 'ls'?${RESET}"
            ;;
        pw)
            echo -e "${YELLOW}Did you mean 'pwd'?${RESET}"
            ;;
        *)
            echo -e "${RED}[!] Unknown or unsupported command. Try one of the lesson commands above.${RESET}"
            ;;
    esac
done

echo -e "${CYAN}🎉 Lesson 1 complete!${RESET}"
