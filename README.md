[![CTAN Version](https://img.shields.io/ctan/v/lxgw-fonts)](https://ctan.org/pkg/lxgw-fonts)
[![GitHub Release](https://img.shields.io/github/v/release/myhsia/lxgw-ctan)](https://github.com/myhsia/lxgw-ctan/releases/latest)
[![GitHub Last Commit](https://img.shields.io/github/last-commit/myhsia/LXGW-CTAN)](https://github.com/myhsia/LXGW-CTAN/commits)
[![Actions Status](https://github.com/myhsia/lxgw-ctan/actions/workflows/test.yaml/badge.svg?branch=main)](https://github.com/myhsia/lxgw-ctan/actions)
[![GitHub Repo stars](https://img.shields.io/github/stars/myhsia/LXGW-CTAN)](https://github.com/myhsia/LXGW-CTAN)

The `LXGW` Font Family
======================

The `LXGW` Font Family provides an open-source CJK font family with a
comprehensive character set for Chinese (Simplified/Traditional), Cantonese,
and Japanese. A `fontset` configuration of this font family for the `ctex-kit`
is also provided in this package, which provides four commands for loading the
listed regular and **bold** font files

|  Command  | Name |         Regular Font File        |        Bold Font File           |
| --------- | ---- | -------------------------------- | ------------------------------- |
|`\songti`  | 宋体 | `LXGWNeoZhiSong.ttf`             | `LXGWNeoZhiSongScreen.ttf`      |
|`\heiti`   | 黑体 | `LXGWNeoXiHei.ttf`               | `LXGWNeoXiHeiScreen.ttf`        |
|`\fangsong`| 仿宋 | `LXGWZhuqueFangsong-Regular.ttf` | (AutoFakeBold enabled)          |
|`\kaishu`  | 楷书 | `LXGWWenKaiGBLite-Regular.ttf`   | `LXGWZhenKaiSlabGB-Regular.ttf` |

The screen-reading fonts are slightly heavier than the regular fonts. Under
upLaTeX they are used together with a synthetic bold, while under XeLaTeX and
LuaLaTeX the bold shapes are generated with `AutoFakeBold` at the same strength
as `xeCJK`'s default.

The bundled `LXGWNeoZhiSong.ttf` is built from upstream's
`LXGWNeoZhiSongPlus.ttf` release, which supplements Neo ZhiSong with complete
CJK Unified Ideographs Extension A coverage (for example `䧿`, U+49FF).  It
keeps the historical filename expected by the TeX configurations.

Issues
------

The issue tracker for `LXGW` is currently located
[on GitHub](https://github.com/myhsia/LXGW-CTAN).

Build status
------------

This project uses [GitHub Actions](https://github.com/features/actions) as a
hosted continuous integration service. For each commit, the build status is
tested using the current release of TeX Live.

_Current build status:_
![build status](https://github.com/myhsia/lxgw-ctan/actions/workflows/test.yaml/badge.svg?branch=main)

Copyright and License
---------------------

- Runtime: Copyright (C) 2025-2026 by Mingyu Xia
  [`<myhsia@outlook.com>`](mailto:myhsia@outlook.com)

- Fonts:   Copyright (C) 2021-2026 by [LXGW](https://github.com/lxgw) and
                                      [TrionesType](https://x.com/TrionesType)

The font files `LXGWNeoZhiSong.ttf`, `LXGWNeoZhiSongScreen.ttf`,
`LXGWNeoXiHei.ttf`, and `LXGWNeoXiHeiScreen.ttf` are licensed under the
[IPA Font License Agreement v1.0](https://opensource.org/license/IPA).

The other font files and the runtime files of this package are distributed
under the SIL Open Font License (OFL) version 1.1.
The latest version of this license is in

    https://openfontlicense.org

This work has the OFL maintenance status `maintained'.

The Current Maintainer of this work on CTAN is **Mingyu Xia**.

The Current Designer of this font family is **LXGW** and **TrionesType**.
