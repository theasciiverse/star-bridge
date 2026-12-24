# Changes from upstream

This is the Asciiverse packaging of
[Star Bridge](https://github.com/ashahide/star-bridge) by Andy Shahidehpour, a
starship bridge simulator in Go (Apache License 2.0, `LICENSE` and `NOTICE`).
Upstream is the `upstream` remote; this build is v0.7.3 (727165c, December 8,
2026). The `asciiverse` branch carries the changes below, so that updates merge
easily. The simulation, the officers and the texts are upstream's.

## Code

- **The forecast at 30 rows** (`internal/ui/app.go`, `README.md`): it was
  stacked under the reports from 32 rows on; 100x30 has room for it too.
- **Session log** (`internal/session/log.go`, new; `internal/ui`,
  `cmd/starbridge/main.go`): `LOG_LEVEL=info starbridge 2>starbridge.log` has
  the seed, the orders and the answers; `debug` adds keys and sizes.

The game writes no files and opens no connections.

## Packaging

- Upstream's workflows are removed on this branch (every push to its main
  branch makes a release).
- `.github/workflows/asciiverse-release.yml` (new): av archives for Linux,
  macOS and Windows, on x86-64 and ARM64, plus SHA256SUMS, on a `*-av.*` tag.
  `LICENSE`, `NOTICE` and `LEGAL.md` are in every archive.
- `.github/workflows/asciiverse-smoke.yml`, `asciiverse/smoke-local.py` (new):
  hub's smoke test against this repo's own release, for the time before the
  title is in the public catalog.
- `asciiverse/record-preview.sh`, `asciiverse/drive.py` (new): the catalog
  preview.
- `asciiverse/star-bridge.toml`, `.md`, `.cast` (new): the catalog manifest,
  store page and preview.
- `CLAUDE.md`, `PATCHES.md`, `UPSTREAM.md` (new): notes.
