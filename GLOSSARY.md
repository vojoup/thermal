# Thermal

A colour palette taken from the PBTfans Thermal keycap set, and everything built from it. Most of the palette is smoke and grey legends, and heat is used only where it carries meaning.

## Palette

**Palette**:
The full set of Thermal's colours, under Thermal's own names. Every Target and Port is built from it.
_Avoid_: Theme, colour scheme (as the name for the data)

**Flavour**:
A named version of the palette. It changes only the Smoke, and the Heat and Legends stay the same. The flavours are `smoky` (the default), `void` and `ash`, and all three are dark.
_Avoid_: Variant, mode, flavor

**Heat**:
The single gradient that runs from `cold` to `whitehot`. It is the palette's only saturated colour, and it marks what matters.
_Avoid_: Accent, accent colours

**Legend**:
One of the grey colours used for text and lines (`fg`, `muted`, `dim`, `gutter`, `border`, and others). The name comes from the printed legends on the keycaps.
_Avoid_: Neutral, grey

**Smoke**:
The background levels of a Flavour (`bg`, `bg_dark`, `bg_alt`, `bg_hl`, `bg_sel`).
_Avoid_: Surface, background colours

## Built from the palette

**Target**:
A format generated inside this repo from the Palette, such as Ghostty, Slack, tmux or the previews.
_Avoid_: Output, distribution

**Port**:
A separate repo that reads Thermal's palette data and ships it for another platform. It may add its own layer on top, such as UI roles.
_Avoid_: Distribution, package, plugin
