# Hanna Agri POS — app icon

Hanna Software Series ka Agri icon: khet sabz radial background (`#8DB43A` se `#142206`), patli gold ring, gold "H" ke sutoon,
beech mein ugta pauda. Android adaptive foreground mein ring + H 74% par.

- `hanna_agri_icon.svg` — poora icon (master). `hanna_agri_foreground.svg` — bina background (Android adaptive).
- `android/` — CI (`build.yml` › Set Android app icon) `android/app/src/main/res/` mein copy karta hai; adaptive background `#3F6414`.
- `ios/icon_<px>.png` — CI AppIcon.appiconset ki har PNG ko usi size se badalta hai (alpha nahi, background `#3F6414`).
- Windows: `../windows_assets/app_icon.ico` (16–256 px).
- App ke andar (About / License / Settings) wahi logo `lib/widgets/hanna_agri_logo.dart` mein CustomPaint se.

Icon badalna ho to SVG badal kar ye PNG/ICO dobara banayein (rsvg-convert + ImageMagick).
