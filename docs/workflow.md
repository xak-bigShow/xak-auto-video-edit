# Workflow

## Content Pack Philosophy

Do not treat a publishing pack as a folder of files. Treat it as a complete post:

1. Angle
2. Copy
3. Image order
4. Xiaohongshu-ready visual treatment
5. Final QA

## Scene Library

Sort素材 by scene first:

- `后湖湖边茶饮`
- `后湖落日湖景`
- `烧烤食材展示`
- `烧烤烤制过程`
- `烧烤成品特写`
- `店内环境宣传`
- `其他待判断`

Then split by media type only when useful:

```text
场景名/
  图片/
  视频/
```

## Xiaohongshu Pack

Recommended pack:

```text
output/YYYY-MM-DD/小红书/01/
  标题.txt
  正文.txt
  文案.txt
  cover.jpg
  images/
  xhs_images/
```

Rules:

- `images/` contains selected originals.
- `xhs_images/` contains upload-ready images.
- `cover.jpg` should be copied from the first `xhs_images` cover.
- Use 6-9 images per post.
- Use `1080x1440` JPG for final images.

## Xiaohongshu Image Rhythm

Use this order unless there is a stronger reason:

1. Cover
2. Environment
3. Product / food selection
4. Process
5. Finished item
6. Atmosphere / storefront

## Copy Angles

For a lake-side yakitori + tea stall, good recurring angles are:

- 场景种草: “长沙后湖边这个烧鸟茶饮小摊，真的适合傍晚来”
- 收藏攻略: “第一次来后湖吃烧鸟，可以这样点”
- 老板日记: “在后湖边摆摊的一天：茶饮和烧鸟都要慢慢来”

## QA Checklist

Before saying a pack is done:

- Every post has `标题.txt`, `正文.txt`, `文案.txt`, `cover.jpg`, `images/`, `xhs_images/`.
- Every `xhs_images` file is `1080x1440`.
- Covers are visually checked.
- No black/blank images.
- Raw media and generated output are not committed to this repo.
