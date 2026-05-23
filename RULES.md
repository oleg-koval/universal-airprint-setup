# RULES.md

This project follows the universal coding standards defined in the [oleg-koval/starters](https://github.com/oleg-koval/starters) collection.

## Key Standards

- **No file over 300 lines** — kept lean and focused
- **Pure functions by default** — side effects at boundaries
- **Prefer E2E tests** — test actual hardware, not mocks
- **Self-documenting code** — minimal comments except for workarounds
- **Pre-commit hooks** — catch issues before commit
- **Vertical Slice Architecture** — features organized by capability, not by layer

## How This Applies Here

**Scripts:** Each script has a single responsibility and can be understood in one read.

**Configs:** CUPS and Avahi configs are well-commented at tricky points (non-obvious directives).

**Documentation:** Blog post, README, and this guide replace inline comments.

**Testing:** Scripts are tested on actual hardware (Synology, Raspberry Pi, Ubuntu, Docker).

## For Contributors

See `AGENTS.md` and `CONTRIBUTING.md` for project-specific guidance.

---

**Full standards:** https://github.com/oleg-koval/starters/blob/main/RULES.md
