#!/bin/bash
# Start CUPS and Avahi daemons (for manual startup or cron)

# Give network time to come up
sleep 5

# Start CUPS
if ! pgrep cupsd > /dev/null; then
  echo "Starting CUPS..."
  /usr/bin/cupsd -F &
fi

sleep 2

# Start Avahi
if ! pgrep avahi-daemon > /dev/null; then
  echo "Starting Avahi..."
  /usr/sbin/avahi-daemon &
fi

sleep 2

# Verify
if pgrep cupsd > /dev/null && pgrep avahi-daemon > /dev/null; then
  echo "✓ AirPrint services started"
  exit 0
else
  echo "✗ Failed to start services"
  exit 1
fi
