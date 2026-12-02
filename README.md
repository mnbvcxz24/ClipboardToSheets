# ClipboardToSheets

A small Windows system-tray app that sends copied clipboard text to a Google Sheet.

## Requirements

- Windows 10 or 11
- Python 3.10 or newer installed and available from the command line
- A Google account

You do not need to install the Python packages manually. `RUN.bat` installs the packages listed in `requirements.txt` the first time you launch the app.

## Setup

### 1. Get the project

Download this repository as a ZIP and extract it, or clone it with Git. Keep the project files together in one folder.

### 2. Create Google API credentials

1. Open the [Google Cloud Console](https://console.cloud.google.com/).
2. Create a project, or select an existing project.
3. Open **APIs & Services → Library**.
4. Find and enable both:
   - [Google Sheets API](https://console.cloud.google.com/apis/library/sheets.googleapis.com)
   - [Google Drive API](https://console.cloud.google.com/apis/library/drive.googleapis.com)
5. Open **IAM & Admin → Service Accounts** and create a service account. A name such as `ClipboardToSheets` is fine. You do not need to grant it a project role for this app.
6. Open the new service account, go to **Keys → Add Key → Create new key**, choose **JSON**, and create the key.
7. Move the downloaded JSON file into the project folder (the same folder as `RUN.bat`) and rename it exactly:

   `credentials.json`

Keep this file private. Do not commit it to GitHub or send it to anyone.

### 3. Create and share your Google Sheet

1. Create a spreadsheet in [Google Sheets](https://sheets.google.com/).
2. Name it, for example, `Clipboard Log`.
3. Rename the first worksheet tab at the bottom to exactly `RAW`.
4. Copy the spreadsheet ID from its URL. It is the part between `/d/` and `/edit`.

   Example URL:

   `https://docs.google.com/spreadsheets/d/1AbC_example_ID_123/edit#gid=0`

   Spreadsheet ID:

   `1AbC_example_ID_123`

5. In Google Cloud Console, open the service account you created and copy its email address.
6. In Google Sheets, click **Share**, add that service account email, and give it **Editor** access.

Sharing the sheet with the service account is required; enabling the APIs alone does not grant access to the spreadsheet.

### 4. Add the app configuration

In the same folder as `RUN.bat`, create a new file named exactly `secret.py`. Make sure Windows has not added a hidden `.txt` extension.

Put this in the file, replacing the example ID with your spreadsheet ID:

```python
SPREADSHEET_KEY = "YOUR_SPREADSHEET_ID"
SPREADSHEET_NAME = "Clipboard Log"
```

Use the spreadsheet name you chose in Google Sheets. The app currently uses a worksheet tab named `RAW`; keep that tab name as shown above.

### 5. Launch the app

Double-click `RUN.bat`.

- The first launch checks Python and installs the required packages.
- If the setup checks pass, the app starts without leaving a command window open.
- If a setup error appears, read the message in the command window before it closes; launch `RUN.bat` from Command Prompt if you need to inspect it.

## Use

- Click **Turn ON** to start sending new clipboard text to Google Sheets.
- Click **Turn OFF** to pause logging.
- Click **Reconnect** if the Google Sheets connection fails.
- The tray icon near the Windows clock is green while logging is ON and gray while it is OFF.
- Closing the main window hides the app in the system tray. Right-click the tray icon to show the app, toggle logging, or exit.
- Values are written in this zigzag order: `A1`, `B1`, `A2`, `B2`, and so on. No timestamps are written.

## Troubleshooting

| Problem | What to check |
|---|---|
| `credentials.json` is missing | Confirm the JSON key is in the same folder as `RUN.bat` and is named exactly `credentials.json`. |
| Google authentication or permission error | Confirm both APIs are enabled and that the spreadsheet is shared with the service account email as **Editor**. |
| Spreadsheet not found | Check the ID in `secret.py`; copy only the part between `/d/` and `/edit` from the spreadsheet URL. |
| Worksheet `RAW` not found | Rename the spreadsheet tab to exactly `RAW`. |
| Python is not found | Confirm Python 3.10+ is installed and the `python` or `py` command works in Command Prompt. |
| A Python module is missing | Run `RUN.bat` again with an internet connection so it can install the requirements. |

## Privacy and safety

When logging is ON, copied text is sent to your configured Google Sheet. Do not copy passwords, authentication codes, or other sensitive information while logging is enabled. Turn logging OFF before copying anything you do not want recorded.

Keep both `credentials.json` and `secret.py` private. They are excluded from Git by `.gitignore`; do not remove those ignore rules or upload these files to the repository.
