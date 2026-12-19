set positional-arguments
set shell := ["bash", "-euo", "pipefail", "-c"]

bun := require("bun")
forge := require("forge")

GLOBS_PRETTIER := "**/*.{js,json,md,yml}"
GLOBS_SOLHINT := "{src,test}/**/*.sol"

# Show available commands
default:
    @just --list

# Build the project
[group("commands")]
@build:
    {{ quote(forge) }} build
alias b := build

# Clean build artifacts
[group("commands")]
@clean:
    {{ quote(forge) }} clean
alias c := clean

# Run tests
[group("commands")]
@test *args:
    {{ quote(forge) }} test "$@"
alias t := test

# Verify fuzz properties with Echidna, optionally filtering by path or test name
[group("commands")]
@verify filter="":
    {{ quote(bun) }} scripts/verify.js "$@"

# Run all code checks
[group("checks")]
full-check: prettier-check solhint-check forge-check
alias fc := full-check

# Run all code fixes
[group("checks")]
full-write: prettier-write solhint-write forge-write
alias fw := full-write

# Check Forge formatting
[group("checks")]
@forge-check:
    {{ quote(forge) }} fmt --check
alias fgc := forge-check

# Format with Forge
[group("checks")]
@forge-write:
    {{ quote(forge) }} fmt
alias fgw := forge-write

# Check Prettier formatting
[group("checks")]
@prettier-check +globs=GLOBS_PRETTIER:
    {{ quote(bun) }} prettier --check --cache "$@"
alias pc := prettier-check

# Format with Prettier
[group("checks")]
@prettier-write +globs=GLOBS_PRETTIER:
    {{ quote(bun) }} prettier --write --cache "$@"
alias pw := prettier-write

# Check Solhint linting
[group("checks")]
@solhint-check +globs=GLOBS_SOLHINT:
    {{ quote(bun) }} solhint "$@"
alias shc := solhint-check

# Fix Solhint issues
[group("checks")]
@solhint-write +globs=GLOBS_SOLHINT:
    {{ quote(bun) }} solhint --fix --noPrompt "$@"
alias shw := solhint-write
