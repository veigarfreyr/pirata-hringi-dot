# iMessage Bulk Sender - macOS Automator Script

This AppleScript allows you to send iMessages to multiple phone numbers from a list automatically.

## Files Included

- **send_imessages.scpt** - The main AppleScript that sends iMessages
- **phone_numbers_sample.txt** - Sample file showing the format for phone numbers
- **README.md** - This file with instructions

## Prerequisites

- macOS with Messages app configured
- iMessage account set up and signed in
- Phone numbers must be registered with iMessage (or they will fail)

## Setup Instructions

### Method 1: Using Automator (Recommended)

1. Open **Automator** (Applications > Automator)
2. Create a new **Application**
3. In the search bar, find and add "Run AppleScript" action
4. Replace the default script with the contents of `send_imessages.scpt`
5. Save the application (e.g., "Send iMessages.app")
6. Double-click the saved application to run it

### Method 2: Using Script Editor

1. Open **Script Editor** (Applications > Utilities > Script Editor)
2. Open the `send_imessages.scpt` file
3. Click the "Run" button (▶️) to execute

### Method 3: Using Terminal

```bash
osascript send_imessages.scpt
```

## How to Use

1. **Prepare your phone numbers file:**
   - Create a text file with one phone number per line
   - Use the format: `+1234567890` (include country code)
   - See `phone_numbers_sample.txt` for an example
   - Empty lines will be skipped

2. **Run the script:**
   - When prompted, select your phone numbers file
   - Enter the message you want to send
   - The script will send the message to all numbers

3. **Review the results:**
   - A summary dialog will show successful and failed sends
   - Failed numbers will be listed (usually means they're not registered with iMessage)

## Phone Number Format

Your text file should look like this:

```
+1234567890
+0987654321
+1122334455
```

**Important Notes:**
- One phone number per line
- Include country code (e.g., +1 for US/Canada)
- No spaces or special characters except the + prefix
- Empty lines are automatically skipped

## Features

- ✅ Reads phone numbers from a text file
- ✅ Prompts for custom message
- ✅ Sends iMessages via Messages app
- ✅ Tracks successful and failed sends
- ✅ Shows summary with results
- ✅ Includes delay between messages to avoid overwhelming the system
- ✅ Error handling for invalid numbers

## Troubleshooting

**"Failed to send" errors:**
- Ensure the phone number is registered with iMessage
- Check that Messages app is running and signed in
- Verify phone number format includes country code

**Permission errors:**
- Grant Automator/Script Editor access to Messages in System Settings > Privacy & Security > Automation

**Script won't run:**
- Make sure Messages app is open and signed in to iMessage
- Check that you have an active internet connection

## Customization

You can modify the script to:
- Change the delay between messages (currently 0.5 seconds)
- Add custom formatting to messages
- Include timestamps or personalization
- Log results to a file

## Safety Notes

⚠️ **Use Responsibly:**
- Only send messages to people who have consented
- Avoid sending spam or unsolicited messages
- Be aware of message rate limits
- Test with a small list first

## License

Free to use and modify for personal use.
