# Monceed V1 (MVP) build plan

Each step ends in a working app and one commit. Feature IDs (F1-F18) match the PRD.

## Phase A - Foundation
- [ ] **Step 0 - Setup (no code):** Flutter SDK + Android Studio, a 2 GB test phone with USB debugging, start collecting 30-50 real receipts.
- [ ] **Step 1 - Project scaffold:** `flutter create`, folder structure, lints, Riverpod, go_router, theme (big text, high contrast), bottom nav with empty Home and Receipts screens.
- [ ] **Step 2 - Data layer:** Drift database (receipts, line_items, products, product_units, vendors), money stored as kobo, repositories, unit tests.

## Phase B - Receipts without the camera
- [ ] **Step 3 - Manual entry (F8):** "Add purchase by hand" form saving to the database.
- [ ] **Step 4 - Library + detail (F9, F10):** receipt list, filters, detail screen, edit, delete with undo.
- [ ] **Step 5 - Home dashboard (F12):** total spent, receipt count, this month, date range.

## Phase C - Scanning
- [ ] **Step 6 - Capture (F2, F3):** ML Kit Document Scanner + gallery picker, image compression, save image files.
- [ ] **Step 7 - OCR (F4a):** ML Kit Text Recognition, store raw text and confidence.
- [ ] **Step 8 - Parser (F4b):** vendor, date, line items, total; tests against the real receipt set.
- [ ] **Step 9 - Review and correct (F5, F6, F7):** editable table under the image, total check, low-confidence quick save.

## Phase D - Finding and trust
- [ ] **Step 10 - Search (F11):** FTS5 + fuzzy match.
- [ ] **Step 11 - Duplicate warning (F13).**
- [ ] **Step 12 - First launch + privacy screen (F1).**
- [ ] **Checkpoint:** all P0 done, internal test APK on the 2 GB phone.

## Phase E - P1 features
- [ ] **Step 13 - Products, merge, selling units (F14, F15).**
- [ ] **Step 14 - Vendor memory (F16).**
- [ ] **Step 15 - Export to PDF / Excel (F17).**
- [ ] **Step 16 - Google Drive backup + restore (F18), Android Auto Backup.**

## Phase F - Ship
- [ ] **Step 17 - Crashlytics, performance pass, release signing, privacy policy.**
- [ ] **Step 18 - Pilot APK to 30-50 traders, then Play closed testing.**
