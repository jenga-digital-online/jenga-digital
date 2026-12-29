#!/usr/bin/env bash
# Jenga Digital batch ZIP builder, version 1.0
#
# Used by the AI assistant (or any developer with a shell) to package a batch
# into the standard ZIP that scripts/install-batch-zip.sh installs.
# It only reads the staging folder and writes the ZIP. It never touches Git.
#
# Documentation: docs/development/BATCH_ZIP_WORKFLOW.md

set -euo pipefail

SAFE_PATH_RE='^[A-Za-z0-9._@+/-]+$'
TEXT_RE="^[A-Za-z0-9 .,:;()/_+'-]+\$"
BODY_HEADINGS=(
  "Objective"
  "Changes made"
  "Dependencies"
  "Tests performed and results"
  "Limitations"
  "Confirmation"
)

usage() {
  cat <<'EOF'
Usage:
  bash scripts/build-batch-zip.sh \
    --id 02.1 \
    --title "Platform Vision and Domain Terminology" \
    --branch main \
    --base 0ebf042 \
    --commit-message "docs: establish Phase 02 platform vision and terminology" \
    --stage /path/to/stage-folder \
    --changes /path/to/changes.txt \
    --body /path/to/manifest-body.md \
    --out /path/to/JENGA_BATCH_02_1.zip

--stage    Folder holding the new and changed files at their repository paths.
--changes  Text file, one line per file:  ADD path   or   MODIFY path
--body     Markdown with these sections (level 2 headings):
           Objective, Changes made, Dependencies, Tests performed and results,
           Limitations, Confirmation
           ("Files included" and the machine-readable block are generated.)
--base     Commit the batch was built on, or "none".
--out      Output ZIP. The file name should start with JENGA_ so the installer
           option --latest can find it.
EOF
}

WORK_DIR=""
trap 'if [ -n "$WORK_DIR" ]; then rm -rf -- "$WORK_DIR"; fi' EXIT

die() { echo "ERROR: $*" >&2; exit 1; }

path_problem() {
  local p="$1" part
  if [ -z "$p" ]; then echo "empty path"; return 0; fi
  if [ "${#p}" -gt 200 ]; then echo "path longer than 200 characters"; return 0; fi
  case "$p" in
    /*) echo "absolute path"; return 0 ;;
    */) echo "trailing slash"; return 0 ;;
  esac
  if ! [[ "$p" =~ $SAFE_PATH_RE ]]; then
    echo "unsupported characters (allowed: letters, digits and . _ @ + - /)"
    return 0
  fi
  case "/$p/" in *//*) echo "empty path component"; return 0 ;; esac
  local IFS=/
  for part in $p; do
    case "$part" in
      .|..) echo "'.' or '..' path component"; return 0 ;;
      .git) echo "path inside .git"; return 0 ;;
      node_modules) echo "path inside node_modules"; return 0 ;;
    esac
  done
  case "${p##*/}" in .env|.env.*) echo "environment file"; return 0 ;; esac
  return 0
}

main() {
  local ID="" TITLE="" BRANCH="main" BASE="none" COMMIT="" STAGE="" CHANGES="" BODY="" OUT=""
  while [ $# -gt 0 ]; do
    case "$1" in
      --id) ID="${2:-}"; shift ;;
      --title) TITLE="${2:-}"; shift ;;
      --branch) BRANCH="${2:-}"; shift ;;
      --base) BASE="${2:-}"; shift ;;
      --commit-message) COMMIT="${2:-}"; shift ;;
      --stage) STAGE="${2:-}"; shift ;;
      --changes) CHANGES="${2:-}"; shift ;;
      --body) BODY="${2:-}"; shift ;;
      --out) OUT="${2:-}"; shift ;;
      -h|--help) usage; return 0 ;;
      *) die "Unknown option: $1" ;;
    esac
    shift
  done

  command -v zip >/dev/null 2>&1 || die "'zip' is required to build a batch ZIP."
  command -v sha256sum >/dev/null 2>&1 || die "'sha256sum' is required."

  [[ "$ID" =~ ^[A-Za-z0-9._-]{1,20}$ ]] || die "--id is missing or invalid."
  [[ "$TITLE" =~ $TEXT_RE ]] && [ "${#TITLE}" -le 100 ] || die "--title is missing or has unsupported characters."
  [[ "$BRANCH" =~ ^[A-Za-z0-9._/-]+$ ]] || die "--branch is invalid."
  [[ "$BASE" == "none" || "$BASE" =~ ^[0-9a-f]{7,40}$ ]] || die "--base must be 'none' or a commit hash."
  if [ -z "$COMMIT" ]; then COMMIT="Batch $ID: $TITLE"; fi
  [[ "$COMMIT" =~ $TEXT_RE ]] && [ "${#COMMIT}" -le 120 ] || die "--commit-message has unsupported characters."
  [ -d "$STAGE" ] || die "--stage folder not found."
  [ -f "$CHANGES" ] || die "--changes file not found."
  [ -f "$BODY" ] || die "--body file not found."
  [ -n "$OUT" ] || die "--out is required."
  case "$(basename "$OUT")" in JENGA_*.zip) ;; *) die "--out file name must start with JENGA_ and end in .zip." ;; esac
  [ ! -e "$OUT" ] || die "$OUT already exists. Choose another name or remove it."

  local h
  for h in "${BODY_HEADINGS[@]}"; do
    grep -Fxq "## $h" "$BODY" || die "The --body file is missing the section '## $h'."
  done
  if grep -Eq '^## (Files included)$' "$BODY"; then die "Remove '## Files included' from --body; the builder generates it."; fi
  if grep -q '```jenga-manifest' "$BODY"; then die "Remove the 'jenga-manifest' block from --body; the builder generates it."; fi

  if [ -n "$(find "$STAGE" -mindepth 1 ! -type f ! -type d)" ]; then
    die "The stage folder contains symbolic links or special files."
  fi
  [ ! -e "$STAGE/BATCH_MANIFEST.md" ] || die "Remove BATCH_MANIFEST.md from the stage folder; the builder generates it."

  local action path line prob sha
  local ACTIONS=() PATHS=() SHAS=()
  declare -A SEEN=()
  while IFS= read -r line || [ -n "$line" ]; do
    line="${line%$'\r'}"
    [ -n "${line//[[:space:]]/}" ] || continue
    read -r action path extra <<<"$line"
    [ -z "${extra:-}" ] || die "Malformed line in --changes: '$line'"
    case "$action" in ADD|MODIFY) ;; *) die "--changes action must be ADD or MODIFY: '$line'" ;; esac
    prob="$(path_problem "$path")"
    [ -z "$prob" ] || die "Unsafe path '$path' ($prob)."
    [ -f "$STAGE/$path" ] || die "'$path' is listed but not present in the stage folder."
    [ -z "${SEEN[$path]:-}" ] || die "'$path' is listed twice."
    SEEN[$path]=1
    sha="$(sha256sum "$STAGE/$path" | awk '{print $1}')"
    ACTIONS+=("$action"); PATHS+=("$path"); SHAS+=("$sha")
  done <"$CHANGES"
  [ "${#PATHS[@]}" -gt 0 ] || die "--changes lists no files."

  # Every file in the stage folder must be listed.
  local f rel
  while IFS= read -r f; do
    rel="${f#"$STAGE"/}"
    [ -n "${SEEN[$rel]:-}" ] || die "'$rel' is in the stage folder but not listed in --changes."
  done < <(find "$STAGE" -type f)

  local work
  work="$(mktemp -d "${TMPDIR:-/tmp}/jenga-build.XXXXXX")"
  WORK_DIR="$work"
  mkdir -p "$work/pkg"
  local i
  for i in "${!PATHS[@]}"; do
    mkdir -p -- "$work/pkg/$(dirname "${PATHS[$i]}")"
    cp -- "$STAGE/${PATHS[$i]}" "$work/pkg/${PATHS[$i]}"
  done

  {
    echo "# Batch manifest: $ID - $TITLE"
    echo ""
    echo "## Files included"
    echo ""
    echo "| Action | Path | SHA-256 |"
    echo "| --- | --- | --- |"
    for i in "${!PATHS[@]}"; do
      echo "| ${ACTIONS[$i]} | \`${PATHS[$i]}\` | \`${SHAS[$i]:0:12}...\` |"
    done
    echo ""
    cat "$BODY"
    echo ""
    echo "## Machine-readable list"
    echo ""
    echo "The installer validates the archive against this block."
    echo ""
    echo '```jenga-manifest'
    echo "batch: $ID"
    echo "title: $TITLE"
    echo "branch: $BRANCH"
    echo "base: $BASE"
    echo "commit-message: $COMMIT"
    for i in "${!PATHS[@]}"; do
      echo "file: ${ACTIONS[$i]} ${PATHS[$i]} ${SHAS[$i]}"
    done
    echo '```'
  } >"$work/pkg/BATCH_MANIFEST.md"

  local out_abs
  out_abs="$(cd "$(dirname "$OUT")" && pwd)/$(basename "$OUT")"
  ( cd "$work/pkg" && zip -X -q "$out_abs" BATCH_MANIFEST.md && zip -X -q "$out_abs" "${PATHS[@]}" )
  unzip -tq "$out_abs" >/dev/null || die "The ZIP failed its own integrity test."

  echo "Built $out_abs"
  echo "  ${#PATHS[@]} file(s) plus BATCH_MANIFEST.md"
  echo "  SHA-256 of the ZIP: $(sha256sum "$out_abs" | awk '{print $1}')"
}

main "$@"
