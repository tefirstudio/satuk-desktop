# Satuk Desktop

[![Checks](https://github.com/tefirstudio/satuk-desktop/actions/workflows/check.yml/badge.svg)](https://github.com/tefirstudio/satuk-desktop/actions/workflows/check.yml)
[![Source sync](https://github.com/tefirstudio/satuk-desktop/actions/workflows/sync.yml/badge.svg)](https://github.com/tefirstudio/satuk-desktop/actions/workflows/sync.yml)

A lightweight, configurable Linux desktop project targeting independent Wayland and X11 sessions. The design centers on a shared Rust policy engine, one active window manager and an event-driven shell.

**First increment** · The shared policy library lives in [components/core](components/core/) and builds as part of this workspace: layout policy, a pure reducer, the configuration schema and a local IPC contract, verified by display-independent tests. The QA harness ([components/qa](components/qa/)) runs nested Xvfb scenarios with evidence and redaction checks, and the session launcher ([components/session](components/session/)) provides session entries, a startup graph and orderly logout. No window manager consumes the policy yet; the compositor and the X11 manager are being implemented in their repositories.

## User experience

Start with a calm, low-overhead desktop. Switch between floating, tiling and hybrid layouts without restarting applications. Reconfigure panels, actions, shortcuts and effects through one validated TOML file. A failed reload must preserve the current session. Support desktop language preferences, keyboard access and reduced motion.

Keep KDE Plasma and its login entry intact. The new sessions must work independently of SatukOS packaging. A standalone Xorg login must work without Wayland. XWayland provides compatibility inside the separate Wayland session.

## Components

| Development repository | Integrated copy | Responsibility |
| --- | --- | --- |
| [Desktop Core](https://github.com/tefirstudio/satuk-desktop-core) | [core](components/core/) | Shared layout policy, workspace state, keybindings, configuration and IPC contracts for Satuk Desktop. |
| [Wayland Compositor](https://github.com/tefirstudio/satuk-desktop-wayland) | [wayland](components/wayland/) | Smithay-based Wayland compositor and XWayland integration for Satuk Desktop. |
| [X11 Window Manager](https://github.com/tefirstudio/satuk-desktop-x11) | [x11](components/x11/) | Independent native X11 window manager for Satuk Desktop using x11rb. |
| [Desktop Shell](https://github.com/tefirstudio/satuk-desktop-shell) | [shell](components/shell/) | Lightweight panels, launcher, notifications, quick settings and workspace overview for Satuk Desktop. |
| [Session Manager](https://github.com/tefirstudio/satuk-desktop-session) | [session](components/session/) | Session startup, locking, power transitions and orderly logout for Satuk Desktop. |
| [Desktop Portals](https://github.com/tefirstudio/satuk-desktop-portal) | [portal](components/portal/) | Desktop portal integration, permission flows and screen sharing for Satuk Desktop. |
| [Desktop Themes](https://github.com/tefirstudio/satuk-desktop-themes) | [themes](components/themes/) | Portable themes, configurable layouts and low-overhead visual profiles for Satuk Desktop. |
| [Desktop QA](https://github.com/tefirstudio/satuk-desktop-qa) | [qa](components/qa/) | Functional acceptance, cross-session parity and performance measurements for Satuk Desktop. |

## Checking a clone

Run `bash scripts/check.sh` from the repository root with Bash and Git. The [manifest](sources.tsv) pins each component ID, upstream revision and source tree. Structural checks verify integrated copies. Rust formatting, lint, tests and a locked release build become mandatory when a Rust workspace exists.

## Updating sources

Use the individual component repository for development. After merging the component change, run **Actions → Sync desktop components** on main. A scheduled job also checks every six hours. The read-only job collects and checks the proposed source tree. A separate job reproduces that exact tree before a fast-forward. No changes produce no commit. Check the manifest after the run.

When adding the first Rust component or changing membership, use a clean suite feature branch. Run `bash scripts/sync.sh`, add or update the root Cargo workspace and lockfile, then run `bash scripts/check.sh`. Include workspace changes and imported snapshots in the same pull request. Keep components independently buildable. Never patch an imported tree directly.

## Project information

[Acceptance criteria](ACCEPTANCE.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Security policy](SECURITY.md)

License pending. No open source license has been granted.
