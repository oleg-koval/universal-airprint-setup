# Contributing to Universal AirPrint Setup

Thanks for your interest in improving this project!

## Before You Start

Read `AGENTS.md` for project standards. Key rules:
- Scripts must work on Synology DSM 7, Raspberry Pi OS, and Ubuntu 24.04 (at minimum)
- No file over 300 lines
- Test on actual hardware before submitting
- Self-documenting code — minimal comments

## How to Contribute

### Found a Bug?
1. Describe the issue clearly: what hardware, what OS, what happened
2. Include the exact command you ran
3. Share the error output (redact IPs/hostnames if sensitive)
4. Suggest a fix if you have one

### Want to Add a Feature?
1. **Check first:** Open an issue to discuss before implementing
2. **Design for universality:** Will it work on Synology + Raspberry Pi + Ubuntu?
3. **Test on hardware:** Don't test only in Docker or only on Ubuntu
4. **Keep it simple:** More code = more maintenance burden

### Submitting a PR

1. **Fork, branch, commit:**
   ```bash
   git checkout -b fix/your-fix-name
   git commit -m "Fix: clear description of what changed and why"
   ```

2. **Test on 2+ platforms** (ideally one embedded like Raspberry Pi, one desktop like Ubuntu)

3. **Update docs:**
   - README.md if behavior changed
   - Blog post if setup instructions changed
   - Config comments if directives are tricky

4. **Create PR with context:**
   - What was broken/needed
   - How you fixed it
   - Which platforms you tested

## Code Style

**Shell scripts:**
- Portable POSIX (avoid bash-isms when possible)
- Error handling: fail early, report clearly
- Variables: uppercase for config, lowercase for locals
- Comments: only for platform-specific workarounds or non-obvious invariants

**Example:**
```bash
#!/bin/bash
# Setup CUPS for AirPrint on Linux NAS
# Tested on: Synology DSM 7, Raspberry Pi OS, Ubuntu 24.04

set -e

PRINTER_IP="${1}"
if [ -z "$PRINTER_IP" ]; then
  echo "Error: printer IP required" >&2
  exit 1
fi

# Kill existing CUPS (workaround: on Synology, cupsd may be managed by dsm)
sudo killall cupsd 2>/dev/null || true
```

## Questions?

Open an issue and tag it `[question]`. We'll help you navigate the codebase.

## License

By contributing, you agree your work is licensed under MIT (see LICENSE).
