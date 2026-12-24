# Star Bridge (Asciiverse packaging)

Andy Shahidehpour's bridge simulator (Go, Bubble Tea v2, Apache-2.0), packaged
for the Asciiverse catalog (id `star-bridge`, command `starbridge`, kind
`game`, genre `simulation`). Not our code: keep our changes small and separate,
and list every one in PATCHES.md.

- `upstream` is github.com/ashahide/star-bridge (releases from `main`); ours is
  branch `asciiverse`, `origin` github.com/theasciiverse/star-bridge. Never
  push upstream's tags.
- Build: `go build -o out/starbridge ./cmd/starbridge`; test: `go test ./...`.
- Release: tag `v<upstream version>-av.<n>` and push it.
- The game writes no files. A mission can be replayed with `--seed`.
- Preview: `asciiverse/record-preview.sh out/starbridge`.
- Catalog drafts: `asciiverse/star-bridge.toml` and `.md`, copied to hub.
- Upstream is at milestone 7 of 10 and moves fast: new scenarios change the
  store page.
