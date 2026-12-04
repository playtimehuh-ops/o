# Blobbit for iPhone and iPad

This Flutter app bundles the real Blobbit sales site locally in assets/blobbit.html. The Overview, previews, checkout instructions, chat UI, and Terms page are the original HTML and JavaScript, not a recreated mockup.

## Offline behavior

- The bundled pages and preview content open without a connection.
- Chat uses the existing ntfy relay and therefore needs internet.
- Sending or confirming a crypto payment also needs internet and a valid seller payment address. The current HTML still contains YOUR_..._ADDRESS placeholders; replace them with verified seller addresses before accepting payments.
- Local WebView storage retains the page's locally saved state.

## Build

Install Flutter 3.24+ and Xcode on a Mac, then run:

    cd flutter_app
    flutter create --platforms=ios .
    flutter pub get
    flutter run

Release build:

    flutter build ios --release

A physical iPhone install or TestFlight build must be signed with an Apple Developer team and provisioning profile. An unsigned build is not installable on a real iPhone.
