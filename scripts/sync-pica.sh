#!/bin/sh
# Copy the PICA final-project page (yanchenguo.com/pica-final-project/) and
# the assets it uses into this site, where it is served at the root of
# https://pica.sharkwaystudio.com/. Re-run after editing the page over there.
set -eu
SRC="${1:-$HOME/projects/yc-portofolio-website/yanchenguo.com}"
DST="$(cd "$(dirname "$0")/.." && pwd)"

[ -f "$SRC/pica-final-project/index.html" ] || { echo "not found: $SRC/pica-final-project/index.html" >&2; exit 1; }

mkdir -p "$DST/assets/img" "$DST/assets/video"
# The page sits one level up here, so ../assets/ becomes assets/.
sed 's#\.\./assets/#assets/#g' "$SRC/pica-final-project/index.html" > "$DST/index.html"
cp "$SRC/assets/favicon.svg" "$DST/assets/favicon.svg"
rsync -a --delete "$SRC/assets/css/" "$DST/assets/css/"
rsync -a --delete "$SRC/assets/js/"  "$DST/assets/js/"
rsync -a --delete --include '*/' --include 'ai/***' --include 'shots/***' --exclude '*' \
  "$SRC/assets/img/pica/" "$DST/assets/img/pica/"
for f in pica-final.mp4 pica-final-poster.webp pica-walkthrough.mp4 pica-walkthrough-poster.webp; do
  cp "$SRC/assets/video/$f" "$DST/assets/video/$f"
done

# Every assets/... path the page references must now exist here.
missing=0
for p in $(grep -oE '[" ]assets/[^"?, ]+' "$DST/index.html" | cut -c2- | sort -u); do
  [ -f "$DST/$p" ] || { echo "missing: $p" >&2; missing=1; }
done
[ "$missing" = 0 ] && echo "synced from $SRC"
exit "$missing"
