-- AppleScript to send iMessages to a list of phone numbers
-- This script reads phone numbers from a text file and sends an iMessage to each

on run {input, parameters}
	-- Path to the file containing phone numbers (one per line)
	set phoneNumbersFile to choose file with prompt "Select a text file with phone numbers (one per line):"
	
	-- Read the file contents
	set phoneNumbersList to paragraphs of (read phoneNumbersFile as «class utf8»)
	
	-- Prompt for the message to send
	set messageText to text returned of (display dialog "Enter the message to send:" default answer "")
	
	-- Check if message is empty
	if messageText is "" then
		display dialog "Message cannot be empty!" buttons {"OK"} default button 1
		return
	end if
	
	-- Counter for successful sends
	set successCount to 0
	set failCount to 0
	set failedNumbers to {}
	
	-- Loop through each phone number
	repeat with phoneNumber in phoneNumbersList
		set phoneNumber to phoneNumber as text
		
		-- Skip empty lines
		if phoneNumber is not "" then
			try
				-- Send iMessage using Messages app
				tell application "Messages"
					-- Create a new message
					set targetService to 1st account whose service type = iMessage
					set targetBuddy to participant phoneNumber of targetService
					send messageText to targetBuddy
				end tell
				
				set successCount to successCount + 1
				
				-- Small delay to avoid overwhelming the Messages app
				delay 0.5
				
			on error errMsg
				set failCount to failCount + 1
				set end of failedNumbers to phoneNumber
			end try
		end if
	end repeat
	
	-- Display summary
	set summaryMessage to "Messages sent successfully: " & successCount & return & "Failed: " & failCount
	
	if failCount > 0 then
		set summaryMessage to summaryMessage & return & return & "Failed numbers:" & return & (failedNumbers as text)
	end if
	
	display dialog summaryMessage buttons {"OK"} default button 1
	
	return input
end run
