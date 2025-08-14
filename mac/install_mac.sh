#!/bin/bash

set -e

echo "=== IITB Auto Login Installer ==="

# Ask for credentials
read -p "Enter your LDAP ID: " LDAP_ID
read -s -p "Enter your Access Token: " ACCESS_TOKEN
echo ""

# File locations
SCRIPT_PATH="$HOME/Library/LaunchAgents/iitb_auto_login.py"
PLIST_PATH="$HOME/Library/LaunchAgents/com.iitb.autologin.plist"

# Create Python script
cat > "$SCRIPT_PATH" <<EOF
#!/usr/bin/env python3
import subprocess
import time
import requests
from requests.auth import HTTPBasicAuth

LDAP_ID = "${LDAP_ID}"
ACCESS_TOKEN = "${ACCESS_TOKEN}"
LOGIN_URL = "https://internet-sso.iitb.ac.in/login.php"
CHECK_INTERVAL = 10

def ping(host):
    try:
        subprocess.check_output(
            ["ping", "-c", "1", "-W", "2", host],
            stderr=subprocess.DEVNULL,
            stdout=subprocess.DEVNULL
        )
        return True
    except subprocess.CalledProcessError:
        return False

def iitb_login():
    try:
        requests.get(LOGIN_URL, auth=HTTPBasicAuth(LDAP_ID, ACCESS_TOKEN),
                     allow_redirects=True, timeout=5)
    except:
        pass

if __name__ == "__main__":
    while True:
        google_ok = ping("google.com")
        iitb_ok = ping("iitb.ac.in")

        if not google_ok and iitb_ok:
            iitb_login()

        time.sleep(CHECK_INTERVAL)
EOF

chmod +x "$SCRIPT_PATH"

# Create plist file
cat > "$PLIST_PATH" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN"
    "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.iitb.autologin</string>
    <key>ProgramArguments</key>
    <array>
        <string>/usr/bin/python3</string>
        <string>$SCRIPT_PATH</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <true/>
</dict>
</plist>
EOF

# Load LaunchAgent
launchctl load "$PLIST_PATH"

echo "✅ IITB Auto Login installed and running in background."
