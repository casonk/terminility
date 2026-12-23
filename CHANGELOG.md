# Changelog

All notable changes to `terminility` are documented here.

## Unreleased

- `tests/run_tests.sh` checks `tmux.conf` on a private tmux socket. Before, it loaded the config into the
  running tmux server.
- Reviewed historical gitleaks findings now live in `.gitleaksignore` as
  fingerprints instead of `.gitleaks-baseline.json`. The baseline copied
  whole commit messages into a tracked file, and one named a private
  repository. The full-history scan covers the same 12 findings.
- Added the portfolio-standard governance, continuity, and contributor baseline files.
