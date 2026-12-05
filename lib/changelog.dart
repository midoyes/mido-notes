/// App 內建的版本歷程（離線也看得到）。新增版本時，請同步更新 CHANGELOG.md。
class ChangelogEntry {
  const ChangelogEntry(this.version, this.zh, this.en);

  final String version;
  final List<String> zh;
  final List<String> en;
}

const List<ChangelogEntry> kChangelog = <ChangelogEntry>[
  ChangelogEntry(
    '2.12.0',
    [
      '記事內文可以直接貼上／拖入圖片，顯示在輸入框下方；可拖曳右下角把手調整大小（像三星筆記），✕ 可刪除。',
      'Windows：Ctrl+V、拖入圖片檔、右鍵貼上；Android：長按貼上圖片、Gboard 剪貼簿貼圖。',
      '內文圖片加密儲存，跟著備份與同步；支援 Markdown 預覽、匯出與複製筆記。',
      '修正新版建置環境下 APK 建置失敗的問題。',
    ],
    [
      'Paste or drag images into the note body; they show below the text box and can be resized with the corner handle (like Samsung Notes); ✕ deletes.',
      'Windows: Ctrl+V, drag an image file, or right-click "Paste image"; Android: long-press "Paste image" or Gboard clipboard.',
      'Body images are encrypted and go with backups and sync; Markdown preview, export and duplicate are supported.',
      'Fixed the APK build failure in the newer build environment.',
    ],
  ),
  ChangelogEntry(
    '2.10.0',
    [
      '設定提醒的自訂日期改成月曆：顯示農曆、節氣與節日，已有提醒的日子有紅點。',
      '農曆與節日只在繁體中文介面顯示，節日標示僅供參考（不含補假、補班）。',
    ],
    [
      'Custom reminder date is now a month calendar with lunar dates, solar terms and holidays; days with reminders show a red dot.',
      'Lunar dates and holidays appear only in the Traditional Chinese interface; holiday marks are for reference only.',
    ],
  ),
  ChangelogEntry(
    '2.9.2',
    [
      '自動鎖定設為 30 秒時，前景閒置 30 秒即鎖定（原本最少 60 秒）。',
      '首頁長按選單在矮視窗時可捲動，不會超出畫面。',
    ],
    [
      'With the 30-second auto-lock setting the app now locks after 30 seconds of inactivity (was at least 60).',
      'The home long-press menu scrolls on short windows instead of running off screen.',
    ],
  ),
  ChangelogEntry(
    '2.9.1',
    [
      'Android 提醒改用系統通知與鬧鐘：App 關閉或螢幕鎖定時也會跳出通知並響鈴（只顯示標題）。',
      '手機重開機或 App 更新後自動重新排程；第一次設定提醒會詢問通知權限。',
      'Windows 修正：最小化或自動鎖定時，提醒到期也會響聲、拉出視窗並跳出提醒（App 需在執行中）。',
    ],
    [
      'On Android, reminders now use system notifications and alarms: they alert even when the app is closed or the screen is locked (title only).',
      'Reminders are rescheduled automatically after a reboot or update; the first reminder asks for notification permission.',
      'Windows fix: due reminders now sound, raise the window and show a dialog even when minimized or auto-locked (the app must be running).',
    ],
  ),
  ChangelogEntry(
    '2.8.0',
    [
      '新增記事提醒：每則筆記可設定提醒日期與時間，時間到響鈴並跳出對話框（只顯示標題）。',
      '首頁卡片顯示鬧鐘圖示，新增「提醒」分類；提醒時間會跟著同步。',
      'App 需開著且已解鎖才會響；關閉或鎖定期間到期的提醒會在下次開啟／解鎖時補上。',
    ],
    [
      'New note reminders: set a date and time on any note; the app rings and shows a dialog (title only) when it is due.',
      'Cards show an alarm icon and there is a new "Reminders" filter; reminder times sync too.',
      'The app must be open and unlocked to ring; reminders due while closed or locked appear on the next open / unlock.',
    ],
  ),
  ChangelogEntry(
    '2.7.2',
    [
      '同步：附件讀取失敗時取消上傳，不再用不完整的備份覆蓋雲端資料。',
      '同步：上傳前再確認雲端沒有被其他裝置更新，降低互相覆蓋。',
      '同步：資料夾新增與改名也會同步。',
      '鎖定時若還寫不進磁碟，未存內容會加密保留並在下次解鎖補存。',
      '還原／同步時檢查附件代號格式。',
    ],
    [
      'Sync: cancel the upload when an attachment cannot be read, instead of overwriting the cloud with an incomplete backup.',
      'Sync: re-check the cloud before uploading to reduce overwrites between devices.',
      'Sync: folder creation and renames now sync too.',
      'If saving still fails at lock time, unsaved content is kept encrypted and saved on the next unlock.',
      'Restore / sync now validates attachment IDs.',
    ],
  ),
  ChangelogEntry(
    '2.7.1',
    ['修正 Windows 視窗較寬時，首頁格狀顯示的記事本卡片過大的問題（手機不受影響）。'],
    ['Fixed oversized note cards in the home grid view on wide Windows windows (phones unchanged).'],
  ),
  ChangelogEntry(
    '2.7.0',
    [
      '新增雲端同步（Google 雲端硬碟）：在多台裝置間自動同步筆記，設定 → 雲端同步登入即可。',
      '同步檔在本機用同步密碼加密後才上傳，只存在 App 專用的隱藏資料夾；預設關閉。',
      '每則筆記以修改時間較新的為準，刪除也會同步。',
    ],
    [
      'New cloud sync (Google Drive): sync notes automatically between devices — sign in under Settings → Cloud sync.',
      'The sync file is encrypted on your device with the sync password before upload and stored only in the app\'s hidden data folder; off by default.',
      'The newer edit of each note wins; deletions are synced too.',
    ],
  ),
  ChangelogEntry(
    '2.6.5',
    [
      '附件改成資料庫寫入成功後才刪除，寫入失敗不會讓附件消失。',
      '返回鍵離開筆記時若存檔失敗，會提示並可重試。',
      '還原備份區分「密碼錯誤」與「寫入失敗」，失敗不再顯示成功。',
      '自動鎖定前會重試失敗的存檔；無主密碼模式也會清除解密暫存檔。',
    ],
    [
      'Attachments are deleted only after the database write succeeds.',
      'Leaving a note with Back shows an error and Retry if saving fails.',
      'Restore distinguishes wrong password from write failure; failures are never reported as success.',
      'Auto-lock retries a failed save first; no-password mode also clears decrypted temp files.',
    ],
  ),
  ChangelogEntry(
    '2.6.4',
    [
      '修正還原備份／匯入 CSV 可能刪到你選的原始檔的問題。',
      '「儲存」等寫入真正完成才顯示已儲存，失敗會提示並可重試。',
      '備份遇到讀不到的附件會警告，不再默默略過。',
      '鎖定時立即清除解密暫存檔。',
    ],
    [
      'Fixed restore / CSV import possibly deleting the file you picked.',
      '"Save" now waits for the real write; failures are shown and can be retried.',
      'Backups now warn about attachments that could not be read instead of skipping silently.',
      'Locking immediately removes decrypted temporary files.',
    ],
  ),
  ChangelogEntry(
    '2.6.3',
    ['Android 安裝檔只包含 64 位元 ARM，檔案大小約縮小一半，功能不變。'],
    ['The Android APK now includes only 64-bit ARM, roughly halving its size; features unchanged.'],
  ),
  ChangelogEntry(
    '2.6.2',
    [
      '首頁長按記事本：選單不再干擾拖曳，長按後繼續拖動就能移動位置。',
      '選單新增「複製到資料夾」：自動命名（原名 複製），附件一併複製。',
    ],
    [
      'Long-press menu no longer interferes with dragging; keep holding and drag to reorder.',
      'New "Copy to folder": copies the note with an automatic name (Name Copy), attachments included.',
    ],
  ),
  ChangelogEntry(
    '2.6.1',
    ['筆記內搜尋置中改用實際排版位置，修正 Windows 跳到第一行、Android 位置不固定。'],
    ['In-note search centering now uses the real layout position (fixes Windows jumping to the first line and inconsistent Android positions).'],
  ),
  ChangelogEntry(
    '2.6.0',
    [
      '筆記內搜尋跳到每個吻合的關鍵字時，都置中顯示；從首頁搜尋點進筆記，第一個吻合處也置中。',
      '首頁長按記事本會跳出與右上角「⋮」相同的選單；繼續按住拖動仍是自由移動。',
    ],
    [
      'In-note search centers every match on screen; the first match is centered when opened from home search.',
      'Long-pressing a note on the home screen opens the same menu as "⋮"; keep holding and drag to move it as before.',
    ],
  ),
  ChangelogEntry(
    '2.5.1',
    ['修正 Android 版 AI 辨識模型沒有放進安裝包的問題。'],
    ['Fixed the AI recognition model not being bundled into the Android build.'],
  ),
  ChangelogEntry(
    '2.5.0',
    ['Android 圖片轉文字：新增內建離線的「AI 辨識（PaddleOCR）」，預設使用，失敗時自動改用 ML Kit。'],
    ['Android image to text: new bundled offline "AI recognition (PaddleOCR)", used by default, falling back to ML Kit on failure.'],
  ),
  ChangelogEntry(
    '2.4.2',
    ['Windows 圖片轉文字：預設使用 AI 辨識，失敗時自動退回系統內建辨識。'],
    ['Windows image to text: AI recognition by default, with automatic fallback to the built-in OCR.'],
  ),
  ChangelogEntry(
    '2.4.1',
    ['AI 辨識改用官方 Python 執行環境，避免被防毒軟體誤刪。'],
    ['AI recognition now uses the official Python runtime to avoid antivirus false positives.'],
  ),
  ChangelogEntry(
    '2.4.0',
    ['Windows 圖片轉文字：新增內建離線的「AI 辨識（PaddleOCR）」引擎，在辨識視窗切換。'],
    ['Windows image to text: new bundled offline "AI recognition (PaddleOCR)" engine, switch it in the recognition window.'],
  ),
  ChangelogEntry(
    '2.3.1',
    ['修正 Android 版圖片轉文字辨識失敗（NullPointerException）。'],
    ['Fixed Android image-to-text failing with a NullPointerException.'],
  ),
  ChangelogEntry(
    '2.3.0',
    ['圖片轉文字：新增「在圖上選取文字」，直接在圖片上點選或框選要複製的內容。'],
    ['Image to text: new "Select text on the image" — tap or drag over the picture to choose what to copy.'],
  ),
  ChangelogEntry(
    '2.2.4',
    ['圖片轉文字：依位置還原欄位排列（標題 : 內容對齊），可用「保留排列」切換。'],
    ['Image to text: restores column layout from word positions; toggle with "Keep layout".'],
  ),
  ChangelogEntry(
    '2.2.3',
    ['圖片轉文字：新增「框選要辨識的範圍」；Windows 自動模式加入英文引擎與縮小處理。'],
    ['Image to text: new "Select area" crop; Windows Auto mode also tries the English engine and a downscaled variant.'],
  ),
  ChangelogEntry(
    '2.2.2',
    ['Windows 圖片轉文字：預設「自動」，試多種影像處理並挑最好的結果（深色底也能辨識）。'],
    ['Windows image to text: defaults to "Auto", trying several image treatments and keeping the best (works on dark backgrounds).'],
  ),
  ChangelogEntry(
    '2.2.1',
    ['Windows 圖片轉文字：新增加強影像、反相，以及「剪貼簿截圖轉文字」（Win+Shift+S 後直接辨識）。'],
    ['Windows image to text: new enhance / invert options and "clipboard screenshot to text" (Win+Shift+S, then recognize).'],
  ),
  ChangelogEntry(
    '2.2.0',
    [
      '新增圖片轉文字：手機可拍照掃描或選圖辨識；已存的附件圖片也能辨識；Windows 使用系統內建文字辨識。',
      '辨識結果先顯示可編輯的視窗，確認後插入筆記；全程離線，圖片不會上傳。',
    ],
    [
      'New image to text: scan with the phone camera or pick a photo; saved image attachments can be recognized too; Windows uses its built-in text recognition.',
      'The result is shown in an editable window before inserting into the note; fully offline, images are never uploaded.',
    ],
  ),
  ChangelogEntry(
    '2.1.3',
    [
      '格式列：編輯時鍵盤上方有標題、粗體、斜體、底線、文字顏色、清單、待辦、引用、程式碼等按鈕。',
      '待辦清單改為小圓框，檢視模式下可直接點選完成；清單按 Enter 自動接下一項。',
      '「圖片」升級為「附件」：新增手寫繪圖（多種筆粗細與顏色、螢光筆、橡皮擦）、影片、即時錄音、錄音檔，與筆記一起加密（影片、錄音單檔上限 30 MB）。',
      '另存新檔：可存成自訂副檔名的文字檔，或整則筆記連同附件打包成 .zip；附件也能單獨另存成原本格式。',
      '貼上 AI／網頁內容時，「Bash」等語言標籤加指令會自動顯示成程式碼框。',
    ],
    [
      'Formatting bar above the keyboard: heading, bold, italic, underline, text color, lists, checklist, quote, code and more.',
      'Round checkboxes you can tick in view mode; Enter continues a list.',
      '"Images" is now "Attachments": handwriting / drawing (pen widths, colors, highlighter, eraser), video, audio recording and audio files, encrypted with the note (30 MB per video / audio file).',
      'Save as file: a text file with any extension, or the whole note with its attachments as a .zip; attachments can also be saved individually in their original format.',
      'Pasted AI / web code that arrives as a language label (e.g. "Bash") plus commands is shown as a code block.',
    ],
  ),
  ChangelogEntry(
    '1.8.4',
    ['從網頁／AI 對話貼上時，「Bash」等語言名稱加指令會自動顯示成程式碼框，可一鍵複製。'],
    ['Pasted code that arrives as a language label plus commands (e.g. "Bash") is now shown as a code block with a copy button.'],
  ),
  ChangelogEntry(
    '1.8.3',
    ['修正 1.8.1／1.8.2 解鎖後無法開啟任何筆記與設定的問題。'],
    ['Fixed notes and Settings not opening after unlock in 1.8.1 / 1.8.2.'],
  ),
  ChangelogEntry(
    '1.8.2',
    [
      'Markdown 預覽新增表格：支援 | 格式的表格，也支援從網頁複製的 Tab 分隔表格。',
      '程式碼區塊改成深色底、等寬字，保留縮排與換行，並有「複製」按鈕，方便貼上 AI 產生的 bash 腳本。',
    ],
    [
      'Markdown preview now renders tables, both | tables and tab-separated tables copied from web pages.',
      'Code blocks use a dark monospace style, keep indentation and line breaks, and have a copy button (handy for AI-generated bash scripts).',
    ],
  ),
  ChangelogEntry(
    '1.8.1',
    [
      '修正第一次開啟時按「不設定密碼，直接使用」沒有反應的問題。',
      '修正鎖定畫面上的對話框（例如從備份檔還原時輸入備份密碼）可能無法開啟的問題。',
    ],
    [
      'Fixed "Use without a password" doing nothing on first launch.',
      'Fixed dialogs on the lock screen (e.g. entering the backup password when restoring) not opening.',
    ],
  ),
  ChangelogEntry(
    '1.8.0',
    [
      '移除 Google Drive 自動同步，改為手動匯出／匯入加密備份檔。',
      '新增語言切換：繁體中文／English（預設跟隨系統）。',
      '設定頁新增版本資訊、版本歷程，並可手動檢查 GitHub 上是否有新版本。',
      '第一次開啟時，可以直接從備份檔還原。',
      '之後的新版本可直接覆蓋安裝，筆記與設定不會消失。',
    ],
    [
      'Removed the automatic Google Drive sync. Use manual encrypted backup export/import instead.',
      'Added a language switch: 繁體中文 / English (follows the system by default).',
      'Settings now show the app version and version history, and can manually check GitHub for a newer version.',
      'On first launch you can restore directly from a backup file.',
      'Future versions install over the old one without losing your notes or settings.',
    ],
  ),
  ChangelogEntry(
    '1.7.0',
    [
      '新增「筆記鎖定」：任一筆記可用獨立的鎖定密碼保護。',
      '新增「不設定主密碼」模式，之後可在設定裡加上或移除主密碼。',
      '已鎖定的筆記不顯示預覽，也不納入密碼檢查。',
    ],
    [
      'Added note locking: protect any note with a separate lock password.',
      'Added a no-master-password mode; you can add or remove a master password later in Settings.',
      'Locked notes show no preview and are excluded from the password check.',
    ],
  ),
  ChangelogEntry(
    '1.6.0',
    [
      '首頁筆記可長按拖曳排序。',
      '每張筆記卡片新增三點選單：釘選、顏色、移到資料夾、刪除等。',
      '設定檔改用原子寫入，避免當機時損毀。',
    ],
    [
      'Long-press and drag notes on the home screen to reorder them.',
      'Each note card has a three-dot menu: pin, color, move to folder, delete and more.',
      'Settings are now written atomically to avoid corruption on crashes.',
    ],
  ),
  ChangelogEntry(
    '1.5.0',
    ['新增主題色（8 色）與深色純黑背景。', '新增 Markdown 預覽。'],
    ['Added 8 theme colors and a pure-black dark background.', 'Added Markdown preview.'],
  ),
  ChangelogEntry('1.4.0', ['新增筆記顏色。'], ['Added note colors.']),
  ChangelogEntry(
    '1.3.0',
    ['Google Drive 備份與同步。', '新增 Windows 版。'],
    ['Google Drive backup and sync.', 'Added a Windows version.'],
  ),
  ChangelogEntry(
    '1.0.0 – 1.2.0',
    [
      '加密筆記與帳號密碼、指紋解鎖、資料夾與標籤、自訂欄位、圖片、CSV 匯入、加密備份匯出與還原、密碼檢查、備份提醒。',
    ],
    [
      'Encrypted notes and logins, fingerprint unlock, folders and tags, custom fields, images, CSV import, encrypted backup export/restore, password check and backup reminders.',
    ],
  ),
];
