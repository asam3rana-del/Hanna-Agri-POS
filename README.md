# Hanna Agri POS (Flutter) — Hanna Solutions

Khad, spray aur beej ki dukaan ka POS: Android + Windows. Hanna Software Series ki **alag app**:
Android `com.hannasolutions.agri`, Windows data `%APPDATA%\Hanna Solutions\Hanna Agri POS`,
installer `HannaAgriPOS-Setup.exe` (apna AppId). Series ki baqi apps ke saath ek hi phone / PC par chal sakti hai.
Base: Hanna Hardware POS.

## Agri modules
- **Items:** khad (bori ka rate, khula kilo bhi), spray (formula, fasal), beej (kism). Har packing alag item: barcode (`A…`), stock, rate.
- **Teen rate:** nakad (`salePrice`), dealer (`wholesalePrice`), fasal udhaar (`shopkeeperPrice`, nakad se zyada; khali = nakad).
- **Batch + expiry:** pehle expire wala pehle, expire maal ki rok, bill par batch. `docs/EXPIRY.md`.
- **Fasal khata:** kisan ki har fasal ka alag hisaab, acre, adaigi ki tareekh, PDF.
- **Acre Calculator, Company Rate Update, Quotation, Agent commission, Expiry / Stock report, dealer licence bill par.**

Item ki maloomat `products.searchTag` mein (`ag|item|size|company|group|variety|formula|use`); baqi records `app_settings` mein
(`ag:<qism>:<id>` = JSON). Nayi table / migration nahi.
Code: `lib/models/agri.dart`, `ag_lots.dart`, `ag_records.dart`, `lib/db/agri_repository.dart`, `ag_lots_repository.dart`,
`ag_records_repository.dart`, `lib/screens/sale_screen_agri.dart`; test `test/agri_test.dart`. Dukaan wale ke liye: `docs/AGRI_GUIDE.md`.

License (offline, device-bound, Ed25519 + 7 din trial): `docs/LICENSE_GUIDE.md`. Is app ki **apni** key hai (prefix `HAG1`),
Hardware / Cloth / Mobile / Footwear wali key yahan nahi chalti. Private key `hanna_agri_license_private.key` repo mein kabhi na daalein.

## Design — "Khet & Gold"
- Gehra sabz + khet sabz accent (light `#4F7320`, dark `#B4D67A`), gold, dark mode default.
- Rang ek jagah: `lib/theme/theme_manager.dart`. Logo `lib/widgets/hanna_agri_logo.dart`.
- App icon (sabz + gold ring + gold H + ugta pauda): `app_icon/` aur `windows_assets/app_icon.ico`.

## Folder structure
- `lib/` — app (screens, db, sync, backup, services, models, utils, widgets, theme, license, desktop)
- `test/` — Dart tests (`flutter test`)
- `firebase/` — Firestore rules / indexes (cloud sync) + `rules-tests/`
- `tools/` — `android_fix.sh` (CI: Android native hissa, signing), `license/` (license key generator), `import_zip.sh`,
  `check_root.sh`, `make_legacy_fixtures.py`, privacy / rules deploy scripts
- `docs/` — license, setup, cloud sync, device roles, backup, expiry, app rules
- `web_public/` — privacy policy page
- `.github/workflows/` — `build.yml` (analyze + test, Android APK/AAB, iOS, Windows exe), `import-zip.yml`, `firebase-rules-test.yml`

`android/`, `ios/`, `windows/` repo mein nahi; CI `flutter create` se banata hai.

## Build (GitHub Actions)
- **Build** workflow: Actions › Build › Run workflow (aur `main` par push). Pehle Analyze + Test, phir Android / iOS / Windows.
- Flutter version `build.yml` ke `FLUTTER_VERSION` mein (abhi 3.47.x).
- Android secrets: `KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_PASSWORD` (alias `ahkey`) — inhi se update hoti rehti hai.
- `pubspec.lock` repo mein hai; CI lock check karta hai.

## Windows (PC)
- Artifact: `HannaAgriPOS-Setup.exe` (installer) aur `Hanna-Agri-POS-windows.zip` (portable).
- VC++ runtime bundle, Windows 10/11 64-bit, admin ki zaroorat nahi, ek waqt mein ek hi app (DB mehfooz).
- Data `%APPDATA%\Hanna Solutions\Hanna Agri POS` — uninstall / update par nahi mitta; naam **kabhi na badlein**.
- PC par: sidebar menu, text size (Ctrl + / −), shortcuts (F1). Bluetooth printer / notifications / background sync nahi.

## Code zip se update
Zip mein ek wrapper folder; repo root par `.zip` daalein to `import-zip.yml` unzip karke files add / overwrite karta hai
(`.github/` ko haath nahi lagata). Phir Build chalayein.

## Checks
`flutter analyze && flutter test`, aur `bash tools/check_root.sh`.
