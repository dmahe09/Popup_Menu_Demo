# Popup_Menu_Demo

A small Flutter sample app demonstrating how to use `PopupMenuButton` to
provide contextual actions for a social-media-style post. The demo showcases
UI elements (avatar, timestamp, content, image placeholder) and actions such
as Share, Report, and Delete via a popup menu. It also includes interactive
Like and Save buttons with state changes and SnackBar feedback for menu
selections.

## Features

- PopupMenuButton with multiple items and icons
- SnackBar feedback when a menu item is selected
- Like and Save toggles with icon and count updates
- Simple, readable example useful for learning and small demos

### Files of interest

- `lib/main.dart` — main app + demo widget implementation
- `test/widget_test.dart` — widget tests that cover the menu, actions, and
 basic UI expectations

### Run locally

1. Ensure you have Flutter installed and set up: <https://docs.flutter.dev>
2. From the project root run:

```powershell
flutter pub get
flutter run
```

The app runs on connected devices or emulators.

### Tests

Run the widget tests with:

```powershell
flutter test
```

All tests should pass; they assert that the popup menu, SnackBar, and UI
elements behave as expected.

### Publishing to GitHub (quick notes)

- Add a remote and push (HTTPS or SSH). If you get a 403 error, it likely
 means Git is using stored credentials for a different GitHub user. Clear
 the credentials in Windows Credential Manager or switch to SSH.
- To use SSH:

```powershell
ssh-keygen -t ed25519 -C "m.digne@alustudent.com"
# add the contents of %USERPROFILE%\.ssh\id_ed25519.pub to GitHub
git remote set-url origin git@github.com:YOUR_USER/YOUR_REPO.git
git push -u origin main
```

### Troubleshooting

- If Dart reports strange compile errors about non-ASCII spaces (U+00A0),
 remove non-breaking spaces from the affected Dart files — these can sneak
 in when copying code from rich-text sources.
- If `git push` fails with TLS handshake errors (connection reset), try
 pushing from a different network or use SSH as a workaround.

### License

This demo is provided for learning and experimentation. Feel free to reuse
and modify it.
