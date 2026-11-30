#!/usr/bin/env bash
# Casks/koetype.rb を yasuguin/koetype の最新の公開 Release に合わせる。
# sha256 は Release API の asset の digest から取り、548MB の dmg を落とさない。
# 版が同じなら何も変えない。変えたかどうかは git diff で呼び出し側が判断する。
set -euo pipefail

cask="$(dirname "$0")/../Casks/koetype.rb"

tag=$(gh api repos/yasuguin/koetype/releases/latest --jq .tag_name)
version=${tag#v}
# dmg の名前は 3 桁の版（tauri.conf.json の version）。タグは 4 桁目に同じ日の連番が付く。
dmg="KoeType_${version%.*}_universal.dmg"
digest=$(gh api repos/yasuguin/koetype/releases/latest \
  --jq ".assets[] | select(.name == \"$dmg\") | .digest")

if [[ "$digest" != sha256:* ]]; then
  echo "エラー: $tag に $dmg の sha256 がありません（digest: '${digest}'）" >&2
  exit 1
fi

sed -i.bak \
  -e "s/^  version \".*\"/  version \"$version\"/" \
  -e "s/^  sha256 \".*\"/  sha256 \"${digest#sha256:}\"/" \
  "$cask"
rm -f "$cask.bak"
echo "koetype: $version"
