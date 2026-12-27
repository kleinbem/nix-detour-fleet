# nix-detour-fleet

Fleet-wide temporary package holds and local overrides consumed via `nix-detour` by `nix-config`, `nix-presets`, and `nix-devshells`. `CLAUDE.md` is a symlink to this file.

## Layout

| Path | What lives here |
|---|---|
| `flake.nix` | Exports `overlays.default` and `lib.mkOverlay` built on `kleinbem-dev/nix-detour`. |
| `held-packages.json` | Active package holds and fixes with reasons, upstream links, and release triggers. |
| `overrides/` | Local Nix package override expressions referenced by entries in `held-packages.json`. |
| `.github/workflows/` | `check.yaml` (evaluation/build validation), `release.yaml` (weekly automated release PRs + ntfy stale alerts), and `fleet-lint.yaml`. |
| `docs/architecture.md` | Overlay composition and hold lifecycle. |

## Conventions

- Every hold in `held-packages.json` must include a clear `reason`, an `upstream` issue/PR link (`link`), and a release condition (`untilVersion` or `releaseWhen`) whenever possible.
- Never reference `fix:` / `closes:` before external upstream links in commit messages or PR bodies — use `upstream:` or `tracking:`.
- Remove unused files in `overrides/` in the same PR that retires their hold entry.
- Verify with `nix flake check` before pushing.
