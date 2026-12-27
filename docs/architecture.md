# Architecture

High-level composition and lifecycle for `nix-detour-fleet`.

## System Overview

```mermaid
flowchart LR
  Holds["held-packages.json + overrides/"] --> Flake["flake.nix (nix-detour mkHolds)"]
  Flake --> Overlay["overlays.default / lib.mkOverlay"]
  Overlay --> Consumers["nix-config, nix-presets, nix-devshells"]
  Cron[".github/workflows/release.yaml (Weekly)"] --> Holds
```

## Layout & Key Entry Points

| Path | Role | Key Entry Points |
|---|---|---|
| `flake.nix` | Wraps `held-packages.json` with `nix-detour.lib.mkHolds` and exposes `overlays.default` and `lib.mkOverlay`. | `flake.nix` |
| `held-packages.json` | Declarative registry of currently held or patched packages and their release criteria. | `held-packages.json` |
| `overrides/` | Focused per-package Nix override expressions referenced from `held-packages.json`. | `overrides/age-plugin-tpm.nix`, `overrides/rust-system-libs.nix` |
| `.github/workflows/release.yaml` | Scheduled workflow probing unheld `nixos-unstable` builds, opening release PRs automatically, and alerting on holds older than 14 days. | `.github/workflows/release.yaml` |

## Invariants

1. **Temporary by design:** Every entry in `held-packages.json` carries a concrete upstream tracking link and release trigger so holds retire automatically once upstream fixes land.
2. **Composable overlay:** `lib.mkOverlay { extraOverlays }` lets consumers layer `nix-packages` before applying holds without circular flake inputs.
3. **Zero dead overrides:** Any file under `overrides/` must be actively referenced by `held-packages.json`.
