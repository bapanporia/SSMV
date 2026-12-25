# SSMV — Official Android App Starter

## App name
The app display name is **SSMV**. The Flutter project name is `ssmv`. After generating the Android platform folder, set the launcher label in `android/app/src/main/AndroidManifest.xml` to `SSMV` (the `<application android:label="SSMV" ...>` attribute).

## Selected official app domain
`https://ssmkeshpur.ac.in`

The app source has been configured to use this domain for its website links and WordPress REST API endpoint (`/wp-json/wp/v2/posts`). The homepage is publicly reachable on this domain. However, the REST API endpoint and all individual page permalinks must be tested on the hosting account before a production build is approved. Some existing links on the live homepage still point to `ssmahavidyalaya.org.in`; this starter rewrites notice links to the selected domain, so permalink parity is a release check.

## Included in this starter
- Material 3 Flutter Android UI with Home / Notices / Departments / More navigation.
- Latest notices fetched from the WordPress REST API on `ssmkeshpur.ac.in`.
- Existing secure Student Portal opened externally: https://ssmv-cloud.in/StudentPortal/Login.aspx
- Staff and Alumni portal links.
- Links to courses, gallery, downloads, university and contact page.

## Student login and security
The app does not collect or store student passwords. It opens the existing student portal, which remains responsible for authentication. Student records and personal information are not copied into the public app.

## Run locally
1. Install Flutter stable and Android Studio.
2. Run `flutter create . --platforms=android` (or create the Android platform folder in a fresh Flutter project and copy this `lib/` and `pubspec.yaml`).
3. Run `flutter pub get`.
4. Run `flutter run` on an Android device/emulator.

## Production release requirements
- Verify `https://ssmkeshpur.ac.in/wp-json/wp/v2/posts?per_page=5` returns published posts as JSON.
- Verify that all page and post permalinks work on `ssmkeshpur.ac.in` without redirect loops or missing pages.
- Add the official college logo, approved app icon and splash artwork.
- Confirm whether the student portal permits external browser launch or requires an embedded WebView/deep link.
- Configure Firebase Cloud Messaging and a secure server-side notification sender; push notifications are not implemented in this starter.
- Publish a privacy policy and complete Google Play Data Safety declarations.
- Generate a signed APK and Android App Bundle using the college's release keystore and Play Console account.
- Test supported Android versions, low-bandwidth connections, PDF downloads, accessibility and portal login.

## Build commands
```bash
flutter pub get
flutter build apk --release
flutter build appbundle --release
```

This is source code, not an installable APK. A configured Flutter/Android build environment and the college's signing credentials are required to produce signed release files.
