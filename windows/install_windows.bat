@echo off
setlocal

echo === IITB Auto Login Installer (Windows) ===
set /p LDAP_ID=Enter your LDAP ID: 
set /p ACCESS_TOKEN=Enter your Access Token: 

set INSTALL_DIR=%USERPROFILE%\AppData\Local\IITBAutoLogin
set SCRIPT_PATH=%INSTALL_DIR%\iitb_auto_login.py

if not exist "%INSTALL_DIR%" mkdir "%INSTALL_DIR%"

REM Create Python script
(
echo import subprocess
echo import time
echo import requests
echo from requests.auth import HTTPBasicAuth
echo LDAP_ID = "%LDAP_ID%"
echo ACCESS_TOKEN = "%ACCESS_TOKEN%"
echo LOGIN_URL = "https://internet-sso.iitb.ac.in/login.php"
echo CHECK_INTERVAL = 10
echo.
echo def ping(host):
echo.    try:
echo.        subprocess.check_output(["ping", "-n", "1", host], stderr=subprocess.DEVNULL, stdout=subprocess.DEVNULL)
echo.        return True
echo.    except subprocess.CalledProcessError:
echo.        return False
echo.
echo def iitb_login():
echo.    try:
echo.        requests.get(LOGIN_URL, auth=HTTPBasicAuth(LDAP_ID, ACCESS_TOKEN), allow_redirects=True, timeout=5)
echo.    except:
echo.        pass
echo.
echo if __name__ == "__main__":
echo.    while True:
echo.        google_ok = ping("google.com")
echo.        iitb_ok = ping("iitb.ac.in")
echo.
echo.        if not google_ok and iitb_ok:
echo.            iitb_login()
echo.
echo.        time.sleep(CHECK_INTERVAL)
) > "%SCRIPT_PATH%"

REM Add to Task Scheduler
schtasks /create /sc onlogon /tn "IITB_AutoLogin" /tr "python \"%SCRIPT_PATH%\"" /rl HIGHEST /f

echo ✅ Installed and will run on every login silently.
endlocal
pause
