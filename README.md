# xak-auto-video-edit

Scripts and Codex skills for turning local shop photo/video素材 into publishable content packs.

This repository intentionally does **not** store raw images, videos, generated posts, or export files. Keep media素材 outside the repo and use the scripts/skills here to process them.

## What This Repo Is For

- Create Xiaohongshu publishing packs with `标题.txt`, `正文.txt`, `文案.txt`, `cover.jpg`, `images/`, and `xhs_images/`.
- Convert selected images into Xiaohongshu-friendly `1080x1440` vertical images.
- Add light cover text and small Xiaohongshu-style labels.
- Keep reusable Codex skills for local-shop content workflows.
- Build toward later video automation for Douyin and Xiaohongshu.

## What This Repo Should Not Contain

Do not commit:

- raw photos
- raw videos
- generated `output/`
- exported edited videos
- private business素材

The `.gitignore` blocks common media formats and output folders on purpose.

## Directory Layout

```text
.
├── README.md
├── docs/
│   └── workflow.md
├── scripts/
│   ├── make_xhs_images.swift
│   └── audit_xhs_pack.sh
└── skills/
    └── xhs-local-content-pack/
        ├── SKILL.md
        ├── agents/openai.yaml
        └── references/style-guide.md
```

## Quick Start

1. Keep your素材 in a separate folder, for example:

```text
/Users/xak/Documents/测试/素材库/
```

2. Create or prepare a publishing pack outside this repo:

```text
output/YYYY-MM-DD/小红书/01/images/
```

3. Copy `scripts/make_xhs_images.swift` into your working project or patch its `jobs` array in place.

4. Compile and run on macOS:

```zsh
swiftc scripts/make_xhs_images.swift -o /private/tmp/make_xhs_images -framework AppKit
/private/tmp/make_xhs_images
```

5. Audit the result:

```zsh
scripts/audit_xhs_pack.sh /path/to/output/YYYY-MM-DD/小红书
```

## Codex Skill

The reusable skill lives at:

```text
skills/xhs-local-content-pack/
```

To install it for Codex auto-discovery, copy it into:

```text
~/.codex/skills/xhs-local-content-pack
```

Then you can ask Codex things like:

```text
Use $xhs-local-content-pack to create 3 Xiaohongshu posts from this local shop素材.
```

## Current Focus

The first workflow is optimized for a lake-side yakitori + tea stall:

- 湖边茶饮
- 烧鸟食材展示
- 炭火烤制过程
- 成品特写
- 店内/摊位环境
- 老板摆摊日记

The same structure can be reused for other local restaurants, cafes, markets, and owner-run venues.
