#!/usr/bin/env bash
set -euo pipefail

BLUE='\033[0;34m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PYTHON_FILE="$SCRIPT_DIR/hunter.py"

say() { printf "%b\n" "$1"; }

header() {
    clear || true
    say "${BLUE}============================================${NC}"
    say "${YELLOW}       HUNTER FRAMEWORK - Remote ADB${NC}"
    say "${YELLOW}              Modified by kevinsrm${NC}"
    say "${BLUE}============================================${NC}"
    printf '\n'
}

if [[ ! -f "$PYTHON_FILE" ]]; then
    say "${RED}[!] hunter.py was not found beside setup.sh.${NC}"
    exit 1
fi

if ! command -v apt-get >/dev/null 2>&1; then
    say "${RED}[!] This installer currently supports Ubuntu/Debian (apt).${NC}"
    say "${YELLOW}Install Python 3, ADB and python3-tqdm manually on other systems.${NC}"
    exit 1
fi

if [[ "$EUID" -eq 0 ]]; then
    SUDO=""
elif command -v sudo >/dev/null 2>&1; then
    SUDO="sudo"
else
    say "${RED}[!] Run as root or install sudo first.${NC}"
    exit 1
fi

header
say "${YELLOW}[*] Installing core dependencies (Python 3, ADB and tqdm)...${NC}"
$SUDO apt-get update
$SUDO apt-get install -y python3 adb python3-tqdm

say "${YELLOW}[*] Installing Hunter Framework command...${NC}"
chmod +x "$PYTHON_FILE"
$SUDO ln -sf "$PYTHON_FILE" /usr/local/bin/hunter

say "${GREEN}[+] Installation complete.${NC}"
say "${GREEN}[+] Run the program with: hunter${NC}"
printf '\n'
say "${YELLOW}Optional: install FFmpeg/FFplay and configure Termux:X11 only if you plan to use screen mirroring (option 17).${NC}"
