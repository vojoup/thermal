# Releasing

Thermal's config for the shared `release` skill.

- **Version:** `M.version` in `lua/thermal/palette.lua`. The build copies it into `palette.json`. The VS Code and Chrome extensions have their own versions and aren't part of a release.
- **Build and checks:** `make all`, which runs the WCAG check, the build and the previews. It must pass and leave no diff.
- **Bump table:** the rules next to `M.version` in `palette.lua`, which are the same as the README's. `palette.json` is the public contract they protect.
- **What to diff:** `palette.json` between the last tag and HEAD. Name each colour, Flavour or field that was added, renamed or removed. For a changed hex, give the old and new values, the Flavours it affects and why it changed, as the 1.0.1 entry does.
- **Changelog first line:** none.
- **What the tag push triggers:** nothing. Ports sync from the tag by hand.
- **Done check:** `git ls-remote --exit-code --tags origin v<version>` succeeds. It passes as soon as the push does, so there's nothing to poll.
