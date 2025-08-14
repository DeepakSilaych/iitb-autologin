# IITB Auto Login for Windows

This script automates logging into the IITB internet service on Windows. It uses the Windows Task Scheduler to run a background script that checks for internet connectivity every 10 seconds and logs in when needed.

## How to Use

1.  **Run the installer:**
    Simply double-click and run the `install_windows.bat` script.

2.  **Enter Credentials:**
    A command prompt window will open and ask for your LDAP ID and Access Token.

## How It Works

The installer (`.bat` script) handles the entire setup:

- It creates a Python script (`iitb_auto_login.py`) in `%USERPROFILE%\AppData\Local\IITBAutoLogin`.
- It creates a new task in the Windows Task Scheduler.
- This task is configured to run automatically and silently every time you log in to Windows.
