# email_app_launcher example

Minimal demo of the `email_app_launcher` plugin: lists the email apps
installed on the device and opens the one you tap.

## Run it

```sh
flutter run            # pick a device, e.g. -d ios / -d macos / an Android device
```

On iOS the example's `Info.plist` already declares the
`LSApplicationQueriesSchemes` entries required to detect installed clients —
copy that list into your own app (see the root README).
