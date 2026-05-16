# Quick Start Guide

## Fastest Way to Use This Script

### Option 1: Script Editor (Easiest - 3 steps)

1. **Double-click** `send_imessages.scpt` to open it in Script Editor
2. Click the **Run button** (▶️) at the top
3. Follow the prompts:
   - Select your phone numbers file
   - Enter your message
   - Done!

### Option 2: Terminal (For Advanced Users)

```bash
cd /Users/veigar/tmp/Automator
osascript send_imessages.scpt
```

### Option 3: Create Automator App (One-time setup)

1. Open **Automator** (⌘+Space, type "Automator")
2. Choose **Application** as the document type
3. Search for "Run AppleScript" and drag it to the workflow
4. Open `send_imessages.scpt` in a text editor, copy all the code
5. Paste it into the Automator script area (replacing the default code)
6. Save as "Send iMessages.app" to your Desktop or Applications folder
7. Now you can double-click the app anytime to run it!

## What You Need

1. A text file with phone numbers (one per line, with country code)
   - Example: `phone_numbers_sample.txt` is included
2. Messages app signed in to iMessage
3. The phone numbers must be iMessage-enabled

## First Test

1. Edit `phone_numbers_sample.txt` and replace with your own test numbers
2. Run the script using any method above
3. Select `phone_numbers_sample.txt` when prompted
4. Enter a test message like "Testing bulk iMessage sender"
5. Check the results!

---

**Need help?** See the full README.md for detailed instructions and troubleshooting.
