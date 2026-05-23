#!/bin/bash
# Configure Avahi for AirPrint discovery

set -e

PRINTER_NAME="${1:-Brother-HL-1210W}"
PRINTER_MODEL="${2:-Brother HL-1210W}"

echo "Configuring Avahi for AirPrint..."
echo "Printer Name: $PRINTER_NAME"
echo "Printer Model: $PRINTER_MODEL"
echo ""

# Create Avahi service file
echo "Creating Avahi service definition..."
sudo tee "/etc/avahi/services/airprint-${PRINTER_NAME,,}.service" > /dev/null << EOF
<?xml version="1.0" standalone='no'?>
<!DOCTYPE service-group SYSTEM "avahi-service.dtd">
<service-group>
  <name>AirPrint Server - $PRINTER_MODEL</name>
  <service>
    <type>_ipp._tcp</type>
    <port>631</port>
    <txt-record>txtvers=1</txt-record>
    <txt-record>qtotal=1</txt-record>
    <txt-record>rp=printers/$PRINTER_NAME</txt-record>
    <txt-record>ty=$PRINTER_MODEL</txt-record>
    <txt-record>pdl=application/postscript,image/urf</txt-record>
    <txt-record>URF=W8,SRGB24,CP255</txt-record>
  </service>
</service-group>
EOF

# Start Avahi
echo "Starting Avahi daemon..."
sudo /usr/sbin/avahi-daemon &
sleep 2

echo ""
echo "Verifying Avahi registration..."
sleep 2
avahi-browse -a 2>/dev/null | grep -i airprint || {
  echo "⚠ AirPrint not yet visible. This is normal. Check again in 5 seconds."
}

echo ""
echo "✓ Avahi setup complete"
echo ""
echo "Test from iOS: Settings > Printers & Scanners"
echo "Test from macOS: System Preferences > Printers & Scanners"
