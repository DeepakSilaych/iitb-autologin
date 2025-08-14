# IITB Auto Login for macOS

This script automates logging into the IITB internet service on macOS. It runs a background service that checks for internet connectivity every 10 seconds. If it detects that `google.com` is unreachable while `iitb.ac.in` is reachable, it automatically triggers the login process.

## How to Use

1.  **Make the installer executable:**
    Open Terminal and run the following command to make the installer script executable.

    ```bash
    chmod +x install_mac.sh
    ```

2.  **Run the installer:**
    Execute the installer script.
    ```bash
    ./install_mac.sh
    ```
    The script will prompt you to enter your LDAP ID and Access Token.

## How It Works

The installer script automates the setup process:

- It creates a Python script (`iitb_auto_login.py`) and a LaunchAgent plist file (`com.iitb.autologin.plist`) in `~/Library/LaunchAgents/`.
- It loads the service using `launchctl`, so it starts immediately and automatically on every boot.
- The service runs silently in the background with minimal CPU usage.
