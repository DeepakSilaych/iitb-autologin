#!/bin/bash
set -e

echo "=== IITB Auto Login Installer (Linux) ==="
read -p "Enter your LDAP ID: " LDAP_ID
read -s -p "Enter your Access Token: " ACCESS_TOKEN
echo ""

INSTALL_DIR="$HOME/.local/share/iitb_autologin"
SCRIPT_PATH="$INSTALL_DIR/iitb_auto_login.py"
SERVICE_PATH="$HOME/.config/systemd/user/iitb_autologin.service"

mkdir -p "$INSTALL_DIR"

# Python script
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

# systemd service
mkdir -p "$HOME/.config/systemd/user"
cat > "$SERVICE_PATH" <<EOF
[Unit]
Description=IITB Auto Login

[Service]
ExecStart=/usr/bin/python3 $SCRIPT_PATH
Restart=always

[Install]
WantedBy=default.target
EOF

# Enable service
systemctl --user enable iitb_autologin.service
systemctl --user start iitb_autologin.service

echo "✅ Installed and running in background."
