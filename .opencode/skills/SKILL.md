---
name: lxgw-ctan
description: Use when working on this repository — packaging the LXGW CJK font family for CTAN and the ctex-kit fontset=lxgw configuration.
license: MIT
compatibility: opencode
metadata:
  audience: maintainers
  scope: project
---

# LXGW CTAN package

This repository packages the LXGW CJK fonts and a `ctex-kit` `fontset=lxgw`
configuration.  A session gets the engine-specific fontset branches
(pdfTeX/upLaTeX/XeLaTeX/LuaLaTeX), the pinned-download workflow, the generated
spa data, and the license/CTAN metadata layout.

## Repository rules

Repo etiquette, Python style, the git/PR workflow, LaTeX style, `expl3` source
style, manuals and DocStrip, tooling and upkeep are **machine-global**: see the
`repo-rules` skill.  This skill carries only the project-specific build and
fontset details.

## Background

The package bundles seven upstream TTF/OTF fonts:

| Family | Regular | Bold | License |
| --- | --- | --- | --- |
| `\songti` | `LXGWNeoZhiSong.ttf` (upstream Plus) | `LXGWNeoZhiSongScreen.ttf` | IPA 1.0 |
| `\heiti` | `LXGWNeoXiHei.ttf` | `LXGWNeoXiHeiScreen.ttf` | IPA 1.0 |
| `\fangsong` | `LXGWZhuqueFangsong-Regular.ttf` | (AutoFakeBold) | OFL 1.1 |
| `\kaishu` | `LXGWWenKaiGBLite-Regular.ttf` | `LXGWZhenKaiSlabGB-Regular.ttf` | OFL 1.1 |

`lxgw.dtx` holds both the documented source and the DocStrip blocks
(`fontset`, `makespa`, `lxgw-spa`, `zhmap-lxgw`, `readme`).  `build.lua`
implements the l3build hooks; `lxgw.ins` generates the derived files.
The regular Songti file `LXGWNeoZhiSong.ttf` is the upstream
`LXGWNeoZhiSongPlus.ttf` build (complete Extension A coverage), kept under its
stable TeX filename by the optional target field of `lxgw-fetch.csv`.

## Current work

- **Pinned downloads**: `lxgw-fetch.csv` rows are `url,sha256[,target]`;
  `build.lua` `download()` uses `curl -f -L --output`, checks hashes with
  Lua's `sha2` (works on Linux/macOS/Windows), removes failures, and reuses an
  already-matching local file.  Pinned versions currently: NeoZhiSong
  `v1.067`, NeoXiHei `v1.305`, Screen `26.08.21`, WenKai GB Lite `v1.530`,
  ZhenKai `v0.827`, Zhuque `v0.212`.
- **Spa guard**: `build.lua` `checkinit_hook()` runs
  `xetex ctex-spa-make-lxgw` in `build/unpacked/spa-check` and compares every
  family's generated `\ctexspadef` row with the `lxgw-spa` block in
  `lxgw.dtx`; mismatch returns non-zero from `l3build check`.
- **Proportional quotes**: the `makespa` block overrides
  `\__ctex_write_family:nn` to extend the right bearing of a punctuation glyph
  by `1em - glyph advance`, so pdfLaTeX/CJKpunct places curly quotes inside
  their full-width cell correctly.
- **Fontset engine branches**:
  - pdfTeX: `ctex-zhmap-lxgw.tex` + `ctexspa-lxgw.def`, with `\ctex_punct_set:n`.
  - upLaTeX: `\ctex_set_upfonts:nnnnnn`, extra `pdf:mapline` specials adding
    `-b 0.35` to `upserifb-*`/`upsansb-*` (code `-b` synthetic bold), bold
    `zhhei` mapped to `upzhsansb` (Screen font).
  - XeLaTeX/LuaLaTeX: shared branch with `AutoFakeBold = 4` so LuaLaTeX's
    fontspec fake bold matches XeCJK's embolden strength.
- **License metadata**: `uploadconfig.license = {"ofl", "other-free"}`;
  per-font license statements in the dtx/ins headers, README block, and
  `LICENSE`.

## Conventions

- The generated `README.md` must be copied from `build/unpacked/README.md`
  after editing the readme block in `lxgw.dtx`.
- `ctexspa-lxgw.def` is generated, not hand-maintained: change the `makespa`
  logic or regenerate it, then update the `lxgw-spa` block.
- `checkengines = {"pdftex", "xetex", "uptex"}` in `build.lua`.
- The upload version is `v1.530A`, date `2026-10-22`; bump in `build.lua` and
  `lxgw.dtx` together when releasing.
- Upstream `zhmetrics-uptex` JFM/VF has a quote+punctuation overlap under
  upLaTeX for LXGW's half-width curly quotes (`”。` collapses to ~0.01em in
  the PDF); root cause is a dvipdfmx TJ/width mismatch (base JFM 1em vs TTF
  0.5em glyph advance).  Do not silently work around it by switching to a
  `unicode` + `-l fwid` map: that fixes the overlap but distorts opening-quote
  spacing.  Document/report upstream if this needs to change.

## Workflows and validation

```bash
l3build unpack                      # downloads/verifies pinned fonts and unwraps dtx
l3build check                       # all engines + spa guard
l3build save -e uptex lxgw-fonts    # refresh uptex expected log after mapping change
cd build/unpacked && xetex ctex-spa-make-lxgw   # manual spa regeneration
```

`l3build check` passing is the local/CI contract; `.tlg` baselines live in
`testfiles/`.  For a guard failure test, change one number in an
`\ctexspadef` line in `lxgw.dtx`, run `l3build check`, and restore.
