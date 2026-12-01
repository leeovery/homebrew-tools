# Claude Context: Homebrew Tools Repository

This file provides comprehensive context to Claude Code when working with the leeovery Homebrew tools repository.

## Repository Overview

**Homebrew Tools** is a private Homebrew tap containing formulas for personal CLI tools. Each release updates its tool's formula or cask here in one of two ways:

- **Pushed by press**: kit, mint, press, sitrep, spaceman, stitch, switchboard, terrace, portal and tick release through press, which writes their formula or cask whole, from the template in each project's own repo (`packaging/homebrew/<tool>.rb`), and pushes it to this tap itself. Nothing in this repo runs for them
- **Dispatched**: bash-toolkit and stitch-bash send a `repository_dispatch` from their own `update-homebrew-formula.yml`, and `.github/workflows/update-formula.yml` edits their formula's version and sums in place

A press project's formula or cask is changed in its template, in its own repo: a change made only here is undone by its next release.

## Available Tools

### Public (no token required)

**Tick** (`Formula/tick.rb`)
- Priority-based task scheduling CLI (Go, dual-arch macOS binaries)
- `brew install leeovery/tools/tick`

**Portal** (`Formula/portal.rb`)
- Interactive session picker for tmux (Go, dual-arch macOS binaries)
- `brew install leeovery/tools/portal`

**Switchboard** (`Formula/switchboard.rb`)
- Spreads Claude Code sessions across several Claude subscriptions (Go, dual-arch macOS binaries)
- `brew install leeovery/tools/switchboard`

**Terrace** (`Formula/terrace.rb`)
- Shared, gated infrastructure runs for you and your AI agent (Go, dual-arch macOS binaries)
- `brew install leeovery/tools/terrace`

**Press** (`Formula/press.rb`)
- press, which builds, signs, notarises and ships a project's release on a Mac (Go, dual-arch macOS binaries)
- `brew install leeovery/tools/press`

### Private (requires `HOMEBREW_GITHUB_API_TOKEN`)

**Stitch** (`Formula/stitch.rb`)
- The Go Stitch, the shipping tool (Go, dual-arch macOS binaries, `GitHubPrivateReleaseDownloadStrategy`)
- `version_scheme 1`, from 0.1.0, so its own semver reads as newer than the bash Stitch's 1.6.6, which this formula installed until then; it lives in stitch's template, so every release keeps it
- `brew install leeovery/tools/stitch`

**Stitch Bash** (`Formula/stitch-bash.rb`)
- The bash Stitch, for apps still on the old platform, run as `stitch-bash` (`GitHubPrivateReleaseDownloadStrategy`)
- Its script finds its library and templates beside itself, so all of it lives in `libexec`, behind a `stitch-bash` wrapper
- Updated by `update-formula.yml`: `tool=stitch-bash` with `version` and `sha256`, checked against `X.Y.Z` and 64 hex digits before they're written to the url and sha256 lines
- `brew install leeovery/tools/stitch-bash`

**Bash Toolkit** (`Formula/bash-toolkit.rb`)
- Modular bash library for terminal messaging and UI (its own private download strategy, below)
- Updated by `update-formula.yml`: `tool=bash-toolkit` with `version`, `sha256` and `asset_id`
- `brew install leeovery/tools/bash-toolkit`

### Casks

**SitRep** (`Casks/sitrep.rb`)
- The SitRep menu bar app, which carries and installs the sitrep Claude Code plugin (Swift, arm64 only, macOS 14+; bundle id `com.leeovery.sitrep`)
- Public since 18 November 2026: downloads the release's zip from its public URL, `https://github.com/leeovery/sitrep/releases/download/v<version>/SitRep-<version>.zip`, named by `[package] name` in sitrep's `.press.toml`, with no token and no download strategy of its own
- `auto_updates` unset, so `brew upgrade` updates the app; `livecheck` reads GitHub's latest release
- `binary` links the CLI the bundle carries for its plugin into Homebrew's bin, so a login shell finds `sitrep`
- `uninstall quit:` the app and its notices helper, `com.leeovery.sitrep.notices`; Homebrew opens again whichever it quit once an upgrade is done, and SitRep's start refreshes the plugin it carries. No `postflight`: Homebrew 7 deprecates it, and `postflight_steps` run in a sandbox where `open` finds no executable in the app (-10827, Homebrew 7.0.11)
- `zap` never takes `~/.local/state/sitrep`, which is the board itself, nor `~/Library/Logs/press`, where press logs every project's releases on a Mac that releases; `~/Library/Logs/SitRep`, where sitrep's release scripts logged before press, nothing writes now
- `brew install --cask leeovery/tools/sitrep`

**Spaceman** (`Casks/spaceman.rb`)
- The Spaceman menu bar app, which shows and names Spaces (Swift, universal arm64 and x86_64, macOS 26 Tahoe+; bundle id `com.leeovery.Spaceman`)
- Public: downloads the release's zip from its public URL, `https://github.com/leeovery/spaceman/releases/download/v<version>/Spaceman-<version>.zip`, named by `[package] name` in spaceman's `.press.toml`, with no token and no download strategy of its own
- `auto_updates` unset, so `brew upgrade` updates the app; `livecheck` reads GitHub's latest release
- `uninstall quit:` the app. No `binary` and no `postflight`
- `brew install --cask leeovery/tools/spaceman`

## Architecture

### Formula Structure
Two patterns exist:

**Public tools (tick, portal, switchboard, terrace, kit, mint, press):** Standard Homebrew formulas with dual-arch macOS support: `depends_on :macos`, then `on_arm` / `on_intel` blocks at the top level, each with its own URL and sha256. Not inside an `on_macos` block: Homebrew 7 checks a trusted tap's formulae for every OS and arch when it's tapped, and a formula with no URL on Linux fails it ("invalid syntax in tap!").

**Private tools (stitch, stitch-bash):** Use `GitHubPrivateReleaseDownloadStrategy`, defined in each formula:
- Requires `HOMEBREW_GITHUB_API_TOKEN`; without it the download stops, saying so
- Finds the asset by its file name in the release the URL names, through GitHub's API, so the formula keeps no asset IDs
- Hands the token to curl on stdin (`--header @-`), so it never shows in a command line; `secrets:` redacts it from any output, and `--disable` keeps a `~/.curlrc` out
- Raises `CurlDownloadStrategyError` on a failure, never `odie`, which Homebrew's download threads swallow as `Error: exit`
- Each formula holds the same strategy, so a change to it is made in each: stitch's in its template, in its own repo, stitch-bash's here
- stitch has `on_arm` / `on_intel` blocks as the public tools do; stitch-bash one archive

**bash-toolkit** keeps the older `GitHubPrivateRepositoryDownloadStrategy`, which maps version numbers to GitHub release asset IDs and falls back to a plain download without a token.

### Dispatched Updates (`update-formula.yml`)
`.github/workflows/update-formula.yml` updates the two formulae whose tools still dispatch:

1. **Trigger**: a `repository_dispatch` of `update-formula`, sent by the `update-homebrew-formula.yml` workflow in bash-toolkit's and stitch-bash's repos when a release is published; each builds the release's tarball, attaches it, and sends its version, sha256 and asset ID
2. **Process**: a branch per tool edits the formula: bash-toolkit's version, url and sha256 lines and its asset ID map; stitch-bash's url and sha256 lines alone, since its formula reads the version from the url and keeps no asset IDs, so the workflow ignores the `asset_id` it sends. It commits "Update <tool> formula to v…" as the GitHub Action; any other `tool` is refused
3. **One at a time**: a `concurrency` group queues a dispatch behind one running, so two can't race each other's `git push`. GitHub keeps only one pending run a group, so a third dispatch while one waits cancels the waiting one; a run times out after 5 minutes
4. **Named by its payload**: `run-name` makes each run "Update <tool> to v<version>"

## Development Patterns

### Adding New Tools
A tool released through press needs nothing in this repo but its documentation: press writes its formula or cask from the project's template. Add it to README.md and this file.

### Formula Maintenance
- A press project's formula or cask changes in its template, in its own repo, never here
- bash-toolkit's asset ID mapping is maintained by the workflow
- Manual updates should preserve the custom download strategy
- Version updates come from each tool's release, never by hand

### Testing Installation
```bash
# Test formula syntax
brew audit --strict Formula/[tool-name].rb

# Test local installation
brew install --build-from-source Formula/[tool-name].rb

# Test from tap
brew install leeovery/tools/[tool-name]

# Casks: Homebrew loads a cask only from a trusted tap, never from a path,
# so check a branch's cask from a scratch tap (brew tap-new --no-git, its
# Casks/ given the file, brew trust), then brew untrust and brew untap it
brew style --cask <tap>/[cask-name]
brew audit --cask --strict <tap>/[cask-name]
```

## Authentication Requirements

### For Users
- GitHub Personal Access Token with 'repo' scope
- Access to leeovery repositories
- Token set as `HOMEBREW_GITHUB_API_TOKEN` environment variable

### For Automation
- This repo holds no secrets: `update-formula.yml` pushes its commit with the built-in `GITHUB_TOKEN`, granted `contents: write`
- bash-toolkit and stitch-bash each hold a `CICD_PAT` secret, a token with `repo` scope that can dispatch to this repo

## Key Files

- `Formula/tick.rb` - Tick formula (public, dual-arch macOS)
- `Formula/portal.rb` - Portal formula (public, dual-arch macOS)
- `Formula/stitch.rb` - Stitch formula, the Go Stitch (private, dual-arch macOS, custom download strategy)
- `Formula/press.rb` - Press formula (public, dual-arch macOS)
- `Formula/stitch-bash.rb` - Stitch Bash formula, the bash Stitch as `stitch-bash` (private, custom download strategy)
- `Formula/bash-toolkit.rb` - Bash Toolkit formula (private, custom download strategy)
- `Casks/sitrep.rb` - SitRep cask (public, its release's zip by version in the url)
- `Casks/spaceman.rb` - Spaceman cask (public, its release's zip by version in the url)
- `.github/workflows/update-formula.yml` - Updates bash-toolkit's and stitch-bash's formulae on their dispatch
- `README.md` - Main documentation with installation instructions

## Important Notes

- Private tools (stitch, stitch-bash, bash-toolkit) require authentication; public tools (tick, portal, switchboard, terrace, kit, mint, press) and the casks do not
- bash-toolkit's asset IDs are updated by the workflow on each release; stitch, press and stitch-bash keep none
- The custom download strategy is essential for private repository access
- Public formulas use dual-arch sha256 checksums instead of asset IDs
- The workflow updates only bash-toolkit and stitch-bash, picked by the tool parameter in the payload; press pushes every other formula and cask
- Manual formula edits should preserve the asset ID mapping structure (private) or dual-arch block (public)