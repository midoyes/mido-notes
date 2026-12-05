# Mido Notes / Mido筆記

Encrypted notes and password manager for Android and Windows, built with Flutter.
加密筆記與帳號密碼本（Android／Windows），使用 Flutter 開發，由 GitHub Actions 自動編譯。

**Download / 下載**: see the [Releases](../../releases) page — `Mido-notes.apk` (Android) or `Mido-notes-windows.zip` (Windows).
請到 [Releases](../../releases) 頁面下載：`Mido-notes.apk`（Android）或 `Mido-notes-windows.zip`（Windows，解壓縮後執行）。

---

## Features / 功能

- Text notes and logins (site / username / password / notes), several accounts per login note
  文字筆記與帳號密碼（網站／帳號／密碼／備註），一筆登入資料可放多組帳號
- Folders, tags, pin, color, drag-to-reorder, search, image attachments (encrypted)
  資料夾、標籤、釘選、顏色、拖曳排序、搜尋、圖片附件（加密儲存）
- **Formatting bar** above the keyboard (bold, italic, underline, strikethrough, heading, text color, bullets, numbered list, checklist, quote, code, link) and **round-checkbox checklists** you can tick in view mode
  **鍵盤上方格式列**（粗體、斜體、底線、刪除線、標題、文字顏色、項目符號、數字清單、待辦清單、引用、程式碼、連結），**圓形勾選清單**可在檢視模式直接勾選
- **Handwriting / drawing** (pen widths, colors, highlighter, eraser), **video** and **audio recording** attachments, encrypted with the note (30 MB per file)
  **手寫／繪圖**（筆粗細、顏色、螢光筆、橡皮擦）、**影片**與**錄音**附件，與筆記一同加密（單檔 30 MB）
- **Save as file** with any name / extension 筆記可**另存新檔**（自訂檔名與副檔名）
- **Markdown preview** — headings, bold / italic, lists, to-do, quotes, links, **tables**, and **code blocks with a copy button**; pasted AI / web content (e.g. a "Bash" label followed by commands) is recognized as a code block automatically
  **Markdown 預覽**：標題、粗斜體、清單、待辦、引用、連結、**表格**、**程式碼區塊（附複製按鈕）**；從 AI／網頁貼上的內容（例如「Bash」標籤加指令）會自動辨識成程式碼區塊
- Per-note lock with its own lock password; optional "no master password" mode
  單筆筆記可另設鎖定密碼；也可選擇「不設定主密碼」模式
- Trash (30 days), password generator, reused / weak password check, Chrome / Google CSV import
  回收桶（30 天）、密碼產生器、重複／弱密碼檢查、匯入 Chrome／Google 密碼 CSV
- Encrypted backup export / restore — manual, no cloud service is used
  加密備份匯出／還原：完全手動，不使用任何雲端服務
- Fingerprint unlock, screenshot blocking, auto-lock
  指紋解鎖、禁止截圖、自動鎖定
- **Traditional Chinese / English** (follows the system language, or choose in Settings)
  **繁體中文／English**（預設跟隨系統語言，可在設定中手動切換）
- Light / dark / pure black, 8 theme colors
  淺色／深色／純黑、8 種主題色
- **In-app version history** and **manual "check for updates"** (only contacts GitHub when you tap it)
  **App 內版本歷程**與**手動「檢查更新」**（只有按下時才會連線 GitHub）
- **Update by installing over the old version** — your notes and settings are kept (Android: same signing key required)
  **新版本可直接覆蓋安裝**，筆記與設定不會消失（Android 需使用相同簽署金鑰）

## What's new / 新版本重點

| Version | Highlights / 重點 |
|---|---|
| 2.11.1 | Paste / drag images straight into the note body (Ctrl+V, drag & drop, Android paste); fixes Android build with newer lint / 內文可直接貼上、拖入圖片（Windows Ctrl+V、拖曳；Android 貼上）；修正新版 lint 造成的 APK 建置失敗 |
| 2.10.0 | Reminder date picker is now a month calendar with lunar dates, solar terms, holidays and reminder dots / 提醒日期改為月曆，顯示農曆、節氣、節日，已有提醒的日子有圓點 |
| 2.9.2 | Auto-lock 30 s honored; long-press menu scrolls on short windows; README fix / 自動鎖定 30 秒生效；長按選單可捲動；README 更正 |
| 2.9.1 | Android reminders as system notifications (work when app closed/locked, title only); Windows reminders raise the window and sound even when minimized/locked / Android 提醒改用系統通知（App 關閉或鎖定也會響，只顯示標題）；Windows 最小化或鎖定時也會響聲並拉出視窗 |
| 2.8.0 | Note reminders (date/time, ring + dialog with title only) / 記事提醒（設定日期時間、響鈴並跳出只顯示標題的對話框） |
| 2.7.2 | Sync & data-integrity fixes (incomplete-attachment guard, folder sync, unsaved-data recovery) / 同步與資料完整性修正 |
| 2.7.1 | Fix oversized note cards in grid view on wide Windows windows / 修正 Windows 視窗較寬時格狀卡片過大 |
| 2.7.0 | Cloud sync via your own Google Drive (encrypted, optional) / 雲端同步：用自己的 Google 雲端硬碟在多台裝置間同步（加密、選用） |
| 2.6.5 | Data-integrity fixes: safer attachment deletion, save-failure retry, clearer restore errors / 資料完整性修正：附件延後刪除、存檔失敗可重試、還原錯誤分辨 |
| 2.6.4 | Data-safety fixes: no more deleting picked files, reliable save, backup attachment warning / 資料安全修正：不再誤刪選取的檔案、儲存更可靠、備份附件警告 |
| 2.6.3 | Smaller Android APK (arm64 only), build disk-space fix / Android 安裝檔縮小（僅 arm64）、修正建置空間不足 |
| 2.6.2 | Centered in-note search matches, long-press menu on the home screen, copy note to folder / 筆記內搜尋置中、首頁長按選單、複製記事本到資料夾 |
| 2.5.1 | AI recognition (PaddleOCR) for image to text on Windows and Android / 圖片轉文字新增 AI 辨識（PaddleOCR），Windows 與 Android 皆支援 |
| 2.3.1 | Image to text (camera / photo / Windows screenshot, crop, layout-preserving, select text on the image) / 圖片轉文字（拍照、選圖、Windows 截圖、框選範圍、保留排列、在圖上選取文字） |
| 2.1.3 | Formatting bar, round-checkbox checklists, attachments (handwriting, video, audio recording), save as file / .zip / 格式列、圓形勾選清單、附件（手寫、影片、錄音）、另存新檔與 .zip 打包 |
| 1.8.4 | Auto-detect pasted code blocks (language label + commands) / 貼上的程式碼（語言標籤＋指令）自動辨識成程式碼框 |
| 1.8.3 | Fixed notes and Settings not opening after unlock / 修正解鎖後無法開啟筆記與設定 |
| 1.8.2 | Markdown tables and code blocks with copy button; first-run fixes / 表格與程式碼區塊（可複製）、首次開啟修正 |
| 1.8.1 | Fixed the "no master password" button on first launch / 修正首次開啟「不設定密碼」按鈕沒反應 |
| 1.8.0 | Cloud sync removed (manual backup only), English UI, in-app version history, manual update check / 移除雲端同步（僅手動備份）、英文介面、App 內版本歷程、手動檢查更新 |

Full history: [CHANGELOG.md](CHANGELOG.md) or **Settings → About → Version history** in the app.
完整紀錄請見 [CHANGELOG.md](CHANGELOG.md)，或 App 內「設定 → 關於 → 版本歷程」。

---

## Security design / 安全設計

- Random 256-bit data key (DEK) encrypts everything with AES-256-GCM.
  以隨機 256 位元資料金鑰（DEK）搭配 AES-256-GCM 加密所有內容。
- The master password goes through PBKDF2-HMAC-SHA256 (400,000 rounds) and only wraps the DEK.
  主密碼經 PBKDF2-HMAC-SHA256（40 萬次）處理，只用來包覆 DEK。
- Everything stays on the device by default. The only network calls are the manual update check (GitHub API) and the optional Google Drive sync, which is off by default and uploads only an end-to-end encrypted backup (AES-256-GCM, with a separate sync password) to the app's private Drive folder.
  資料預設全部留在你的裝置上。僅有的網路連線是手動檢查更新（GitHub API），以及選用的 Google 雲端同步（預設關閉，只會把端對端加密的備份——AES-256-GCM、另設同步密碼——上傳到 App 專用的雲端空間）。
- **If you forget the master password there is no recovery and no backdoor.**
  **忘記主密碼就無法復原，也沒有任何後門。**
- Not independently audited. Use at your own risk. 自製 App，未經第三方資安審計，請自行評估風險。

## Privacy / 隱私

No accounts of our own, no analytics, no ads, no servers. Backups are files you export yourself.
Optional cloud sync (off by default) uses **your own Google Drive** and only the app's hidden data folder (`drive.appdata`); the file is encrypted on your device with a sync password before upload. See [PRIVACY.md](PRIVACY.md).
沒有自己的帳號系統、沒有統計分析、沒有廣告、沒有伺服器。備份是你自己匯出的檔案。
選用的雲端同步（預設關閉）使用**你自己的 Google 雲端硬碟**，只存取 App 專用隱藏資料夾（`drive.appdata`），檔案在你的裝置上用同步密碼加密後才上傳。詳見 [PRIVACY.md](PRIVACY.md)。

---

## Forks and contributions / Fork 與貢獻

Forking is safe for the original project. A fork is an independent copy under the forker's own account:
Fork 對原專案是安全的。Fork 是在對方帳號下的獨立複本：

- Pushing to a fork **never** changes this repository. Others can only send a Pull Request, and nothing is merged unless the owner approves it.
  推送到 fork **不會**改到本專案；別人只能送 Pull Request，擁有者同意合併才會生效。
- Repository **Secrets (signing key) are not copied** to forks, and are not available to workflows triggered by pull requests from forks.
  本專案的 **Secrets（簽署金鑰）不會被複製**到 fork，來自 fork 的 Pull Request 也無法取得。
- Only the owner and invited collaborators can push to this repository.
  只有擁有者與受邀的協作者能直接推送到本專案。

Security issues: please open a private report or an Issue without publishing sensitive details.
資安問題請以私訊或 Issue 回報，請勿公開敏感細節。

---

## Build it yourself / 自行編譯

1. Fork or copy this repository. 先 Fork 或複製本專案到自己的帳號。
2. (Recommended) create your own Android signing key and add four Actions secrets in
   **Settings → Secrets and variables → Actions**: `KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_ALIAS`, `KEY_PASSWORD`.
   Without them the APK is signed with a temporary debug key, and a later build cannot be installed over it.
   Keep the key file safe and never commit it.
   （建議）自行建立 Android 簽署金鑰，並在 **Settings → Secrets and variables → Actions** 新增四個 Secrets：`KEYSTORE_BASE64`、`KEYSTORE_PASSWORD`、`KEY_ALIAS`、`KEY_PASSWORD`。
   沒設定的話 APK 會用臨時金鑰簽署，之後的版本就無法覆蓋安裝。金鑰檔請妥善保管，切勿上傳到 repo。
   (Optional, cloud sync) Google sign-in works only with this project's official Release builds. If you build your own copy, create your own Google Cloud OAuth clients and add the Actions secret `GOOGLE_CLIENT_SECRET` (and change the client ID in `lib/sync/google_config.dart`); otherwise leave cloud sync unused.
   （選用，雲端同步）Google 登入只適用於本專案官方 Release。自行編譯的版本需建立自己的 Google Cloud OAuth 用戶端、新增 Actions secret `GOOGLE_CLIENT_SECRET`，並修改 `lib/sync/google_config.dart` 的 Client ID；不需要同步就不用管。
3. Run the **Build APK** / **Build Windows** workflows (Actions tab) or push to `main` **of your own fork**.
   Each run publishes a GitHub Release tagged `v<version in pubspec.yaml>`.
   在 Actions 頁籤執行 **Build APK**／**Build Windows**，或推送到**你自己 fork 的** `main`。每次執行都會發佈一個標籤為 `v<pubspec.yaml 的版本>` 的 GitHub Release。

   > In a fork, Actions are disabled by default — open the Actions tab and click "Enable".
   > Fork 預設不會啟用 Actions，請到 Actions 頁籤按「Enable」。

To publish a new version: raise `version:` in `pubspec.yaml` (the number after `+` must increase every time), add a section to `CHANGELOG.md`, and push.
要發佈新版本：提高 `pubspec.yaml` 的 `version:`（`+` 後的數字每次都要變大），在 `CHANGELOG.md` 加一段說明，然後推送。

> If you fork this app, change `kRepo` in `lib/update.dart` to your own repository, otherwise "check for updates" will look at the original project.
> 若你 fork 並自行發佈，請把 `lib/update.dart` 裡的 `kRepo` 改成你自己的 repo，否則「檢查更新」會查詢原專案。

## Project layout / 專案結構

```
lib/                   Flutter source / 程式碼（UI 在 lib/ui，資料與加密在 lib/data、lib/crypto）
lib/i18n*.dart         tr() translation helper + Chinese→English table / 翻譯函式與中英對照表
android_overlay/       Native Android files (biometrics, screenshot blocking) / Android 原生檔案
tool/                  Scripts that patch the generated Android / Windows projects / 修補自動產生專案的腳本
.github/workflows/     Cloud build definitions / 雲端編譯設定
```

## License / 授權

MIT — see [LICENSE](LICENSE). 採用 MIT 授權，詳見 [LICENSE](LICENSE)。
