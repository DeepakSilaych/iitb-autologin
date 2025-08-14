# IITB Auto Login for Linux

This script automates logging into the IITB internet service on Linux systems. It uses a `systemd` service to run a background script that checks for internet connectivity every 10 seconds. If `google.com` is unreachable while `iitb.ac.in` is reachable, it automatically logs in.

## How to Use

1.  **Make the installer executable:**
    Open a terminal and run the following command:

    ```bash
    chmod +x install_linux.sh
    ```

2.  **Run the installer:**
    Execute the installer script:
    ```bash
    ./install_linux.sh
    ```
    The script will ask for your LDAP ID and Access Token.

## How It Works

The installer automates the setup:

- It creates a Python script (`iitb_auto_login.py`) in `~/.local/share/iitb_autologin/`.
- It sets up a `systemd` user service by creating a `.service` file in `~/.config/systemd/user/`.
- It enables and starts the service, ensuring it runs on startup and immediately after installation.
- The service runs silently in the background with minimal resource consumption.
