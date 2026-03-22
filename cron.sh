#!/bin/bash

# Change to the script's folder (so files are created in same place)
cd "$(dirname "$0")"

# Memory log file
MEMORY_FILE="memory-file"

# Add current date & time to file
echo "[$(date)]" >> "$MEMORY_FILE"

# Add RAM usage info
free -h >> "$MEMORY_FILE"
echo "" >> "$MEMORY_FILE"

# Email settings
SUBJECT="Memory Usage Report"
EMAIL="vagrant"   # use local vagrant user for testing
MAIL_FILE="$MEMORY_FILE"

# Send the email
mail -s "$SUBJECT" "$EMAIL" < "$MAIL_FILE"

# Reset file at midnight (cron will run script at 0 0)
# The same file is overwritten next day automatically by appending
