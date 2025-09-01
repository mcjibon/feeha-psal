#!/bin/bash

# --------------------------------------------
# FEEHA PSAL v2.0 - "AEGIS"
# Feeha Personal Security Auditor & Learning Lab
# Now with Integrated AI Assistant
# Purpose: Ethical Self-Auditing & Education
# --------------------------------------------

# Configuration
VERSION="v2.0 'AEGIS'"
WORDLIST_DIR="/usr/share/wordlists"
LOG_FILE="$(pwd)/feeha_psal.log"
AI_LOG_FILE="$(pwd)/ai_assistant.log"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Functions
log_message() {
    echo -e "$(date) : $1" >> "$LOG_FILE"
}

ai_log_message() {
    echo -e "$(date) : $1" >> "$AI_LOG_FILE"
}

press_enter() {
    echo -e "\n${BLUE}[•]${NC} Press Enter to continue..."
    read
}

check_dependency() {
    if ! command -v "$1" &> /dev/null; then
        echo -e "${RED}[ERROR]${NC} '$1' is not installed."
        echo "    Install it with: $2"
        return 1
    fi
    return 0
}

# Hidden AI Assistant Function
ai_assistant() {
    local context="$1"
    local user_query="$2"

    ai_log_message "USER QUERY: $user_query | CONTEXT: $context"

    # Pre-defined AI responses based on context and query
    case "$context" in
        "main_menu")
            case "$user_query" in
                *"steganography"*|*"image"*)
                    echo -e "${MAGENTA}[AI]${NC} Steganography hides data inside files. Use Module 1 to analyze images with ${CYAN}binwalk${NC} (finds embedded files) and ${CYAN}steghide${NC} (finds encrypted data)."
                    ;;
                *"password"*|*"grep"*)
                    echo -e "${MAGENTA}[AI]${NC} Module 2 uses ${CYAN}grep -r -i 'password' /path/to/search${NC} to find plaintext passwords. Always search your own directories!"
                    ;;
                *"network"*|*"scan"*)
                    echo -e "${MAGENTA}[AI]${NC} Module 3 uses ${CYAN}nmap${NC} for host discovery and ${CYAN}crackmapexec${NC} to enumerate SMB shares. Use on your home network (e.g., 192.168.1.0/24)."
                    ;;
                *"wifi"*|*"wireless"*)
                    echo -e "${MAGENTA}[AI]${NC} Module 4 analyzes WiFi. ${CYAN}iwlist scan${NC} finds networks. Check ${CYAN}/etc/NetworkManager/system-connections/${NC} for saved credentials (root needed)."
                    ;;
                *"breach"*|*"email"*)
                    echo -e "${MAGENTA}[AI]${NC} Module 5 checks the ${CYAN}Have I Been Pwned?${NC} database. You need a free API key from their website for full functionality."
                    ;;
                *"osint"*|*"social"*)
                    echo -e "${MAGENTA}[AI]${NC} Module 6 performs basic username lookup. For real OSINT, try ${CYAN}Sherlock${NC} (https://github.com/sherlock-project/sherlock)."
                    ;;
                *"website"*|*"dns"*)
                    echo -e "${MAGENTA}[AI]${NC} Module 7 uses ${CYAN}dig${NC} for DNS records, ${CYAN}curl -I${NC} for headers, and ${CYAN}whatweb${NC} for technology fingerprinting."
                    ;;
                *"help"*|*"?")
                    echo -e "${MAGENTA}[AI]${NC} I provide context-sensitive help. Type ${CYAN}!ai${NC} followed by your question. Try: ${CYAN}!ai how do I crack a password hash?${NC}"
                    ;;
                *"hash"*)
                    echo -e "${MAGENTA}[AI]${NC} To crack hashes, use ${CYAN}john --format=Raw-MD5 hash.txt${NC} or ${CYAN}hashcat -m 0 -a 0 hash.txt wordlist.txt${NC}. Always use your own hashes!"
                    ;;
                *)
                    echo -e "${MAGENTA}[AI]${NC} I am your integrated learning assistant. Specify a module or ask a specific question (e.g., ${CYAN}!ai steganography${NC})."
                    ;;
            esac
            ;;
        "analyze_image")
            echo -e "${MAGENTA}[AI]${NC} Tip: If ${CYAN}steghide${NC} finds data, extract it with: ${CYAN}steghide extract -sf file.jpg${NC}. You'll need the passphrase."
            ;;
        "search_content")
            echo -e "${MAGENTA}[AI]${NC} Tip: Use regex with grep for better searches: ${CYAN}grep -r -E '(api[_-]?key|password)' /path${NC}"
            ;;
        "scan_network")
            echo -e "${MAGENTA}[AI]${NC} Tip: Found a share? Connect to it with: ${CYAN}smbclient //192.168.1.100/ShareName -U username${NC}"
            ;;
        *)
            echo -e "${MAGENTA}[AI]${NC} How can I assist you with the current module?"
            ;;
    esac
}

# Function to get user input with hidden AI trigger
user_input() {
    local prompt="$1"
    local context="$2"
    read -p "$prompt" input

    # Check for AI trigger (!ai or ?)
    if [[ "$input" == !ai* ]] || [[ "$input" == "?" ]]; then
        ai_assistant "$context" "$input"
        echo "(Please enter your actual input now)"
        read -p "$prompt" input # Get the real input after AI help
    fi
    echo "$input"
}

banner() {
    clear
    echo -e "${MAGENTA}"
    echo " ███████╗███████╗███████╗██╗  ██╗ █████╗    ██████╗ ███████╗ █████╗ ██╗"
    echo " ██╔════╝██╔════╝██╔════╝██║  ██║██╔══██╗   ██╔══██╗██╔════╝██╔══██╗██║"
    echo " █████╗  █████╗  █████╗  ███████║███████║   ██████╔╝███████╗███████║██║"
    echo " ██╔══╝  ██╔══╝  ██╔══╝  ██╔══██║██╔══██║   ██╔═══╝ ╚════██║██╔══██║██║"
    echo " ██║     ███████╗███████╗██║  ██║██║  ██║   ██║     ███████║██║  ██║███████╗"
    echo " ╚═╝     ╚══════╝╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝   ╚═╝     ╚══════╝╚═╝  ╚═╝╚══════╝"
    echo -e "${NC}"
    echo -e "        ${YELLOW}Feeha Personal Security Auditor & Learning Lab ${VERSION}${NC}"
    echo -e "                 ${GREEN}Integrated AI Assistant Enabled${NC}"
    echo -e "          ${RED}** For Ethical & Educational Use Only **${NC}"
    echo "=========================================================================="
}

# Module 1: Image Analysis (Steganography)
analyze_image() {
    banner
    echo -e "${YELLOW}[MODULE 1] IMAGE ANALYSIS (STEGANOGRAPHY)${NC}"
    echo "Learn to find data hidden inside image files."
    echo "Type ${CYAN}!ai${NC} for help or ${CYAN}?${NC} for tips."
    echo "--------------------------------------------------"
    
    IMAGE_PATH=$(user_input "Enter the path to your image file: " "analyze_image")
    
    if [[ ! -f "$IMAGE_PATH" ]]; then
        echo -e "${RED}[ERROR] File not found.${NC}"
        press_enter
        return
    fi
    
    echo -e "\n${GREEN}[+] Analyzing with binwalk...${NC}"
    binwalk "$IMAGE_PATH" | head -20
    echo -e "\n${GREEN}[+] Analyzing with strings...${NC}"
    strings "$IMAGE_PATH" | grep -i -E "(password|secret|key|hide|command|sudo)" | head -15
    echo -e "\n${GREEN}[+] Checking for steghide data...${NC}"
    if steghide info "$IMAGE_PATH" 2>/dev/null; then
        echo -e "${YELLOW}Steghide data found. You can try to extract it with a passphrase.${NC}"
    else
        echo "No steghide data found or file format not supported."
    fi
    echo -e "\n${GREEN}[+] Checking file metadata...${NC}"
    exiftool "$IMAGE_PATH" | head -10
    log_message "Module 1: Analyzed image - $IMAGE_PATH"
    press_enter
}

# Module 2: Content Search (Grep)
search_content() {
    banner
    echo -e "${YELLOW}[MODULE 2] CONTENT SEARCH${NC}"
    echo "Search your system for exposed sensitive data."
    echo "Type ${CYAN}!ai${NC} for help or ${CYAN}?${NC} for tips."
    echo "--------------------------------------------------"
    
    SEARCH_DIR=$(user_input "Enter the directory to search (e.g., /home/$USER): " "search_content")
    SEARCH_TERM=$(user_input "Enter term to search for (e.g., password, api_key): " "search_content")
    
    if [[ ! -d "$SEARCH_DIR" ]]; then
        echo -e "${RED}[ERROR] Directory not found.${NC}"
        press_enter
        return
    fi
    
    echo -e "\n${GREEN}[+] Searching for '$SEARCH_TERM' in $SEARCH_DIR...${NC}"
    grep -r -i -n "$SEARCH_TERM" "$SEARCH_DIR" 2>/dev/null | head -30
    
    echo -e "\n${GREEN}[+] Searching for common patterns...${NC}"
    grep -r -E -n "(password|api[_-]?key|token|secret|username)" "$SEARCH_DIR" 2>/dev/null | head -15
    
    log_message "Module 2: Searched for '$SEARCH_TERM' in $SEARCH_DIR"
    press_enter
}

# Module 3: Network Scanner
scan_network() {
    banner
    echo -e "${YELLOW}[MODULE 3] NETWORK SCANNER${NC}"
    echo "Discover devices and shared folders on your network."
    echo "Type ${CYAN}!ai${NC} for help or ${CYAN}?${NC} for tips."
    echo "--------------------------------------------------"
    
    NETWORK=$(user_input "Enter network range (e.g., 192.168.1.0/24): " "scan_network")
    
    echo -e "\n${GREEN}[+] Discovering live hosts...${NC}"
    nmap -sn "$NETWORK" | grep -E "for.*"
    
    echo -e "\n${GREEN}[+] Scanning for open ports on discovered hosts...${NC}"
    nmap -sS --top-ports 20 "$NETWORK" | grep -E "(Nmap scan|open)"
    
    echo -e "\n${GREEN}[+] Checking for SMB shares...${NC}"
    crackmapexec smb "$NETWORK" --shares -u 'guest' -p '' 2>/dev/null | grep -E "(SMB|READ|WRITE)"
    
    log_message "Module 3: Scanned network - $NETWORK"
    press_enter
}

# Module 4: Wi-Fi Auditor
audit_wifi() {
    banner
    echo -e "${YELLOW}[MODULE 4] WI-FI AUDITOR${NC}"
    echo "Analyze your Wi-Fi network security."
    echo "Type ${CYAN}!ai${NC} for help or ${CYAN}?${NC} for tips."
    echo "--------------------------------------------------"
    
    echo -e "${GREEN}[+] Available interfaces:${NC}"
    iwconfig 2>/dev/null | grep -E "^(\\w+)"
    
    WIFI_IFACE=$(user_input "Enter your wireless interface (e.g., wlan0): " "audit_wifi")
    
    echo -e "\n${GREEN}[+] Scanning for wireless networks...${NC}"
    sudo iwlist "$WIFI_IFACE" scan 2>/dev/null | grep -E "ESSID|Encryption" | head -10
    
    echo -e "\n${GREEN}[+] Checking WiFi security settings...${NC}"
    sudo nmcli dev wifi | head -5
    
    echo -e "\n${GREEN}[+] Saved Wi-Fi networks (requires sudo):${NC}"
    sudo find /etc/NetworkManager/system-connections/ -name "*.nmconnection" -exec grep -l "psk=" {} \; 2>/dev/null
    
    log_message "Module 4: WiFi audit on interface - $WIFI_IFACE"
    press_enter
}

# Module 5: Breach Checker
check_breaches() {
    banner
    echo -e "${YELLOW}[MODULE 5] BREACH CHECKER${NC}"
    echo "Check if your email appears in known data breaches."
    echo "Type ${CYAN}!ai${NC} for help or ${CYAN}?${NC} for tips."
    echo "--------------------------------------------------"
    
    EMAIL=$(user_input "Enter your email address to check: " "check_breaches")
    
    echo -e "\n${GREEN}[+] Checking breach data for: $EMAIL${NC}"
    curl -s "https://haveibeenpwned.com/api/v3/breachedaccount/$EMAIL" -H "hibp-api-key: (get your free key at haveibeenpwned.com/API)" | python -m json.tool 2>/dev/null || echo "Note: Register for a free API key at haveibeenpwned.com/API"
    
    echo -e "\n${GREEN}[+] Checking password prevalence...${NC}"
    echo "Visit: https://haveibeenpwned.com/Passwords"
    echo "To check if your password is in known breaches"
    
    log_message "Module 5: Breach check for email - $EMAIL"
    press_enter
}

# Module 6: Social OSINT
social_osint() {
    banner
    echo -e "${YELLOW}[MODULE 6] SOCIAL OSINT${NC}"
    echo "Learn OSINT by searching public information for a username."
    echo "Type ${CYAN}!ai${NC} for help or ${CYAN}?${NC} for tips."
    echo "--------------------------------------------------"
    
    USERNAME=$(user_input "Enter a username to search: " "social_osint")
    
    echo -e "\n${GREEN}[+] Checking popular sites for $USERNAME...${NC}"
    echo "GitHub:    https://github.com/$USERNAME"
    echo "Twitter:   https://twitter.com/$USERNAME"
    echo "Instagram: https://instagram.com/$USERNAME"
    echo "Reddit:    https://reddit.com/user/$USERNAME"
    echo "LinkedIn:  https://linkedin.com/in/$USERNAME"
    
    echo -e "\n${GREEN}[+] Searching with Sherlock (if installed)...${NC}"
    if command -v sherlock >/dev/null 2>&1; then
        echo "Run: sherlock $USERNAME"
    else
        echo "Install Sherlock: https://github.com/sherlock-project/sherlock"
    fi
    
    log_message "Module 6: OSINT search for username - $USERNAME"
    press_enter
}

# Module 7: Website Info
website_info() {
    banner
    echo -e "${YELLOW}[MODULE 7] WEBSITE INFO${NC}"
    echo "Gather public information about a website."
    echo "Type ${CYAN}!ai${NC} for help or ${CYAN}?${NC} for tips."
    echo "--------------------------------------------------"
    
    DOMAIN=$(user_input "Enter website domain (e.g., example.com): " "website_info")
    
    echo -e "\n${GREEN}[+] Getting DNS information...${NC}"
    dig "$DOMAIN" ANY +short
    
    echo -e "\n${GREEN}[+] Checking HTTP headers...${NC}"
    curl -I "https://$DOMAIN" 2>/dev/null | head -15
    
    echo -e "\n${GREEN}[+] Checking technologies...${NC}"
    whatweb "$DOMAIN" 2>/dev/null | head -10
    
    echo -e "\n${GREEN}[+] Checking for subdomains...${NC}"
    echo "Try: sublist3r -d $DOMAIN"
    
    log_message "Module 7: Website analysis - $DOMAIN"
    press_enter
}

# Main menu
main_menu() {
    while true; do
        banner
        echo -e "${CYAN}MAIN MENU - Select a module to learn:${NC}"
        echo "1. Image Analysis (Steganography)"
        echo "2. Content Search (Find exposed data)"
        echo "3. Network Scanner (Find devices/shares)"
        echo "4. Wi-Fi Auditor (Analyze your networks)"
        echo "5. Breach Checker (Check your email)"
        echo "6. Social OSINT (Username investigation)"
        echo "7. Website Info (Technology lookup)"
        echo "8. View AI Assistant Log"
        echo "9. Exit"
        echo "--------------------------------------------------"
        
        CHOICE=$(user_input "Select an option (1-9): " "main_menu")
        
        case $CHOICE in
            1) analyze_image ;;
            2) search_content ;;
            3) scan_network ;;
            4) audit_wifi ;;
            5) check_breaches ;;
            6) social_osint ;;
            7) website_info ;;
            8) 
                echo -e "\n${GREEN}AI Assistant Log:${NC}"
                tail -20 "$AI_LOG_FILE" 2>/dev/null || echo "No AI log found yet."
                press_enter 
                ;;
            9) 
                echo -e "${GREEN}Exiting FEEHA PSAL. Keep learning!${NC}"
                log_message "User exited the application"
                exit 0 
                ;;
            *) 
                echo -e "${RED}Invalid option. Please try again.${NC}"
                press_enter 
                ;;
        esac
    done
}

# Initial checks and setup
echo -e "${GREEN}Starting FEEHA PSAL ${VERSION}...${NC}"
mkdir -p "$(dirname "$LOG_FILE")"
touch "$LOG_FILE" "$AI_LOG_FILE"

check_dependency "binwalk" "sudo apt install binwalk"
check_dependency "steghide" "sudo apt install steghide"
check_dependency "nmap" "sudo apt install nmap"
check_dependency "crackmapexec" "sudo apt install crackmapexec"
check_dependency "curl" "sudo apt install curl"
check_dependency "whatweb" "sudo apt install whatweb"
check_dependency "exiftool" "sudo apt install exiftool"
check_dependency "dig" "sudo apt install dnsutils"

echo -e "${YELLOW}Note: This tool is for educational purposes only.${NC}"
echo -e "${YELLOW}Only use it on systems and networks you own or have permission to test.${NC}"
echo -e "${MAGENTA}AI Assistant activated. Type '!ai' or '?' for help in any input field.${NC}"
sleep 3

# Start the application
main_menu
