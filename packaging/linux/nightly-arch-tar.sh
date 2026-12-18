#!/usr/bin/env bash
# Stage the SnipeFig Nightly-only handoff for the Arch packager.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
source_tree="$1"
work="$2"
destination="$3"
basename="$4"
stage="$work/$basename"

mkdir -p "$work"
cp -R "$source_tree" "$stage"
# package.sh stages bin/snipefig-nightly alongside bin/snipefig for tar/AppImage; remove it from
# the Arch handoff so arch-package.sh can rename bin/snipefig -> bin/snipefig-nightly cleanly.
rm -f "$stage/bin/snipefig-nightly"
mkdir "$stage/bin/.snipefig-nightly"
mv "$stage/bin/snipefig" "$stage/bin/.snipefig-nightly/snipefig"
awk -v real='"$(dirname "$0")/.snipefig-nightly/snipefig"' '{ gsub(/@REAL_BIN@/, real); print }' \
  "$here/nightly-package-launch.sh" >"$stage/bin/snipefig"
chmod 755 "$stage/bin/snipefig"
tar -C "$work" -czf "$destination/$basename.tar.gz" "$basename"
echo "wrote $destination/$basename.tar.gz"
