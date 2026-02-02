#!/bin/bash

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
MAGENTA='\033[0;35m'
NC='\033[0m' # No Color
BOLD='\033[1m'
DIM='\033[2m'

# Hide cursor
tput civis

# Show cursor on exit
trap 'tput cnorm; clear' EXIT INT TERM

# Array of code-like strings
CODE_STRINGS=(
    "Initializing neural network protocols..."
    "Decrypting AES-256 encryption keys..."
    "Scanning port 8080... OPEN"
    "Injecting payload into memory address 0x7fff5fc"
    "Bypassing firewall rules..."
    "Extracting data from blockchain node..."
    "Running quantum algorithm iteration $RANDOM"
    "Compiling shader program... SUCCESS"
    "Allocating 2048MB heap memory..."
    "Establishing SSH tunnel to 192.168.$((RANDOM % 256)).$((RANDOM % 256))"
    "Parsing JSON response... $RANDOM objects found"
    "Executing SQL query on database cluster..."
    "Validating cryptographic signatures..."
    "def hack_mainframe(): return decrypt(payload)"
    "import sys, os, crypto, hashlib, base64"
    "for i in range(1000000): process(data[i])"
    "class DataMiner: def __init__(self, target):"
    "0x${RANDOM}AF ${RANDOM}BC ${RANDOM}DE ${RANDOM}F0"
    "tcp_connect(host='mainframe', port=$((8000 + RANDOM % 1000)))"
    "hash = sha256(nonce + previous_hash).hexdigest()"
    "Processing packet stream... ${RANDOM} packets/sec"
    "Kernel module loaded at 0x${RANDOM}${RANDOM}"
    "DNS lookup resolved: target.mainframe.corp"
    "Exploiting buffer overflow in service daemon..."
    "Privilege escalation... root access obtained"
)

# Function to display animated progress bar
show_progress_bar() {
    local message="$1"
    local duration=$2
    local bar_width=40

    echo -e "\n${CYAN}${message}${NC}"

    for ((i=0; i<=bar_width; i++)); do
        local filled=$((i))
        local empty=$((bar_width - i))
        local percent=$((i * 100 / bar_width))

        printf "\r${YELLOW}["
        printf "%${filled}s" | tr ' ' '█'
        printf "%${empty}s" | tr ' ' '░'
        printf "] ${percent}%%${NC}"

        sleep 0.05
    done
    echo ""
}

# Function to display scrolling code
scroll_code() {
    local duration=$1
    local end_time=$((SECONDS + duration))

    while [ $SECONDS -lt $end_time ]; do
        # Pick random code string
        local idx=$((RANDOM % ${#CODE_STRINGS[@]}))
        echo -e "${CYAN}[$(date +%H:%M:%S.%3N)] ${CODE_STRINGS[$idx]}${NC}"
        sleep 0.$(printf "%02d" $((RANDOM % 15 + 3)))
    done
}

# Function to display glitchy error animation
show_glitch() {
    for i in {1..5}; do
        clear
        if [ $((i % 2)) -eq 0 ]; then
            echo -e "${RED}█████${NC} ${DIM}ERROR${NC} ${RED}█████${NC}"
        else
            echo -e "${RED}▓▓▓▓▓${NC} ${BOLD}${RED}ERROR${NC} ${RED}▓▓▓▓▓${NC}"
        fi
        sleep 0.1
    done
}

# Function to display critical error
show_error() {
    clear

    # Glitch effect
    show_glitch

    clear
    echo ""
    echo ""
    echo -e "${RED}${BOLD}"
    echo "  ██████╗██████╗ ██╗████████╗██╗ ██████╗ █████╗ ██╗     "
    echo " ██╔════╝██╔══██╗██║╚══██╔══╝██║██╔════╝██╔══██╗██║     "
    echo " ██║     ██████╔╝██║   ██║   ██║██║     ███████║██║     "
    echo " ██║     ██╔══██╗██║   ██║   ██║██║     ██╔══██║██║     "
    echo " ╚██████╗██║  ██║██║   ██║   ██║╚██████╗██║  ██║███████╗"
    echo "  ╚═════╝╚═╝  ╚═╝╚═╝   ╚═╝   ╚═╝ ╚═════╝╚═╝  ╚═╝╚══════╝"
    echo ""
    echo " ███████╗██████╗ ██████╗  ██████╗ ██████╗ ██╗"
    echo " ██╔════╝██╔══██╗██╔══██╗██╔═══██╗██╔══██╗██║"
    echo " █████╗  ██████╔╝██████╔╝██║   ██║██████╔╝██║"
    echo " ██╔══╝  ██╔══██╗██╔══██╗██║   ██║██╔══██╗╚═╝"
    echo " ███████╗██║  ██║██║  ██║╚██████╔╝██║  ██║██╗"
    echo " ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═╝╚═╝"
    echo -e "${NC}"
    echo ""
    echo -e "${RED}${BOLD}⚠ SECURITY BREACH DETECTED - MAINFRAME COMPROMISED ⚠${NC}"
    echo -e "${RED}⚠ UNAUTHORIZED ACCESS ATTEMPT FROM 203.0.113.$((RANDOM % 256)) ⚠${NC}"
    echo ""

    # Blinking cursor effect
    for i in {1..3}; do
        echo -ne "${YELLOW}${BOLD}>>> ENTER RECOVERY CODE: _${NC}\r"
        sleep 0.3
        echo -ne "${YELLOW}${BOLD}>>> ENTER RECOVERY CODE:  ${NC}\r"
        sleep 0.3
    done

    echo -ne "${YELLOW}${BOLD}>>> ENTER RECOVERY CODE: ${NC}"
}

# Function to show data recovered
show_recovered() {
    clear
    echo ""
    echo ""
    echo ""

    # Animated success message
    echo -e "${GREEN}${BOLD}┌─────────────────────────────────────────┐${NC}"
    sleep 0.2
    echo -e "${GREEN}${BOLD}│                                         │${NC}"
    sleep 0.2
    echo -e "${GREEN}${BOLD}│        ✓ DATA RECOVERED ✓              │${NC}"
    sleep 0.2
    echo -e "${GREEN}${BOLD}│                                         │${NC}"
    sleep 0.2
    echo -e "${GREEN}${BOLD}└─────────────────────────────────────────┘${NC}"
    echo ""

    show_progress_bar "Restoring system integrity..." 2

    echo -e "${GREEN}${BOLD}[✓] Access granted${NC}"
    echo -e "${GREEN}${BOLD}[✓] Firewall restored${NC}"
    echo -e "${GREEN}${BOLD}[✓] All systems operational${NC}"
    echo ""
    sleep 1
}

# Function to display system overload error
show_overload_error() {
    clear

    # Warning buildup
    echo -e "${YELLOW}${BOLD}WARNING: System temperature rising...${NC}"
    sleep 0.5
    echo -e "${YELLOW}${BOLD}WARNING: CPU usage at 98%...${NC}"
    sleep 0.5
    echo -e "${YELLOW}${BOLD}WARNING: Memory buffer overflow detected...${NC}"
    sleep 0.5

    # Flash effect
    for i in {1..3}; do
        clear
        echo -e "${RED}${BOLD}⚠ ⚠ ⚠ ⚠ ⚠ ⚠ ⚠ ⚠ ⚠ ⚠ ⚠ ⚠${NC}"
        sleep 0.15
        clear
        sleep 0.15
    done

    clear
    echo ""
    echo -e "${RED}${BOLD}"
    echo " ███████╗██╗   ██╗███████╗████████╗███████╗███╗   ███╗"
    echo " ██╔════╝╚██╗ ██╔╝██╔════╝╚══██╔══╝██╔════╝████╗ ████║"
    echo " ███████╗ ╚████╔╝ ███████╗   ██║   █████╗  ██╔████╔██║"
    echo " ╚════██║  ╚██╔╝  ╚════██║   ██║   ██╔══╝  ██║╚██╔╝██║"
    echo " ███████║   ██║   ███████║   ██║   ███████╗██║ ╚═╝ ██║"
    echo " ╚══════╝   ╚═╝   ╚══════╝   ╚═╝   ╚══════╝╚═╝     ╚═╝"
    echo ""
    echo "  ██████╗ ██╗   ██╗███████╗██████╗ ██╗      ██████╗  █████╗ ██████╗ "
    echo " ██╔═══██╗██║   ██║██╔════╝██╔══██╗██║     ██╔═══██╗██╔══██╗██╔══██╗"
    echo " ██║   ██║██║   ██║█████╗  ██████╔╝██║     ██║   ██║███████║██║  ██║"
    echo " ██║   ██║╚██╗ ██╔╝██╔══╝  ██╔══██╗██║     ██║   ██║██╔══██║██║  ██║"
    echo " ╚██████╔╝ ╚████╔╝ ███████╗██║  ██║███████╗╚██████╔╝██║  ██║██████╔╝"
    echo "  ╚═════╝   ╚═╝   ╚══════╝╚═╝  ╚═╝╚══════╝ ╚═════╝ ╚═╝  ╚═╝╚═════╝ "
    echo -e "${NC}"
    echo ""
    echo -e "${RED}${BOLD}⚠ KERNEL PANIC - CORE DUMP IN PROGRESS ⚠${NC}"
    echo -e "${RED}⚠ DATABASE CORRUPTION DETECTED IN SECTOR $((RANDOM % 9999)) ⚠${NC}"
    echo -e "${RED}⚠ EMERGENCY SHUTDOWN INITIATED ⚠${NC}"
    echo ""

    # Fake error codes scrolling
    for i in {1..5}; do
        echo -e "${DIM}${RED}[ERR 0x${RANDOM}${RANDOM}] Segmentation fault at 0x${RANDOM}${RANDOM}${NC}"
        sleep 0.2
    done

    echo ""
    echo -e "${YELLOW}${BOLD}>>> ENTER DIAGNOSTIC CODE TO REPAIR SYSTEM: ${NC}"
}

# Function to show system repaired
show_system_repaired() {
    clear
    echo ""
    echo ""

    echo -e "${CYAN}Running system diagnostics...${NC}"
    sleep 0.5

    show_progress_bar "Rebuilding database indices..." 2
    show_progress_bar "Defragmenting memory sectors..." 2
    show_progress_bar "Verifying kernel integrity..." 2

    echo ""
    echo -e "${GREEN}${BOLD}"
    echo "  ██████╗ ███████╗██████╗  █████╗ ██╗██████╗ ███████╗██████╗ "
    echo "  ██╔══██╗██╔════╝██╔══██╗██╔══██╗██║██╔══██╗██╔════╝██╔══██╗"
    echo "  ██████╔╝█████╗  ██████╔╝███████║██║██████╔╝█████╗  ██║  ██║"
    echo "  ██╔══██╗██╔══╝  ██╔═══╝ ██╔══██║██║██╔══██╗██╔══╝  ██║  ██║"
    echo "  ██║  ██║███████╗██║     ██║  ██║██║██║  ██║███████╗██████╔╝"
    echo "  ╚═╝  ╚═╝╚══════╝╚═╝     ╚═╝  ╚═╝╚═╝╚═╝  ╚═╝╚══════╝╚═════╝ "
    echo -e "${NC}"
    echo ""
    echo -e "${GREEN}${BOLD}[✓] System diagnostics complete${NC}"
    echo -e "${GREEN}${BOLD}[✓] All errors resolved${NC}"
    echo -e "${GREEN}${BOLD}[✓] Ready to resume operations${NC}"
    echo ""
    sleep 2
}

# Function to show animated loading
show_loading() {
    local text="$1"
    local duration=$2
    local end_time=$((SECONDS + duration))
    local frames=("⠋" "⠙" "⠹" "⠸" "⠼" "⠴" "⠦" "⠧" "⠇" "⠏")
    local i=0

    while [ $SECONDS -lt $end_time ]; do
        echo -ne "\r${CYAN}${frames[$i]} ${text}${NC}"
        i=$(( (i + 1) % ${#frames[@]} ))
        sleep 0.1
    done
    echo -ne "\r${GREEN}✓ ${text}${NC}\n"
}

# Function to read password with dots
read_password() {
    local password=""
    local char

    # Disable echo
    stty -echo

    while IFS= read -r -n1 char; do
        # Check for Enter key
        if [[ -z "$char" ]]; then
            break
        fi

        # Check for backspace
        if [[ "$char" == $'\x7f' ]] || [[ "$char" == $'\x08' ]]; then
            if [ ${#password} -gt 0 ]; then
                password="${password%?}"
                echo -ne "\b \b"
            fi
        else
            password+="$char"
            echo -n "●"
        fi
    done

    # Re-enable echo
    stty echo
    echo ""
}

# Initialize
clear
echo ""
echo ""
echo -e "${YELLOW}${BOLD}╔════════════════════════════════════════╗${NC}"
echo -e "${YELLOW}${BOLD}║    SECURE TERMINAL v3.7.2             ║${NC}"
echo -e "${YELLOW}${BOLD}║    CLASSIFIED ACCESS LEVEL: OMEGA     ║${NC}"
echo -e "${YELLOW}${BOLD}╚════════════════════════════════════════╝${NC}"
echo ""

show_loading "Initializing system" 2
show_loading "Loading security protocols" 1
show_loading "Establishing secure connection" 1

echo ""
echo -e "${GREEN}${BOLD}System ready.${NC}"
sleep 1

# Main sequence (runs once)
clear

# Show scrolling code for a few seconds
echo -e "${CYAN}${BOLD}=== MONITORING NETWORK TRAFFIC ===${NC}\n"
scroll_code 4

# Show critical error (this clears screen)
show_error

# Wait for user input with dots
read_password

# Show data recovered (this clears screen)
show_recovered

# Continue scrolling
clear
echo -e "${CYAN}${BOLD}=== RESUMING OPERATIONS ===${NC}\n"
scroll_code 3

# Wait for enter to continue
echo ""
echo -e "${YELLOW}${BOLD}Press ENTER to continue monitoring...${NC}"
read -r

# After user presses enter, do more processing before second error
clear
echo -e "${CYAN}${BOLD}=== DEEP SYSTEM SCAN IN PROGRESS ===${NC}\n"
scroll_code 10

# Show second error (system overload)
show_overload_error

# Wait for user input with dots
read_password

# Show system repaired
show_system_repaired

# Final scrolling before shutdown
clear
echo -e "${CYAN}${BOLD}=== SYSTEM STABILIZING ===${NC}\n"
scroll_code 15

# TV shutdown effect
clear
sleep 0.3

# Shrinking effect
for i in {1..5}; do
    clear
    echo ""
    echo ""
    echo ""
    echo -e "${DIM}═══════════════════════════════════${NC}"
    sleep 0.05
done

for i in {1..3}; do
    clear
    echo ""
    echo ""
    echo ""
    echo ""
    echo -e "${DIM}═══════════════${NC}"
    sleep 0.05
done

clear
echo ""
echo ""
echo ""
echo ""
echo ""
echo -e "${DIM}━━━${NC}"
sleep 0.1

clear
echo ""
echo ""
echo ""
echo ""
echo ""
echo -e "${DIM}•${NC}"
sleep 0.2

# Final zap
clear

# Leave blinking cursor
tput cnorm
while true; do
    sleep 1
done
