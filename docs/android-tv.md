# Android / Android TV migration

Development branch: android-tv. Original desktop branch remains unchanged.

- Generate Android host with Flutter (Dart >= 3.9.2).
- Add INTERNET permission, LEANBACK_LAUNCHER, TV banner, optional touchscreen and leanback features.
- Detect television via Android UiModeManager rather than screen width alone.
- Integrate TvFocusCard into catalog cards and navigation; test directional focus, select and back.
- Keep media_kit and audit desktop-only window_manager and VLC calls.
- Retain repository interfaces; enable only sources with verified distribution authorization. No source authorization has been verified yet.
- Build and test ARM64 and ARMv7 APKs, including playback and subtitles.
- UI direction: Persian RTL, dark cinematic theme, red accents, mobile bottom navigation and TV sidebar.

The focus widget is an initial implementation, not yet integrated or tested. No APK is available yet.

Reference: https://docs.flutter.dev/ui/interactivity/focus
