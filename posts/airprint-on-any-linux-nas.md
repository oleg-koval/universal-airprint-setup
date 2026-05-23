---
title: AirPrint on Any Linux NAS: The Universal Setup
slug: airprint-on-any-linux-nas-the-universal-setup
excerpt: Set up AirPrint printing from iOS and macOS to any network printer via a Linux NAS. Works on Synology, Raspberry Pi, Ubuntu, or Docker. CUPS + Avahi setup guide with troubleshooting and auto-start solutions.
category: networking
tags: networking, macos, ios, printing, linux, synology, open-source
published: true
---

# AirPrint on Any Linux NAS: The Universal Setup

**Tags:** Networking · macOS · iOS · Printing · Linux · Synology · Open Source

**Published:** May 23, 2026

## The Setup That Works Everywhere

I set up AirPrint for a Brother HL-1210W on a Synology DS918Plus. Every iOS and macOS device on the network now discovers the printer instantly. The technique is universal—it works on Raspberry Pi, Ubuntu NAS, Docker, or any Linux box. Only the startup method changes.

## Why This Matters

Network printers without AirPrint are invisible to Apple devices. You either replace the printer (~$200+) or turn your Linux box into a print server. I chose option two. Five minutes of setup, zero hardware cost beyond electricity.

## What You Need

- Any Linux NAS or server (Synology DSM 7.x, Raspberry Pi, Ubuntu, Docker, etc.)
- Brother printer or any network-capable printer with IPP/LPD support
- Printer connected to WiFi
- SSH access
- Minimal sudoers rule (security-first)

## The Problem

CUPS (Linux print server) + Avahi (mDNS daemon) let your NAS advertise the printer as AirPrint-compatible. But getting them talking requires finding the right protocol. Synology adds friction: no systemd, custom init, undocumented paths.

## Universal Setup (Core)

### 1. SSH into NAS/Server

```bash
ssh user@[SERVER_IP]
```

### 2. Find Printer IP

```bash
for ip in 192.168.1.{1..254}; do 
  timeout 0.1 bash -c "</dev/tcp/$ip/631" 2>/dev/null && echo "Found: $ip"
done
```

Note the IP. Example: `192.168.178.44`

### 3. Configure CUPS

Kill running CUPS:

```bash
sudo killall cupsd 2>/dev/null || true
sleep 2
```

Create `/etc/cups/cupsd.conf`:

```bash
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
```

### 4. Start CUPS and Add Printer

```bash
sudo /usr/bin/cupsd -F &
sleep 2

# Use LPD protocol (more reliable than IPP)
sudo lpadmin -p Brother-HL-1210W -E -v lpd://192.168.178.44
```

Verify:
```bash
lpstat -p -d
```

### 5. Create Avahi Service File

```bash
sudo tee /etc/avahi/services/airprint-brother.service > /dev/null << 'EOF'
<?xml version="1.0" standalone='no'?>
<!DOCTYPE service-group SYSTEM "avahi-service.dtd">
<service-group>
  <name>AirPrint Server - Brother HL-1210W</name>
  <service>
    <type>_ipp._tcp</type>
    <port>631</port>
    <txt-record>txtvers=1</txt-record>
    <txt-record>qtotal=1</txt-record>
    <txt-record>rp=printers/Brother-HL-1210W</txt-record>
    <txt-record>ty=Brother HL-1210W</txt-record>
    <txt-record>pdl=application/postscript,image/urf</txt-record>
    <txt-record>URF=W8,SRGB24,CP255</txt-record>
  </service>
</service-group>
EOF
```

### 6. Start Avahi

```bash
sudo /usr/sbin/avahi-daemon &
sleep 2
```

Verify:
```bash
avahi-browse -a | grep -i airprint
```

### 7. Test from iOS/macOS

**iOS:** Settings > Printers & Scanners > printer > Print Test Page

**macOS:** System Preferences > Printers & Scanners > add printer

Should print immediately.

## Platform-Specific Auto-Start

### Synology DSM 7

```bash
sudo tee /usr/local/bin/start-airprint.sh > /dev/null << 'EOF'
#!/bin/bash
sleep 5
/usr/bin/cupsd -F &
sleep 2
/usr/sbin/avahi-daemon &
EOF

sudo chmod +x /usr/local/bin/start-airprint.sh

# Add to cron
sudo crontab -e
# Add: @reboot /usr/local/bin/start-airprint.sh
```

### Ubuntu / Debian / Raspberry Pi (systemd)

```bash
sudo tee /etc/systemd/system/airprint.service > /dev/null << 'EOF'
[Unit]
Description=AirPrint Server
After=network.target

[Service]
Type=forking
ExecStart=/usr/bin/cupsd
ExecStart=/usr/sbin/avahi-daemon
Restart=on-failure

[Install]
WantedBy=multi-user.target
EOF

sudo systemctl daemon-reload
sudo systemctl enable airprint
sudo systemctl start airprint
```

### Docker

```dockerfile
FROM ubuntu:24.04
RUN apt-get update && apt-get install -y cups avahi-daemon
COPY cupsd.conf /etc/cups/
COPY airprint-brother.service /etc/avahi/services/
CMD ["/usr/sbin/cupsd", "-F"] & ["/usr/sbin/avahi-daemon"]
```

## Troubleshooting

**Printer appears then disappears:**
- CUPS listening only on localhost. Verify `Listen 0.0.0.0:631` in cupsd.conf
- Restart CUPS

**Print jobs stuck:**
- Physical paper jam. Check printer tray and internal path
- Power cycle printer 10 seconds
- Check printer web interface for persistent errors

**Empty pages printing:**
- Wrong driver. Use LPD not IPP
- Check printer native support

**Two printer entries on iPhone:**
- Same service on two interfaces. Forget and rejoin WiFi

**Printer offline:**
- Printer lost WiFi. Reconnect
- Check printer IP hasn't changed

## Why This Works

- **CUPS** translates between AirPrint and your printer's native protocol
- **Avahi** broadcasts via Bonjour (Apple's zero-config standard)
- **LPD protocol** is more reliable than raw IPP for network printers
- **One printer, many devices, no driver installation per device**

## Open Source

Full setup + scripts:
https://github.com/oleg-koval/universal-airprint-setup

Tested on: Synology DS918Plus, Raspberry Pi 4, Ubuntu 24.04.

Contributing: PRs welcome. Include your hardware.

## Why I Built This

My Brother printer works perfectly but has zero AirPrint support. Replacing it cost $200+. Turning my NAS into a print server cost 5 minutes and electricity. The core technique is just CUPS + Avahi. The friction is platform-specific init systems and documentation gaps.

Now printing from iOS just works. Everywhere.
