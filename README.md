# Nova AI Companion — Control Prototype (0.1.1-preview)

This is the first companion-app controller for the supplied Nova Editor build. It is **not yet the finished natural-language AI editing agent**, and this source archive is not itself an installable APK.

## What this preview does

- Displays a draggable floating `N` bubble over other apps using Android's accessibility overlay.
- Inspects visible/clickable accessibility nodes in Nova's own application window.
- Lets you select a listed Nova control to request a click.
- Opens Nova Editor and sends Android Back when selected.
- Offers a deliberately separate confirmation step before a single centre-screen test tap.
- On Android 14 / API 34+, requests a screenshot of Nova's app window and previews it locally; the image is not sent to a server.
- Uses Nova's own accessibility window rather than the companion panel's window when inspecting or clicking controls.

## What is not included yet

- Natural-language AI planning or a model/backend connection.
- Automatic CC/effect selection, timeline editing, project saving, or 79,000-effect search.
- Reliable screenshot-to-coordinate targeting for custom-drawn timeline/canvas regions.
- Device testing against your installed Nova build. The project must be installed and tested on your phone before we can claim actual compatibility.

Some editor controls may not expose accessibility nodes. The local screenshot preview is intended to help identify those areas before adding a carefully confirmed gesture workflow.

## Requirements

- Android Studio with Android SDK Platform 35 and Build Tools 35.x, or the included GitHub Actions workflow.
- JDK 17.
- Android Gradle Plugin 8.6.1 and Gradle 8.7.

The companion targets API 34 and supports API 26+. The window-specific screenshot function is only used on Android 14 / API 34 or newer.

## Build locally

Open this folder in Android Studio, allow Gradle sync, then choose **Build > Build Bundle(s) / APK(s) > Build APK(s)**.

Or run:

```sh
gradle --no-daemon :app:assembleDebug
```

The debug APK will be at:

`app/build/outputs/apk/debug/app-debug.apk`

## Build in GitHub Actions

This repository includes `.github/workflows/android-build.yml`.

1. Create a GitHub repository and upload/push the contents of this project, preserving the `.github/workflows` folder structure.
2. Push to the `main` branch, or open the repository's **Actions** tab and run **Build Nova AI Companion APK** with **Run workflow**.
3. Open the completed workflow run and download the `nova-ai-companion-debug-apk` artifact.
4. Extract the downloaded artifact and install `app-debug.apk` on your phone. Android may ask you to allow installation from the browser/file manager you used.

The workflow builds a **debug-signed APK** for testing. It is not a Play Store release.

## Install and test on Android 14

1. Install `app-debug.apk`.
2. Open **Nova AI Companion Preview**.
3. Tap **Enable screen control** and enable **Nova Companion screen control** in Android Accessibility settings.
4. Return to the companion and refresh the connection status.
5. Tap **Open Nova Editor**.
6. Tap the floating `N` bubble, then **Inspect screen controls**.
7. Compare the listed controls with Nova's UI. Try the local screenshot preview.
8. Only use the centre test tap when the screen centre is safe; it has a separate confirmation step.

The accessibility service is user-enabled and can be switched off in Android Accessibility settings at any time.

## Privacy and safety

- This prototype does not connect to an AI service or upload screenshots.
- Accessibility access can read visible controls and perform actions. Enable it only because you intend to test this companion.
- A test tap can change the selection or trigger an action in Nova. Use it only on a safe screen.
- The prototype does not modify Nova's APK or project files.

## Nova target identification

The supplied Nova package was previously identified in this project as `com.novavision.editor.apk`, version `0.1130.0`, minimum SDK 26. The app is queried by this package name when checking for installation and launching Nova. If your installed build has a different package ID, it will need to be updated in `MainActivity.java`.
