#!/bin/bash
# Find printer IP on local network by scanning port 631 (IPP/CUPS)

echo "Scanning network for printers on port 631..."
echo "This may take a minute. Press Ctrl+C to stop."
echo ""

found=0
for ip in 192.168.1.{1..254}; do
  timeout 0.1 bash -c "</dev/tcp/$ip/631" 2>/dev/null && {
    echo "Found printer at: $ip"
    found=$((found + 1))
  }
done

if [ $found -eq 0 ]; then
  echo "No printers found on 192.168.1.x"
  echo ""
  echo "Try adjusting the subnet (e.g., 192.168.0.x, 10.0.0.x)"
  exit 1
else
  echo ""
  echo "Found $found printer(s). Use the IP in setup-cups.sh"
fi
