#!/usr/bin/env bash
# Run ON laptop "perso" (not uruk). Plain rsync pull: uruk Nextcloud → local HGST.
# Reverse of rsync-perso-to-nextcloud.sh (no encryption — local HDD copy).
#
# Usage:
#   ./rsync-nextcloud-from-uruk.sh                 # dry-run all dirs
#   ./rsync-nextcloud-from-uruk.sh --go             # copy all dirs
#   ./rsync-nextcloud-from-uruk.sh --go Documents   # one folder
set -euo pipefail

DEST="${PERSO_STORAGE:-/media/laublet/Storage}"
URUK_HOST="${URUK_HOST:-laublet@uruk}"
URUK_SSH="${URUK_SSH:-uruk}"
SRC="${URUK_HOST}:/srv/media2/nextcloud/data/laublet/files"

DRY=( -avhn --no-owner --no-group --info=progress2 )
GO=( -avh --no-owner --no-group --info=progress2 )

if [[ ! -d "${DEST}" ]]; then
  echo "Missing dest: ${DEST} (mount HGST?)"
  exit 1
fi

echo "Source: ${SRC}"
echo "Dest:   ${DEST}"
echo ""

mapfile -t dirs < <(ssh "${URUK_SSH}" "find /srv/media2/nextcloud/data/laublet/files -mindepth 1 -maxdepth 1 -type d ! -name lost+found -printf '%f
' 2>/dev/null" | sort)

if [[ ${#dirs[@]} -eq 0 ]]; then
  echo "No directories on uruk (SSH ok?)"
  exit 1
fi

OPTS=("${DRY[@]}")
GO_MODE=0
ONLY=""

for arg in "$@"; do
  case "$arg" in
    --go) GO_MODE=1 ;;
    *) ONLY="$arg" ;;
  esac
done

[[ "$GO_MODE" -eq 1 ]] && OPTS=("${GO[@]}")

if [[ -n "$ONLY" ]]; then
  dirs=("$ONLY")
fi

for d in "${dirs[@]}"; do
  mkdir -p "${DEST}/${d}"
  echo "=== $d ==="
  rsync "${OPTS[@]}" "${SRC}/${d}/" "${DEST}/${d}/"
done

echo ""
if [[ "$GO_MODE" -eq 1 ]]; then
  echo "Done. Plain copy uruk → ${DEST}"
else
  echo "Dry-run only. Re-run with --go [Folder] to copy."
fi
