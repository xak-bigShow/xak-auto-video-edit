---
name: xhs-local-content-pack
description: Create polished Xiaohongshu content packs for local lifestyle shops, especially lake-side yakitori/tea stalls, restaurants, cafes, markets, and small owner-run venues. Use when the user asks to make 小红书 posts, 小红书发布包, xhs_images, covers, captions, note copy, image ordering, local shop content, scene-based food/lifestyle posts, or reusable 小红书 visual rules from local media素材.
---

# XHS Local Content Pack

## Overview

Create Xiaohongshu-ready content packs from local shop素材. Treat this as a publishing workflow, not a file-copy workflow: choose an angle, write the note, select and sequence images, create 3:4 polished `xhs_images/`, and verify no image is blank or unsuitable.

Default output layout:

```text
output/YYYY-MM-DD/小红书/
  01/
    标题.txt
    正文.txt
    文案.txt
    cover.jpg
    images/       # original selected素材
    xhs_images/   # final upload images, 1080x1440
```

## Workflow

1. Inspect素材 and group by scene first, then media type. Prefer scene names such as `后湖湖边茶饮`, `后湖落日湖景`, `烧烤食材展示`, `烧烤烤制过程`, `烧烤成品特写`, `店内环境宣传`, `其他待判断`.
2. Pick distinct Xiaohongshu post angles. Good defaults: 场景种草, 收藏攻略, 老板日记.
3. Build each post as a story, not a pile of assets. Use `封面 -> 环境 -> 产品/食材 -> 制作过程 -> 成品 -> 氛围/店面`.
4. Write `标题.txt`, `正文.txt`, and combined `文案.txt`.
5. Create upload-ready `xhs_images/`. Never treat raw `images/` as final upload images.
6. Verify dimensions and inspect visually. If a JPEG renders black, normalize it with `sips -s format jpeg input --out normalized.jpg` and regenerate.

## Visual Rules

Read `references/style-guide.md` when creating or revising a pack.

Core rules:

- Use `images/` for original selected素材 and `xhs_images/` for upload-ready images.
- Output all `xhs_images/` as `1080x1440` JPG unless the user asks otherwise.
- Make `cover.jpg` a copy of the first `xhs_images/` cover.
- Add text to the cover, but keep it like a Xiaohongshu note, not an ad poster.
- Add small labels or playful short phrases to 2-3 supporting images per post.
- Keep text sparse: `湖边有风`, `先喝茶再等串`, `炭火慢慢烤`, `傍晚来更舒服`.
- Food images should feel bright and appetizing; lake images should feel relaxed; night stall images should feel warm.

## Script

Use `scripts/make_xhs_images.swift` as the starting point for deterministic image generation on macOS. Copy or patch it into the workspace, configure the job list, compile, run, then inspect outputs:

```zsh
swiftc tools/make_xhs_images.swift -o /private/tmp/make_xhs_images -framework AppKit
/private/tmp/make_xhs_images
```

If `swift` interpreter fails to link AppKit, use `swiftc` instead.

If image outputs are black:

```zsh
sips -s format jpeg input.jpg --out normalized.jpg
```

Then point the job source to `normalized.jpg` and regenerate.

## Copy Style

Use a warm, local, lived-in voice. Avoid exaggerated claims such as `全长沙最好吃`, `必吃第一名`, `来了不后悔`. Prefer grounded details:

- `傍晚来更舒服`
- `湖边坐着等串`
- `不是赶场吃饭，是坐下来放空`
- `茶和烧鸟都可以慢慢来`

For Xiaohongshu, optimize for search and saving:

- Mention location keywords: `长沙`, `后湖`, `长沙后湖`.
- Mention category keywords: `烧鸟`, `茶饮`, `湖边小摊`, `长沙美食`.
- Include use cases: `周末`, `散步`, `约会`, `聊天`, `citywalk`.

## Final Checks

Before final response:

- Confirm every post has `标题.txt`, `正文.txt`, `文案.txt`, `cover.jpg`, `images/`, `xhs_images/`.
- Confirm every `xhs_images` file is `1080x1440`.
- Visually inspect all covers and any image suspected of decoding issues.
- Report the output path and any known caveats.
