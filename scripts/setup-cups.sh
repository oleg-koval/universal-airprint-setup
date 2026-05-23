#!/bin/bash
# Configure CUPS for AirPrint

set -e

PRINTER_IP="${1}"
PRINTER_NAME="${2:-Brother-HL-1210W}"

if [ -z "$PRINTER_IP" ]; then
  echo "Usage: $0 <printer_ip> [printer_name]"
  echo "Example: $0 192.168.178.44 Brother-HL-1210W"
  exit 1
fi

echo "Configuring CUPS for AirPrint..."
echo "Printer IP: $PRINTER_IP"
echo "Printer Name: $PRINTER_NAME"
echo ""

# Kill running CUPS
echo "Stopping CUPS..."
sudo killall cupsd 2>/dev/null || true
sleep 2

# Create CUPS config
echo "Creating /etc/cups/cupsd.conf..."
sudo tee /etc/cups/cupsd.conf > /dev/null << 'EOF'
LogLevel warn
MaxLogSize 0
Listen 0.0.0.0:631
Port 631
Browsing On
BrowseLocalProtocols dnssd
DefaultAuthType Basic
WebInterface Yes

<Location />
  Allow @LOCAL
</Location>

<Location /admin>
  Order allow,deny
</Location>

<Location /admin/conf>
  AuthType Default
  Require user @SYSTEM
  Order allow,deny
</Location>

<Policy default>
  <Limit All>
    Order deny,allow
  </Limit>
</Policy>
EOF

# Start CUPS
echo "Starting CUPS..."
sudo /usr/bin/cupsd -F &
CUPS_PID=$!
sleep 2

# Add printer using LPD protocol
echo "Adding printer: $PRINTER_NAME at $PRINTER_IP"
sudo lpadmin -p "$PRINTER_NAME" -E -v "lpd://$PRINTER_IP"

# Verify
echo ""
echo "Printer configuration:"
lpstat -p -d

echo ""
echo "✓ CUPS setup complete"
