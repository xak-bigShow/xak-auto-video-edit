#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 /path/to/output/YYYY-MM-DD/小红书" >&2
  exit 2
fi

root="$1"

if [[ ! -d "$root" ]]; then
  echo "Not a directory: $root" >&2
  exit 2
fi

status=0

for post in "$root"/*; do
  [[ -d "$post" ]] || continue
  name="$(basename "$post")"

  case "$name" in
    01|02|03|04|05|06|07|08|09|[0-9][0-9]) ;;
    *) continue ;;
  esac

  echo "== $name =="

  for required in "标题.txt" "正文.txt" "文案.txt" "cover.jpg"; do
    if [[ ! -f "$post/$required" ]]; then
      echo "missing: $post/$required"
      status=1
    fi
  done

  for required_dir in "images" "xhs_images"; do
    if [[ ! -d "$post/$required_dir" ]]; then
      echo "missing directory: $post/$required_dir"
      status=1
    fi
  done

  if [[ -d "$post/xhs_images" ]]; then
    count=0
    while IFS= read -r -d '' img; do
      count=$((count + 1))
      info="$(sips -g pixelWidth -g pixelHeight "$img" 2>/dev/null || true)"
      width="$(printf '%s\n' "$info" | awk '/pixelWidth/ {print $2}')"
      height="$(printf '%s\n' "$info" | awk '/pixelHeight/ {print $2}')"
      size="$(stat -f '%z' "$img")"
      if [[ "$width" != "1080" || "$height" != "1440" ]]; then
        echo "bad dimensions: $img ${width}x${height}"
        status=1
      fi
      if [[ "$size" -lt 80000 ]]; then
        echo "suspiciously small image, inspect manually: $img ($size bytes)"
        status=1
      fi
    done < <(find "$post/xhs_images" -type f -name '*.jpg' -print0)
    echo "xhs_images: $count"
  fi
done

exit "$status"
