# IITB Auto Login for Android

This is a ready-to-build Android Studio project for an IITB auto-login app. It is optimized for battery by using `WorkManager` to run a background job every 15 minutes (Android's minimum reliable interval for battery safety).

The app will:

- Run a background job every 15 minutes.
- Ping `google.com` and `iitb.ac.in`.
- If Google fails but IITB works, it will send the login request with your credentials.
- Use OkHttp for fast HTTP calls.
- It has no UI — just install, give network + background permissions, and it works.

## Project Structure

```
IITBAutoLogin/
  app/
    src/
      main/
        java/com/example/iitbautologin/
          MainActivity.kt
          LoginWorker.kt
        res/layout/activity_main.xml
        AndroidManifest.xml
    build.gradle
  build.gradle
```

## How to Build

1.  **Open Android Studio** → **New Project** → **Empty Views Activity**.
2.  Replace the auto-generated files with the ones provided in the conversation.
3.  Set your LDAP ID and Access Token in `LoginWorker.kt`.
4.  Build & install on your phone.
5.  Run once to register `WorkManager` — after that, it works in the background silently.

This runs every 15 minutes (Android's minimum for periodic jobs) → minimal battery use.
If you want instant reconnect (like 10s checks), the app can be modified to use a Foreground Service — but that will use more battery.
