#!/usr/bin/env bash
# Lesson 2 - File Management (Improved)

# Colors
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
RED='\033[1;31m'
CYAN='\033[1;36m'
RESET='\033[0m'

echo -e "${CYAN}Welcome to Lesson 2: File Management${RESET}"
echo
echo "In this lesson, try these commands:"
echo -e "  ${YELLOW}mkdir <dirname>${RESET}                       - Make a new directory"
echo -e "  ${YELLOW}cd <dirname>${RESET}                          - Move into a directory"
echo -e "  ${YELLOW}touch <file1> <file2>${RESET}                 - Create multiple files"
echo -e "  ${YELLOW}mv <src> <dest>${RESET}                       - Move/rename a file"
echo -e "  ${YELLOW}cd ..${RESET}                                 - Go back to parent directory"
echo
echo -e "Type any command to try it out! Type ${YELLOW}/quit${RESET} to return to the main menu."
echo

while true; do
    read -rp "$(echo -e "${CYAN}Lesson2> ${RESET}")" input
    [ "$input" = "/quit" ] && break

    case "$input" in
        mkdir\ *)
            dirname="${input#mkdir }"
            if [[ -z "$dirname" || "$dirname" = "mkdir" ]]; then
                echo -e "${YELLOW}Usage: mkdir <dirname>${RESET}"
            else
                mkdir "$dirname" 2>/dev/null && \
                echo -e "${GREEN}✅ Directory '$dirname' created.${RESET}" || \
                echo -e "${RED}[!] Could not create directory '$dirname'.${RESET}"
            fi
            ;;
        cd\ ..)
            cd .. && echo -e "${GREEN}✅ Back to parent directory.${RESET}"
            ;;
        cd\ *)
            dirname="${input#cd }"
            if [[ -z "$dirname" || "$dirname" = "cd" ]]; then
                echo -e "${YELLOW}Usage: cd <dirname>${RESET}"
            else
                cd "$dirname" 2>/dev/null && \
                echo -e "${GREEN}✅ Now inside '$dirname'.${RESET}" || \
                echo -e "${RED}[!] Could not enter directory '$dirname'.${RESET}"
            fi
            ;;
        touch\ *)
            files="${input#touch }"
            if [[ -z "$files" || "$files" = "touch" ]]; then
                echo -e "${YELLOW}Usage: touch <file1> <file2> ...${RESET}"
            else
                touch $files 2>/dev/null && \
                echo -e "${GREEN}✅ Created: $files${RESET}" || \
                echo -e "${RED}[!] Could not create files: $files${RESET}"
            fi
            ;;
        mv\ *)
            args="${input#mv }"
            set -- $args
            if [[ $# -ne 2 ]]; then
                echo -e "${YELLOW}Usage: mv <src> <dest>${RESET}"
            else
                mv "$1" "$2" 2>/dev/null && \
                echo -e "${GREEN}✅ Moved '$1' to '$2'.${RESET}" || \
                echo -e "${RED}[!] Could not move '$1' to '$2'.${RESET}"
            fi
            ;;
        mkdi*)
            echo -e "${YELLOW}Did you mean 'mkdir'?${RESET}"
            ;;
        touc*)
            echo -e "${YELLOW}Did you mean 'touch'?${RESET}"
            ;;
        m*)
            echo -e "${YELLOW}Did you mean 'mv'?${RESET}"
            ;;
        *)
            echo -e "${RED}[!] Unknown or unsupported command. Try one of the lesson commands above.${RESET}"
            ;;
    esac
done

echo -e "${CYAN}🎉 Lesson 2 complete!${RESET}"
