# Universal AirPrint Setup

> Print from iOS and macOS to any network printer via your Linux NAS or server.

Universal AirPrint setup for **Synology DSM 7**, **Raspberry Pi**, **Ubuntu**, **Docker**, or any Linux server. CUPS + Avahi makes any network printer discoverable to Apple devices instantly.

## Quick Start

See `posts/airprint-on-any-linux-nas.md` for the complete guide.

TL;DR:
```bash
# Find printer IP
for ip in 192.168.1.{1..254}; do 
  timeout 0.1 bash -c "</dev/tcp/$ip/631" 2>/dev/null && echo "Found: $ip"
done

# Configure CUPS + Avahi (full steps in post)
sudo /usr/bin/cupsd -F &
sudo lpadmin -p Brother-HL-1210W -E -v lpd://192.168.178.44
sudo /usr/sbin/avahi-daemon &
```

## Tested On

- Synology DS918Plus (DSM 7.2)
- Raspberry Pi 4 (Raspberry Pi OS)
- Ubuntu 24.04 LTS
- Docker (Ubuntu 24.04 base)

## Printer Support

Tested with Brother HL-1210W. Should work with any network printer supporting:
- LPD (Line Printer Daemon)
- IPP (Internet Printing Protocol)
- TCP/631

## Platform-Specific Setup

See post for:
- **Synology**: cron-based auto-start
- **Ubuntu/Debian/Raspberry Pi**: systemd service
- **Docker**: Dockerfile included

## Directory Structure

```
.
├── README.md
├── posts/
│   └── airprint-on-any-linux-nas.md
├── scripts/
│   ├── find-printer.sh
│   ├── setup-cups.sh
│   ├── setup-avahi.sh
│   └── start-airprint.sh
├── docker/
│   └── Dockerfile
└── config/
    ├── cupsd.conf
    └── airprint-brother.service
```

## Troubleshooting

Printer disappears? → CUPS not listening on `0.0.0.0:631`
Print jobs stuck? → Paper jam or printer lost WiFi
Empty pages? → Wrong protocol (use LPD, not IPP)

See post for full troubleshooting.

## Contributing

PRs welcome. Include:
- Your NAS/hardware
- Your printer model
- Any platform-specific gotchas

## License

MIT
