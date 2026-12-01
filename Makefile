# The TUI Client's gates. Flags mirror slatkin/mbv's Makefile, narrowed to the
# four crates this repository builds. Run every target in the foreground.
#
# PKG=<package> narrows checks and test to one package; the default is the
# whole workspace.
CARGO   = env -u DESTDIR -u MAKEFLAGS -u MAKEOVERRIDES -u MFLAGS cargo
PKG ?=
SCOPE = $(if $(PKG),-p $(PKG),--workspace)

.PHONY: checks format test build

checks:
	$(CARGO) clippy $(SCOPE) --all-targets -- -D warnings

format:
	$(CARGO) fmt --all

test:
	$(CARGO) nextest run --profile local $(SCOPE)

build:
	$(CARGO) build $(SCOPE)
