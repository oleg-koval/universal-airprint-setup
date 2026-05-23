# AGENTS.md

AI agents working on this project should follow these guidelines.

## Context

This is the **universal AirPrint setup** project — a guide and reusable scripts for setting up AirPrint on any Linux NAS or server. It includes:
- Complete blog post guide (`posts/airprint-on-any-linux-nas.md`)
- Runnable shell scripts (`scripts/`)
- Configuration templates (`config/`)
- Docker setup for containerized deployment (`docker/`)
- Tests and CI/CD (TBD)

## Working on This Project

### When Adding Features or Fixes

1. **Read first:** Start with `README.md` and the blog post for context
2. **Keep it simple:** Shell scripts should be under 300 lines, clear and idiomatic
3. **Test manually:** Test scripts on actual hardware (Synology, Raspberry Pi, Ubuntu, or Docker) before committing
4. **Document changes:** Update README and blog post if behavior changes
5. **No cosmetic commits:** Bundle related changes into logical commits

### Code Standards

- **Scripts:** Bash/Shell — portable, POSIX-compatible, tested on multiple platforms
- **Line length:** No file over 300 lines
- **Comments:** Only for workarounds or non-obvious platform-specific behavior
- **Error handling:** Scripts must fail gracefully and report clear errors
- **Testing:** Test on all supported platforms (Synology DSM 7, Raspberry Pi OS, Ubuntu 24.04, Docker)

### Documentation

- **README.md:** Quick start, tested platforms, directory structure
- **Blog post:** Full narrative guide with rationale
- **Config files:** Inline comments only for tricky CUPS/Avahi directives
- **Script headers:** Description of what the script does and who should run it

### Git Workflow

- **Commit messages:** Start with verb (Add, Fix, Update, Refactor)
- **One logical unit per commit:** Don't mix unrelated changes
- **Test before committing:** Verify scripts work on target platform
- **Tag releases:** Version with `vX.Y.Z` when shipping to production

### Before Submitting PR

- [ ] All scripts tested on at least 2 platforms (Synology + Ubuntu recommended)
- [ ] README updated if behavior changed
- [ ] Blog post updated if setup instructions changed
- [ ] No hardcoded IP addresses or hostnames (use examples or variables)
- [ ] No secrets or credentials in any file

## What Not to Do

- Don't add platform-specific workarounds without documenting them
- Don't change CUPS/Avahi configs without testing on actual hardware
- Don't assume Linux distros are interchangeable (Synology DSM is very different from Ubuntu)
- Don't merge without testing on at least one physical platform
- Don't add Docker variants without ensuring they work with host network mode (Avahi needs it)

## Questions?

If unsure about a decision, ask: "Would this still work on a Synology NAS, Raspberry Pi, and Ubuntu 24.04?" If the answer is no, redesign it to work universally.
