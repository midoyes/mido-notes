# 更新紀錄

## 2.12.0
新功能：
- 記事內文可以直接放圖片：貼上或拖入圖片，圖片顯示在輸入框下方，文字裡留一個小圖示標籤（例如 🖼1）；原本的「附件」仍可使用，兩者並存。
- 像三星筆記一樣可以調整大小：拖曳圖片右下角的圓形把手放大縮小（寬度 10%～100%），大小會跟著筆記儲存；右上角 ✕ 可刪除圖片；點圖片放大檢視。
- Windows：複製圖片或用 Win+Shift+S 截圖後在內文按 Ctrl+V；也可把圖片檔拖進內文區，或在內文按滑鼠右鍵選「貼上圖片」。
- Android：從其他 App 複製圖片（相簿的「複製」、瀏覽器的「複製圖片」）後，在內文長按選「貼上圖片」；Gboard 也可從鍵盤剪貼簿貼圖。
- 附件按鈕新增「插入圖片到內文」「貼上剪貼簿的圖片到內文」。
- 內文圖片和附件一樣加密儲存，會跟著備份與雲端同步；Markdown 預覽（依調整的大小顯示在文字位置）、匯出、複製筆記都支援。過大的圖片自動縮小（最長邊 1920 像素）。
- 在內文剪下圖片標籤再於 1 分鐘內貼回來，可以復原圖片。
- 修正：新版建置環境下 APK 因 lint 工具錯誤而建置失敗的問題。

English:
New features:
- You can now put images directly in a note: paste or drag an image in; it appears below the text box, with a small tag (e.g. 🖼1) left in the text. Existing attachments still work alongside.
- Resize like Samsung Notes: drag the round handle at an image's bottom-right corner (10%–100% of the width); the size is saved with the note. The ✕ at the top-right deletes the image; tap an image to view it full screen.
- Windows: press Ctrl+V after copying an image or taking a Win+Shift+S screenshot, drag an image file into the body, or right-click and choose "Paste image".
- Android: copy an image from another app (gallery "Copy", browser "Copy image"), then long-press in the body and choose "Paste image"; Gboard can also paste from the keyboard clipboard.
- New "Insert image into the note" and "Paste clipboard image into the note" in the attachment menu.
- Body images are stored encrypted like attachments and go with backups and cloud sync; Markdown preview (shown at your chosen size), export and duplicate all support them. Very large images are downscaled (longest side 1920 px).
- Cut an image tag in the body and paste it back within 1 minute to restore the image.
- Fix: the APK build failure in the newer build environment caused by a lint tool error.

## 2.10.0
新功能：
- 設定提醒的「自訂日期」改成月曆畫面：可前後切換月份，每一格顯示農曆日期，並標示節氣與節日（春節、元宵、端午、中秋、除夕、元旦、和平紀念日、勞動節、國慶日等，節日為藍色），週末標紅、今天加框。
- 已經有提醒的日期，右上角會有紅色小圓點，選日期時一眼看出哪天已排提醒。
- 選定日期後下方會顯示完整日期與農曆（例如「農曆十月初二」），按「確定」再選時間。
- 農曆與節日標示只在繁體中文介面顯示。節日標示僅供參考，不含政府另行公布的補假與補班日。

English:
New feature:
- The custom date in "Set reminder" is now a month calendar: switch months with the arrows; every day shows its lunar date, with solar terms and holidays marked (Lunar New Year, Lantern, Dragon Boat, Mid-Autumn, New Year's Eve, New Year's Day, Peace Memorial Day, Labor Day, National Day, etc. — holidays in blue); weekends in red, today outlined.
- Days that already have a reminder get a small red dot, so you can see at a glance which days are taken.
- The selected date is shown in full with its lunar date below the grid; press OK, then choose the time.
- Lunar dates and holiday marks appear only in the Traditional Chinese interface. Holiday marks are for reference only and do not include government-announced make-up days off / working days.

## 2.9.2
修正與改善：
- 自動鎖定：設定「30 秒」時，App 在前景閒置 30 秒就會鎖定（原本最少等 60 秒）。
- 首頁長按選單：視窗很矮（手機橫放、Windows 小視窗）時，選單加上最大高度並可捲動，不會超出畫面。
- README 安全說明更正：除了手動檢查更新，也說明選用的 Google 雲端同步（預設關閉、只上傳加密備份）。

English:
Fixes and improvements:
- Auto-lock: with the "30 seconds" setting the app now locks after 30 seconds of foreground inactivity (it used to wait at least 60 seconds).
- Home long-press menu: on short windows (phone in landscape, small Windows window) the menu now has a maximum height and scrolls instead of running off screen.
- README security notes corrected: besides the manual update check they now describe the optional Google Drive sync (off by default, uploads only an encrypted backup).

## 2.9.1
新功能：
- Android 提醒改用系統通知與系統鬧鐘：即使 App 已關閉、被滑掉或螢幕鎖定，時間到時也會跳出通知並響鈴／震動；通知只顯示記事標題（不顯示內容），點通知打開 App，解鎖後會顯示提醒對話框並可打開記事。
- 手機重新開機或 App 更新後，會自動重新排程尚未處理的提醒；開機時已過期的會立刻補發通知。
- 第一次設定提醒時會詢問「通知」權限；若系統未開「鬧鐘與提醒」，會提示前往設定（不開也能提醒，但可能延遲幾分鐘）。
- 完成、稍後或刪除提醒後，通知與排程會一併取消。
- 注意：通知標題會出現在鎖定畫面與通知記錄（依手機的通知隱私設定而定）。部分手機的省電模式會限制背景鬧鐘，建議把本 App 設為「不限制電池用量」。
- Windows 修正：提醒時間到時，即使視窗最小化到工作列、或 App 已自動鎖定，也會響提示音、把視窗拉到最前面（工作列閃爍）並跳出提醒視窗（鎖定中只顯示標題，解鎖後可開啟記事或標示完成）。注意：App 要在執行中（不能完全關閉）才會提醒。

English:
New feature:
- On Android, reminders now use system notifications and the system alarm: even if the app is closed, swiped away or the screen is locked, a notification pops up with sound / vibration when the time comes. The notification shows only the note title (never the content); tap it to open the app, unlock, and the reminder dialog lets you open the note.
- After a phone reboot or an app update, pending reminders are rescheduled automatically; reminders that expired while the phone was off are delivered right after boot.
- The first time you set a reminder the app asks for the Notifications permission; if "Alarms & reminders" is not allowed it offers to open the setting (reminders still work without it, but may be a few minutes late).
- Completing, snoozing or deleting a reminder also cancels its notification and schedule.
- Note: the notification title may appear on the lock screen and in notification history (depending on your phone's notification privacy settings). Some phones' battery savers restrict background alarms; set this app to "Unrestricted" battery usage.
- Windows fix: when a reminder is due, even if the window is minimized to the taskbar or the app has auto-locked, it plays an alert sound, brings the window to the front (taskbar flashes) and shows a reminder dialog (title only while locked; unlock to open the note or mark it done). Note: the app must still be running (not fully closed).

## 2.8.0
新功能：
- 記事提醒：每則筆記可以設定提醒日期與時間（編輯畫面右上角「⋮」→「設定提醒」，或首頁卡片選單／長按選單）。可選「1 小時後」「今天 20:00」「明天 09:00」或自訂日期時間。
- 時間到時，App 會響鈴並跳出對話框，只顯示記事的標題（不顯示內容），可選「開啟」（打開記事）、「10 分鐘後再提醒」或「完成」；沒處理的提醒每分鐘再響一次。Android 使用系統通知音，Windows 使用系統提示音。
- 首頁卡片有提醒的會顯示鬧鐘圖示（已過期為紅色），並新增「提醒」分類，依提醒時間排序。
- 提醒時間會跟著筆記一起同步到其他裝置。
- 注意：這一版的提醒需要 App 開著（含最小化）而且已解鎖才會響；App 關閉或鎖定中到期的提醒，會在下次開啟、解鎖時補上。

English:
New feature:
- Note reminders: every note can have a reminder date and time (editor top-right "⋮" → "Set reminder", or the card menu / long-press menu on the home screen). Choose "In 1 hour", "Today 20:00", "Tomorrow 09:00" or a custom date and time.
- When the time comes the app rings and shows a dialog with the note's title only (not its content); choose "Open", "Remind in 10 min" or "Complete". Unhandled reminders ring again every minute. Android uses the system notification sound, Windows the system alert sound.
- Cards with a reminder show an alarm icon (red when overdue), and a new "Reminders" filter lists them sorted by time.
- Reminder times sync to your other devices together with the note.
- Note: in this version reminders ring only while the app is open (minimized is fine) and unlocked; reminders that come due while the app is closed or locked appear the next time you open or unlock it.

## 2.7.2
資料完整性與同步修正：
- 同步：只要有附件讀取失敗，就取消上傳並提示，不再用不完整的備份覆蓋雲端上完整的資料。
- 同步：上傳前會再確認雲端沒有被另一台裝置剛更新，有的話先重新合併再上傳，降低兩台同時同步時互相覆蓋的機會。
- 同步：資料夾改名、新增現在也會同步到其他裝置（原本只有筆記會）。
- 鎖定時若資料還是寫不進磁碟（例如空間不足），未存下的內容會加密保留在記憶體，下次解鎖時自動補存，不再因鎖定而遺失。
- 還原／同步備份時檢查附件代號格式，擋掉不合法的代號，避免特製備份寫到其他位置。

English:
Data integrity and sync fixes:
- Sync: if any attachment cannot be read, the upload is cancelled with a message instead of overwriting the complete data in the cloud with an incomplete backup.
- Sync: before uploading, the app re-checks that no other device has just updated the cloud file and re-merges if so, reducing overwrites when two devices sync at nearly the same time.
- Sync: creating and renaming folders now syncs to other devices too (previously only notes did).
- If data still cannot be written to disk when the vault locks (e.g. storage full), the unsaved content is kept encrypted in memory and saved again on the next unlock instead of being lost.
- Restore / sync now validates attachment IDs and rejects invalid ones, so a crafted backup cannot write outside the app's attachment folder.

## 2.7.1
修正：
- Windows（視窗較寬時）首頁「格狀」顯示的記事本卡片過大：視窗寬度超過 600 時，改為固定卡片大小、依視窗寬度自動增加欄數。手機畫面不受影響。

English:
Fixes:
- On Windows (wide windows) the grid view on the home screen showed oversized note cards. When the window is wider than 600, cards now keep a fixed size and the number of columns grows with the window width. Phone layouts are unchanged.

## 2.7.0
新功能：
- 雲端同步（Google 雲端硬碟）：在多台裝置之間自動同步筆記。到「設定 → 雲端同步」登入自己的 Google 帳號並設定同步密碼，兩台裝置用相同的 Google 帳號與同步密碼即可。開啟 App、解鎖、切回 App 時自動拉取，儲存後自動上傳，也可手動「立即同步」。
- 雲端檔案在本機用同步密碼加密後才上傳，存在 App 專用的隱藏資料夾，App 看不到雲端硬碟裡其他檔案；預設關閉。
- 合併規則同備份還原的「合併」：每則筆記以修改時間較新的為準，刪除也會同步。

English:
New feature:
- Cloud sync (Google Drive): sync notes automatically between devices. Go to Settings → Cloud sync, sign in with your own Google account and set a sync password; use the same Google account and sync password on both devices. It pulls when the app opens, unlocks or returns to the foreground, uploads automatically after saving, and can be run manually with "Sync now".
- The cloud file is encrypted on your device with the sync password before upload and stored in the app's hidden data folder; the app cannot see any other file in your Drive. Off by default.
- Merging follows the backup-restore "merge" rules: the newer edit of each note wins, and deletions are synced too.

## 2.6.5
資料完整性修正：
- 刪除附件（刪圖片／錄音、永久刪除、清空回收桶、取代全部還原）改成「資料庫成功寫入後才真正刪檔」，寫入失敗時附件不會先消失。
- 用返回鍵／返回手勢離開筆記時，若寫入失敗會跳出提示並可按「重試」，不再默默失敗。
- 還原備份時，把「密碼錯誤」與「寫入失敗（例如空間不足）」分開處理；寫入失敗不會再被誤認為密碼錯誤，也不會顯示還原成功。
- 自動鎖定前若上次存檔失敗，會先再試一次，避免未存的內容被清掉。
- 無主密碼模式下，進入背景／鎖定流程時也會清除解密暫存檔。

English:
Data integrity fixes:
- Attachment deletion (removing an image / recording, permanent delete, emptying the trash, replace-all restore) now removes the file only after the database has been written successfully, so a failed write never loses attachments.
- Leaving a note with the Back key / gesture now shows an error with a Retry button if the write fails, instead of failing silently.
- Restore now separates "wrong password" from "write failed (e.g. storage full)": a write failure is no longer mistaken for a wrong password and is never reported as success.
- Auto-lock retries a previously failed save before clearing memory, so unsaved content is not discarded.
- In no-master-password mode, decrypted temporary files are also cleared on the lock/background step.

## 2.6.4
資料安全與穩定性修正：
- 修正還原備份／匯入密碼 CSV 後，可能把你選的原始檔一起刪掉的問題（Windows 上選檔回傳的是原檔）。現在只清除 App 自己產生的暫存複本；CSV 也改成匯入結束後才清暫存，不再於確認前就刪。
- 按「儲存」會等加密寫入真正完成才顯示「已儲存」；若寫入失敗（例如空間不足），會留在編輯畫面並顯示錯誤，可清出空間後重試。
- 建立備份時，若有圖片或錄音讀取失敗，會明確警告有幾個附件沒放進備份，不再默默略過。
- 鎖定筆記本時，立刻清除播放影音／辨識圖片所留下的解密暫存檔。

English:
Data safety and reliability fixes:
- Fixed restoring a backup / importing a passwords CSV possibly deleting the file you picked (on Windows the picker returns the original file). Only the app's own temporary copies are removed now, and the CSV cleanup happens after the import finishes instead of before you confirm.
- "Save" now waits until the encrypted write has really finished before saying "Saved"; if the write fails (e.g. storage full) you stay in the editor with an error and can retry.
- Creating a backup now warns how many images / recordings could not be read and were left out, instead of skipping them silently.
- Locking the vault immediately removes the decrypted temporary files left by media playback and OCR.

## 2.6.3
- Android 安裝檔改為只包含 64 位元 ARM（arm64-v8a），檔案大小約縮小一半；辨識與其他功能不變。

English:
- The Android APK now includes only 64-bit ARM (arm64-v8a), roughly halving its size; recognition and all other features are unchanged.

## 2.6.2
- 首頁長按記事本：選單改成不會干擾拖曳，長按後繼續按住拖動就能照常移動記事本在首頁的位置（選單會自動收起）；放開不動則保留選單。
- 選單新增「複製到資料夾」：選一個資料夾（或不分類），複製出一份新記事本並自動命名（「原名 複製」，重複時加編號），附件也會一併複製。「移到資料夾」維持原本功能。

English:
- Home, long-press a note: the menu no longer interferes with dragging — keep holding and drag to move the note's position on the home screen (the menu closes automatically); release without moving to keep the menu.
- New menu item "Copy to folder": pick a folder (or none) to make a copy of the note with an automatic name ("Name Copy", numbered if it already exists); attachments are copied too. "Move to folder" works as before.

## 2.6.1
- 筆記內搜尋：改用輸入框實際排好版的位置來置中，修正 Windows 會跳到第一行、Android 位置不固定的問題。

English:
- In-note search: centering now uses the text field's real laid-out position, fixing jumps to the first line on Windows and inconsistent positions on Android.

## 2.6.0
- 筆記內搜尋：「上一個／下一個」跳到每個吻合的關鍵字時，都會捲到畫面正中央；從首頁搜尋點進筆記，第一個吻合處也置中。
- 首頁：長按記事本會跳出和右上角「⋮」相同的選單（移到資料夾、快速複製帳號／密碼、釘選、鎖定、顏色、刪除）；繼續按住並拖動，就是原本的自由移動（選單會自動收起）。搜尋結果中長按也能開選單。

English:
- In-note search: Previous / Next now scroll every match to the vertical center of the screen; the first match is centered too when you open a note from a home-screen search.
- Home: long-pressing a note opens the same menu as the top-right "⋮" (move to folder, quick copy account / password, pin, lock, color, delete); keep holding and drag to move it as before (the menu closes automatically). Long-press also works on search results.

## 2.5.1
- 修正 Android 版建置時 AI 辨識模型沒有放進安裝包的問題。

English:
- Fixed the AI recognition model not being bundled into the Android build.

## 2.5.0
- 圖片轉文字（Android）：新增「AI 辨識（PaddleOCR）」，內建離線模型，預設使用；可在辨識視窗切回標準（ML Kit）。AI 辨識失敗時自動改用 ML Kit。

English:
- Image to text (Android): new "AI recognition (PaddleOCR)" with a bundled offline model, used by default; switch back to Standard (ML Kit) in the recognition window. Falls back to ML Kit automatically if AI recognition fails.

## 2.4.2
- Windows 圖片轉文字：有 AI 辨識時預設使用它；AI 辨識失敗（例如被防毒擋掉）會自動改用系統內建辨識。

English:
- Windows image to text: AI recognition is now the default when available; if it fails (e.g. blocked by antivirus) the app automatically falls back to the built-in OCR.

## 2.4.1
- AI 辨識改用官方 Python 執行環境（不再使用自行打包的 exe），避免被防毒軟體誤判刪除。

English:
- AI recognition now runs on the official Python runtime instead of a self-packaged exe, to avoid antivirus false positives.

## 2.4.0
- 圖片轉文字（Windows）：新增「AI 辨識（PaddleOCR）」引擎，內建離線模型，對路徑、程式碼、英文與符號多的畫面比系統內建辨識準確很多。在辨識視窗的「辨識引擎」切換，預設仍是標準。

English:
- Image to text (Windows): new "AI recognition (PaddleOCR)" engine with a bundled offline model — far more accurate than the built-in OCR on paths, code, English and symbol-heavy screens. Switch it under "Engine" in the recognition window; the default is still Standard.

## 2.3.1
- 修正 Android 版圖片轉文字出現「辨識失敗：NullPointerException」的問題（release 版 R8 縮減造成）。

English:
- Fixed Android image-to-text failing with a NullPointerException in release builds (caused by R8 shrinking).

## 2.3.0
- 圖片轉文字：新增「在圖上選取文字」。辨識後可以直接在圖片上點單字、或拖曳框選範圍，只複製或帶回你要的那些字（從已選的字開始拖曳可取消），並依原本位置排列。

English:
- Image to text: new "Select text on the image" — tap words or drag a box over the picture to pick exactly what to copy or bring back, laid out as in the image (start a drag on a selected word to deselect).

## 2.2.4
- 圖片轉文字：依文字位置還原原本的排列（例如「標題 : 內容」整齊對齊的表格／終端機畫面），不再變成左欄一大塊、右欄一大塊；對齊的內容插入筆記時會自動放進程式碼區塊以維持等寬。可用「保留排列」開關切換。

English:
- Image to text: restores the original layout from word positions (e.g. aligned "label : value" tables / terminal screens) instead of left-column-then-right-column; aligned text is inserted into a code block to keep monospacing. Toggle with "Keep layout".

## 2.2.3
- 圖片轉文字：新增「框選要辨識的範圍」，可以只辨識照片中需要的那一塊（背景雜訊多時準確度差很多）。
- Windows：自動模式會同時試英文引擎，並加入「縮小大照片」的處理，改善拍螢幕照片的辨識。

English:
- Image to text: new "Select area to recognize" — crop to just the part you need (much more accurate on busy photos).
- Windows: Auto mode also tries the English engine and a downscaled variant, improving photos of screens.

## 2.2.2
- 圖片轉文字（Windows）：預設改為「自動」，會試原圖／加強／反相等多種處理並挑最像正常文字的結果；深色底、淺色字的畫面不再辨識成亂碼。

English:
- Image to text (Windows): now defaults to "Auto", trying original / enhanced / inverted variants and keeping the best result, so light-on-dark screens no longer come out as garbage.

## 2.2.1
- 圖片轉文字（Windows）：新增「加強影像」（放大、提高對比）與「反相（深色底）」選項，改善拍螢幕照片、深色底畫面的辨識；新增「剪貼簿截圖轉文字」，用 Win+Shift+S 截圖後直接辨識，比拍照準確。
- 修正 Android 版因 ML Kit 缺少日／韓／梵文模型類別而無法建置的問題。

English:
- Image to text (Windows): new "Enhance image" (upscale, higher contrast) and "Invert (dark background)" options for photos of screens and dark UIs; new "Clipboard screenshot to text" — take a screenshot with Win+Shift+S and recognize it directly, which is far more accurate than a photo.
- Fixed the Android build failing because ML Kit's unused Japanese / Korean / Devanagari model classes were missing.

## 2.2.0
- 新增「圖片轉文字」：
  - 手機：可直接拍照掃描，或從相簿選圖，把照片上的文字辨識出來；已存成附件的圖片，開啟後按右上角按鈕也能辨識。
  - Windows：選擇圖片檔，或對已存的附件圖片辨識，使用 Windows 內建的文字辨識。
  - 辨識結果先顯示在可編輯的視窗，確認後再插入筆記；可選擇同時把照片存成附件。
  - 全程在本機離線完成，圖片不會上傳。

English:
- New "Image to text":
  - Phone: scan with the camera or pick a photo to recognize its text; for an image already saved as an attachment, open it and tap the button at the top right.
  - Windows: pick an image file, or run it on a saved attachment, using Windows' built-in text recognition.
  - The result is shown in an editable window first; insert it into the note when you are happy, and optionally keep the photo as an attachment.
  - Everything runs offline on your device; images are never uploaded.

## 2.1.3
新功能：
- **格式列**：編輯時鍵盤上方出現一排按鈕（像 iPhone 備忘錄）：標題、粗體、斜體、底線、刪除線、文字顏色、項目符號、數字清單、待辦清單、引用、程式碼、連結、分隔線。
- **待辦清單**：前面是小圓框，在檢視模式下點一下就能勾選完成；按 Enter 自動接下一項。
- **附件**：筆記下方的「圖片」區升級為「附件」，除了相片，還可加入：
  - **手寫繪圖**：多種筆粗細、9 種顏色、螢光筆、橡皮擦、復原／重做。
  - **影片**：從相簿或檔案選擇，手機也可直接錄影。
  - **即時錄音**（最長 10 分鐘）與**錄音檔**。
  - 附件與筆記一起加密，單一影片或錄音上限 30 MB；點選後以系統播放器播放。
- **另存新檔**：把筆記存成文字檔（可自訂副檔名，如 .md、.txt、.html），或**整則筆記連同附件打包成 .zip**；每個附件也能單獨另存成原本格式。
- Markdown 預覽：貼上 AI／網頁內容時，「Bash」等語言標籤加指令會自動顯示成程式碼框。

English:
New features:
- **Formatting bar**: a row of buttons above the keyboard while editing (like iPhone Notes): heading, bold, italic, underline, strikethrough, text color, bullets, numbered list, checklist, quote, code, link, divider.
- **Checklists**: round checkboxes you can tick in view mode; Enter continues the list.
- **Attachments**: the "Images" area is now "Attachments". Besides photos you can add:
  - **Handwriting / drawing**: several pen widths, 9 colors, highlighter, eraser, undo / redo.
  - **Video**: from gallery or files, or record on your phone.
  - **Audio recording** (up to 10 minutes) and **audio files**.
  - Attachments are encrypted with the note; video / audio are limited to 30 MB each and play with the system player.
- **Save as file**: save a note as a text file (any extension, e.g. .md, .txt, .html) or **pack the whole note with its attachments into a .zip**; each attachment can also be saved on its own in its original format.
- Markdown preview: pasted AI / web content where code arrives as a language label (e.g. "Bash") plus commands is shown as a code block.

## 1.8.4
- 從網頁／AI 對話複製貼上時，若程式碼只剩「Bash」等語言名稱加指令（沒有 ``` 標記），預覽會自動還原成程式碼框，並可一鍵複製。

English:
- When pasting from web pages / AI chats, code that arrives as a language label (e.g. "Bash") followed by commands, without ``` fences, is now auto-rendered as a code block with a copy button.

## 1.8.3
- 修正 1.8.1／1.8.2 解鎖後無法開啟任何筆記與設定的問題（Windows、Android 都會發生）。

English:
- Fixed notes and Settings not opening after unlock in 1.8.1 / 1.8.2 (affected Windows and Android).

## 1.8.2
- Markdown 預覽新增表格：支援 `|` 格式的表格，也支援從網頁複製的 Tab 分隔表格。
- 程式碼區塊改成深色底、等寬字，保留縮排與換行，並有「複製」按鈕，方便貼上 AI 產生的 bash 腳本。

English:
- Markdown preview now renders tables, both `|` tables and tab-separated tables copied from web pages.
- Code blocks use a dark monospace style, keep indentation and line breaks, and have a copy button (handy for AI-generated bash scripts).

## 1.8.1
- 修正第一次開啟時按「不設定密碼，直接使用」沒有反應的問題。
- 修正鎖定畫面上的對話框（例如從備份檔還原時輸入備份密碼）可能無法開啟的問題。

English:
- Fixed "Use without a password" doing nothing on first launch.
- Fixed dialogs on the lock screen (e.g. entering the backup password when restoring) not opening.

## 1.8.0
- 移除 Google Drive 自動同步，改為手動匯出／匯入加密備份檔。
- 新增語言切換：繁體中文／English（預設跟隨系統）。
- 設定頁新增版本資訊、版本歷程，並可手動檢查 GitHub 上是否有新版本。
- 第一次開啟時，可以直接從備份檔還原。
- 之後的新版本可直接覆蓋安裝，筆記與設定不會消失。

English:
- Removed the automatic Google Drive sync; use manual encrypted backup export/import.
- Added a language switch: 繁體中文 / English (follows the system by default).
- Settings show the app version and version history, and can manually check GitHub for updates.
- On first launch you can restore directly from a backup file.
- Future versions install over the old one without losing notes or settings.

## 1.7.0
- 新增「筆記鎖定」：任一筆記的選項裡可以鎖定，開啟、快速複製、刪除前都要輸入「鎖定密碼」。
- 鎖定密碼和登入主密碼互相獨立，可以不同；在「設定 → 筆記鎖定密碼」設定、更改或移除。
- 新增「不設定主密碼」：第一次使用可選擇直接進入；之後可在設定裡加上或移除主密碼。
- 已鎖定的筆記不顯示內容預覽、搜尋只比對標題、不納入密碼檢查。

## 1.6.0
- 首頁筆記可長按拖曳排序（自訂排序，只存在本機）。
- 每張筆記卡片右側新增三點選單：釘選、顏色、移到資料夾、刪除等。
- 設定檔改用原子寫入，避免當機時損毀。

## 1.5.0
- 新增主題色（8 色）與深色純黑背景。
- 新增 Markdown 預覽。

## 1.4.0
- 新增筆記顏色。

## 1.3.0
- Google Drive 備份與同步（手機與電腦共用）。
- 新增 Windows 版。

## 1.0.0 ~ 1.2.0
- 加密筆記與帳號密碼、指紋解鎖、資料夾與標籤、自訂欄位、圖片、
  CSV 匯入、加密備份匯出與還原、密碼檢查、備份提醒。
