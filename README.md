# mbv-tui

The terminal (TUI) Client of mbv, split out of [slatkin/mbv](https://github.com/slatkin/mbv).

**Status: parked.** This repository holds the TUI crates as they stood at the pin below. It is not
the active development line; mbv's GUI and Owner work in `slatkin/mbv`.

## Pin

`TUI_PIN_REV` = `9212c34819996391d56c5fcedb72e2f6f4652732` (mbv `main`, on GitHub).

The four crates here (`mbv-tui`, `mbv-components`, `mbv-render`, `mbv-tui-support`) are local
path members. Every other `mbv-*` crate they use is a git dependency:

```toml
mbv-queue = { git = "https://github.com/slatkin/mbv", rev = "9212c34819996391d56c5fcedb72e2f6f4652732" }
```

Cargo fetches these by `rev` from GitHub, so the pinned commit must be on the remote.

## Bumping the pin

1. Choose an mbv commit on `origin/main`, and confirm it is pushed.
2. Replace the old rev in every crate manifest:
   `sed -i 's/9212c34819996391d56c5fcedb72e2f6f4652732/<new-rev>/g' crates/*/Cargo.toml`
3. Update `TUI_PIN_REV` in this README and in `AGENTS.md`.
4. Run `make checks`, `make test`, and `make build`, and fix only this repository's own wiring.
5. Name the old and new revs in the commit message.

## Gates

- `make format` — `cargo fmt --all`
- `make checks` — `cargo clippy --workspace --all-targets -- -D warnings`
- `make test` — `cargo nextest run --profile local --workspace`
- `make build` — `cargo build --workspace`

Set `PKG=<package>` to narrow `checks` and `test` to one package.

## Docs

- `docs/architecture/` — TUI frontend guide, component map, and surface ledger, moved from mbv.
- `docs/specs/<capability>/spec.md` — frozen copies of the capabilities whose specs were removed
  from mbv when the TUI left it. These are reference only, not kept current.
- `crates/mbv-tui/AGENTS.md` — agent guide for the TUI crate.
