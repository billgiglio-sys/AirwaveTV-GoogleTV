# AirwaveTV for Google TV

Android TV / Google TV WebView wrapper for the bundled `index.html`.

## Included
- Leanback launcher entry and 320x180 TV banner
- Landscape immersive mode
- JavaScript, DOM storage, cookies, autoplay, HLS.js support
- HTTP/HTTPS mixed-content and cleartext IPTV support
- D-pad focus navigation and Android Back handling
- Favorites/custom channels retained in WebView local storage

## Build in Android Studio
1. Install Android Studio and Android SDK 35.
2. Open this directory as a project.
3. Let Gradle sync.
4. Select **Build > Build Bundle(s) / APK(s) > Build APK(s)**.
5. APK output: `app/build/outputs/apk/debug/app-debug.apk`.

## Build using GitHub Actions
Push the project to GitHub, open the **Actions** tab, run **Build AirwaveTV APK**, then download the `AirwaveTV-debug-apk` artifact.

## Install on Google TV
Enable Developer Options and USB/network debugging, then run:

    adb connect GOOGLE_TV_IP:5555
    adb install -r app-debug.apk

You can also transfer the APK to Google Drive and use a trusted file manager on Google TV to install it.

## Notes
Some public IPTV streams can still fail because of geo-blocking, expired URLs, server-side referrer/user-agent requirements, codecs unsupported by Android WebView, or upstream CORS controls.
