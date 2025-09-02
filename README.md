# FEEHA PSAL (Personal Security Auditor & Learning Lab)

**Version:** 2.0 "AEGIS"  
**A powerful, all-in-one ethical security auditing toolkit with an integrated AI assistant, built for Kali Linux.**

---

## 🚀 Features

*   **🔍 Integrated AI Assistant:** Get context-sensitive help in any module by typing `!ai` or `?`.
*   **🖼️ Image Forensics:** Analyze images for hidden data (steganography) using `binwalk`, `steghide`, and `strings`.
*   **📁 Content Search:** Find exposed sensitive data and passwords on your system with advanced `grep` patterns.
*   **🌐 Network Scanner:** Discover devices and enumerate SMB shares on your network with `nmap` and `crackmapexec`.
*   **📶 Wi-Fi Auditor:** Analyze nearby wireless networks and audit saved WiFi credentials.
*   **📧 Breach Checker:** Check if your email has been compromised in known data breaches (via Have I Been Pwned? API).
*   **👤 Social OSINT:** Learn the basics of username investigation across popular platforms.
*   **🌍 Website Recon:** Gather public information about a website's DNS records, headers, and technology stack.
*   **📊 Detailed Logging:** All AI interactions and scan results are saved for later review.

## ⚡ Quick Start

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/mcjibon/feeha-psal.git
    cd feeha-psal
    ```

2.  **Run the tool:**
    ```bash
    chmod +x feeha_psal.sh
    ./feeha_psal.sh
    ```

3.  **Use the AI Assistant:** In any input prompt, type `!ai <your question>` or just `?` for instant help.

## 🛠️ Dependencies

The script will check for and guide you to install these Kali Linux tools:
- `binwalk` - File carving and analysis.
- `steghide` - Steganography detection.
- `nmap` - Network discovery and scanning.
- `crackmapexec` - Network enumeration.
- `curl` - API requests.
- `whatweb` - Website technology fingerprinting.
- `exiftool` - Image metadata analysis.
- `dnsutils` (`dig`) - DNS information gathering.

Install them all with:
```bash
sudo apt update && sudo apt install binwalk steghide nmap crackmapexec curl whatweb exiftool dnsutils
