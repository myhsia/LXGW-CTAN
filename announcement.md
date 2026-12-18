# Version 1.530B Released

## Package maintenance and typography fixes

- Bundle the upstream `LXGWNeoZhiSongPlus.ttf` asset as `LXGWNeoZhiSong.ttf` so the fontset gains complete CJK Extension A coverage with the existing TeX font mappings unchanged.

- Pin every font download to a specific upstream release, verify SHA-256 checksums, and fail the build on HTTP errors or checksum mismatches.

- Regenerate and compare `ctexspa-lxgw.def` during `l3build check`, keeping punctuation data in sync with the bundled fonts.

- Correct the license metadata: NeoZhiSong, NeoXiHei and their screen-reading versions are licensed under the IPA Font License 1.0; the remaining fonts and runtime files are licensed under the SIL Open Font License 1.1.

- Improve bold typography under upLaTeX (including the bold heiti mapping and synthetic bold on the screen-reading fonts) and LuaLaTeX (`AutoFakeBold = 4`), and correct pdfLaTeX quotation-mark spacing for proportional punctuation.
