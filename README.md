# Homebrew Tap

A personal Homebrew tap of third-party software, kept current with each upstream by a daily workflow.

## Packages

| Name | Kind | Description |
| --- | --- | --- |
| upgit | formula | Upload tool for various cloud storage services |
| kazumi | cask | Anime streaming application |
| neriplayer | cask | Multi-source streaming and local music player with word-synced lyrics |
| opentrack | cask | Menu bar app tracking Claude Code and Codex usage limits and cost (Apple Silicon) |
| tasks | cask | Open-source to-do list and task manager (Tasks.org) |

```bash
brew tap tshanli/tap
brew install tshanli/tap/<name>   # formulas and casks alike
```

## Updates

`.github/workflows/update.yml` runs `scripts/update.nu` daily at 1 AM UTC, or from the Actions tab for all packages or one. Each updated package is pushed to `main` as its own commit. A package whose download fails keeps its last good version and is retried the next day; the others still update.

`scripts/packages.toml` lists each package, its upstream and how it is tracked (see `GLOSSARY.md`).

To add a package, add its `.rb` file under `Formula/` or `Casks/` and an entry in `scripts/packages.toml` (a test checks the two match), in its own pull request.

## Testing

```bash
nu scripts/test.nu   # needs nu, ruby, git, curl, python3

# optional: dry-run the workflow (needs act and Docker)
act workflow_dispatch -n -W .github/workflows/update.yml --container-architecture linux/amd64
```
