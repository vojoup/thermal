# Ports read a generated `palette.json`

Thermal stays a Neovim-built repo with no Node or other toolchain, and `lua/thermal/palette.lua` stays the only hand-edited source. `build.lua` generates a committed `palette.json` that carries the Thermal version it was built from. A platform package such as the web/Tailwind one is a **Port**: a separate repo that vendors `palette.json` from a Thermal git tag and publishes on its own (the first is `vojoup/thermal-ui` on npm). We did this so that packaging, toolchains and UI roles stay out of the palette repo, and every Port reads one contract.

## Considered options

- **A CSS Target plus a `package.json` in Thermal, installed from git.** Rejected: it mixes npm packaging into the palette repo, and a git install drags the whole repo along.
- **Git submodule or npm-published palette data instead of vendoring.** Rejected for now. A vendored copy has the fewest moving parts, and palette changes show up as reviewable diffs in the Port.
- **Splitting Thermal now into a core repo (palette only) and a targets repo.** This is a likely future step, but too many moving parts today. Ports depend only on the schema of `palette.json`, not on where it lives, so that split would only change the URL a Port syncs from.

## Consequences

The `palette.json` schema is a public contract. Renaming or removing a key is a major Thermal release. Adding one is a minor release, and changing a hex is a patch.
