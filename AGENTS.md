# AGENTS.md — mbv-tui

Read this first. This repository is the TUI Client extracted from slatkin/mbv. It is **parked**:
the code is frozen at a pin, and changes here are deliberate.

## Facts

- Pin: `TUI_PIN_REV = 9212c34819996391d56c5fcedb72e2f6f4652732` (mbv `main`).
- Local crates: `crates/mbv-tui`, `crates/mbv-components`, `crates/mbv-render`,
  `crates/mbv-tui-support`. Every other `mbv-*` crate is a git dependency at the pin rev.
- Toolchain: `rust-toolchain.toml`. Lints: `[workspace.lints]` in `Cargo.toml`, `clippy.toml`.
- Frozen references: `docs/specs/` (removed mbv capabilities), `docs/architecture/` (TUI guides).

## Rules

- Do not edit the mbv crates here. Changes to shared mbv code belong in slatkin/mbv.
- To move the pin, follow "Bumping the pin" in `README.md`.
- Run Makefile gates in the foreground: `make format`, `make checks`, `make test`, `make build`.
- Do not stage `target/`. Commit only the files a change touches.
