#!/usr/bin/env bash
# Jenga Digital batch ZIP installer, version 1.0
#
# Installs the files of one Claude-built batch ZIP into the local Jenga Digital
# repository and leaves the result UNSTAGED for the owner to review.
# It never runs "git add", "git commit" or "git push".
#
# Documentation: docs/development/BATCH_ZIP_WORKFLOW.md

set -euo pipefail

SCRIPT_VERSION="1.0"
REPO_PATH_PATTERN="jenga-digital-online/jenga-digital"
MAX_ENTRIES=300
MAX_TOTAL_BYTES=$((20 * 1024 * 1024))
MAX_FILE_BYTES=$((5 * 1024 * 1024))
SAFE_PATH_RE='^[A-Za-z0-9._@+/-]+$'
TEXT_RE="^[A-Za-z0-9 .,:;()/_+'-]+\$"
REQUIRED_HEADINGS=(
  "Files included"
  "Objective"
  "Changes made"
  "Dependencies"
  "Tests performed and results"
  "Limitations"
  "Confirmation"
)

STATE="checking"
TMP=""
ROOT=""
ADDED=()
MODIFIED=()

usage() {
  cat <<'EOF'
Jenga Digital batch ZIP installer

Usage:
  bash scripts/install-batch-zip.sh [options] /path/to/JENGA_BATCH.zip
  bash scripts/install-batch-zip.sh [options] --latest

Options:
  --latest                  Use the newest JENGA_*.zip in your Android
                            Downloads folder (needs termux-setup-storage).
  --dry-run                 Run every check, then stop without changing files.
  --summary-only            Do not print the full diff (it is still saved).
  --allow-installer-update  Allow a batch to modify this installer script.
  --version                 Print the installer version.
  -h, --help                Show this help.

The installer never stages, commits or pushes. You do that yourself after
reviewing the diff.
EOF
}

die() {
  echo "" >&2
  echo "ERROR: $*" >&2
  exit 1
}

cleanup() {
  local rc=$?
  if [ "$rc" -ne 0 ]; then
    if [ "$STATE" = "applying" ]; then
      rollback_changes
      echo "" >&2
      echo "The batch was NOT installed. Your repository is back to its previous state." >&2
    else
      echo "Nothing was changed in your repository." >&2
    fi
  fi
  if [ -n "$TMP" ] && [ -d "$TMP" ]; then
    rm -rf -- "$TMP"
  fi
}

rollback_changes() {
  local p
  for p in "${MODIFIED[@]}"; do
    git -C "$ROOT" checkout -q -- "$p" 2>/dev/null || true
  done
  for p in "${ADDED[@]}"; do
    rm -f -- "$ROOT/$p"
    rmdir -p --ignore-fail-on-non-empty "$(dirname "$ROOT/$p")" 2>/dev/null || true
  done
}

# Prints a description of the problem with a repository-relative path,
# or prints nothing when the path is acceptable.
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
  case "/$p/" in
    *//*) echo "empty path component"; return 0 ;;
  esac
  local IFS=/
  for part in $p; do
    case "$part" in
      .|..) echo "'.' or '..' path component"; return 0 ;;
      .git) echo "path inside .git"; return 0 ;;
      node_modules) echo "path inside node_modules"; return 0 ;;
    esac
  done
  case "${p##*/}" in
    .env|.env.*) echo "environment file (never installed by a batch)"; return 0 ;;
  esac
  return 0
}

find_latest_zip() {
  local d f
  local dirs=()
  local candidates=()
  if [ -n "${JENGA_DOWNLOAD_DIR:-}" ]; then dirs+=("$JENGA_DOWNLOAD_DIR"); fi
  dirs+=("$HOME/storage/downloads" "$HOME/storage/shared/Download" "/sdcard/Download" "/storage/emulated/0/Download")
  for d in "${dirs[@]}"; do
    [ -d "$d" ] || continue
    for f in "$d"/JENGA_*.zip; do
      if [ -f "$f" ]; then candidates+=("$f"); fi
    done
  done
  if [ "${#candidates[@]}" -eq 0 ]; then
    die "No JENGA_*.zip found in your Downloads folder. If you have never run it, run 'termux-setup-storage' once and allow access. Otherwise pass the ZIP path explicitly."
  fi
  ls -t -- "${candidates[@]}" | head -n 1
}

locate_repo() {
  local cand=""
  if [ -n "${JENGA_REPO:-}" ]; then
    cand="$JENGA_REPO"
  elif git rev-parse --show-toplevel >/dev/null 2>&1; then
    cand="$(git rev-parse --show-toplevel)"
  elif [ -d "$HOME/jenga-digital/.git" ]; then
    cand="$HOME/jenga-digital"
  else
    die "Not inside a Git repository, and ~/jenga-digital was not found. 'cd' into your Jenga Digital repository first."
  fi
  ROOT="$(git -C "$cand" rev-parse --show-toplevel 2>/dev/null)" || die "'$cand' is not a Git repository."
  cd "$ROOT"
}

main() {
  local ZIP="" DRY=0 SUMMARY_ONLY=0 LATEST=0 ALLOW_INSTALLER=0

  while [ $# -gt 0 ]; do
    case "$1" in
      --dry-run) DRY=1 ;;
      --summary-only) SUMMARY_ONLY=1 ;;
      --latest) LATEST=1 ;;
      --allow-installer-update) ALLOW_INSTALLER=1 ;;
      --version) echo "install-batch-zip.sh $SCRIPT_VERSION"; STATE="done"; return 0 ;;
      -h|--help) usage; STATE="done"; return 0 ;;
      -*) die "Unknown option: $1 (try --help)" ;;
      *)
        [ -z "$ZIP" ] || die "Give only one ZIP path."
        ZIP="$1"
        ;;
    esac
    shift
  done

  trap cleanup EXIT

  if [ "$LATEST" -eq 1 ]; then
    [ -z "$ZIP" ] || die "Use either --latest or a ZIP path, not both."
    ZIP="$(find_latest_zip)"
    echo "Using newest ZIP: $ZIP"
  fi
  [ -n "$ZIP" ] || { usage >&2; die "No ZIP given."; }

  local tool
  for tool in git unzip sha256sum awk sed grep find mktemp sort comm; do
    command -v "$tool" >/dev/null 2>&1 || die "Required tool '$tool' is missing. In Termux run: pkg install git unzip"
  done

  [ -f "$ZIP" ] || die "ZIP not found: $ZIP"
  ZIP="$(cd "$(dirname "$ZIP")" && pwd)/$(basename "$ZIP")"

  # ---- 1. Repository checks --------------------------------------------
  locate_repo
  echo "Repository: $ROOT"

  local remote
  remote="$(git remote get-url origin 2>/dev/null || true)"
  remote="${remote%.git}"
  case "$remote" in
    *github.com/"$REPO_PATH_PATTERN"|*github.com:"$REPO_PATH_PATTERN") ;;
    *) die "This repository's 'origin' is '${remote:-none}', not github.com/$REPO_PATH_PATTERN. Refusing to continue." ;;
  esac

  local branch
  branch="$(git symbolic-ref --short -q HEAD || true)"
  [ -n "$branch" ] || die "Git is in detached HEAD state. Check out your branch first."

  local gitdir
  gitdir="$(git rev-parse --absolute-git-dir)"
  local marker
  for marker in MERGE_HEAD CHERRY_PICK_HEAD REVERT_HEAD rebase-merge rebase-apply; do
    [ ! -e "$gitdir/$marker" ] || die "A Git operation is in progress ($marker). Finish or abort it first."
  done

  local dirty
  dirty="$(git status --porcelain --untracked-files=all)"
  if [ -n "$dirty" ]; then
    echo "$dirty" | head -n 30 >&2
    die "Your working tree has uncommitted changes (listed above). Commit or discard them first. This installer will not overwrite your work."
  fi

  # ---- 2. Inspect the ZIP before extracting it --------------------------
  unzip -tq "$ZIP" >/dev/null 2>&1 || die "The ZIP failed its integrity test. Download it again."

  local names_out types_out
  names_out="$(unzip -Z -1 "$ZIP")" || die "Could not list the ZIP."
  [ -n "$names_out" ] || die "The ZIP is empty."
  local NAMES=()
  mapfile -t NAMES <<<"$names_out"

  types_out="$(unzip -Z -s "$ZIP" | grep -E '^[-dlcbps?][-rwxsStTa?]{5,9}[[:space:]]' || true)"
  local TYPES=() SIZES=()
  local line
  while IFS= read -r line; do
    [ -n "$line" ] || continue
    TYPES+=("${line:0:1}")
    SIZES+=("$(echo "$line" | awk '{print $4}')")
  done <<<"$types_out"

  [ "${#NAMES[@]}" -eq "${#TYPES[@]}" ] || die "Could not read the ZIP's entry types reliably (${#NAMES[@]} names, ${#TYPES[@]} types). Refusing."
  [ "${#NAMES[@]}" -le "$MAX_ENTRIES" ] || die "The ZIP has more than $MAX_ENTRIES entries."

  local totals total_bytes
  totals="$(unzip -Z -t "$ZIP" | sed -n -E 's/^ *([0-9]+) files?, ([0-9]+) bytes uncompressed.*/\2/p' | head -n 1)"
  total_bytes="${totals:-}"
  [[ "$total_bytes" =~ ^[0-9]+$ ]] || die "Could not read the ZIP's total size. Refusing."
  [ "$total_bytes" -le "$MAX_TOTAL_BYTES" ] || die "The ZIP expands to more than $((MAX_TOTAL_BYTES / 1024 / 1024)) MB. Refusing."

  local i name type prob isdir
  local FILE_ENTRIES=()
  declare -A SEEN=()
  for i in "${!NAMES[@]}"; do
    name="${NAMES[$i]}"
    type="${TYPES[$i]}"
    # "?" means the ZIP stores no Unix file-type bits; unzip extracts such
    # entries as plain files, so it is accepted (links are still rejected).
    case "$type" in
      -|d|\?) ;;
      l) die "The ZIP contains a symbolic link ('$name'). Rejected." ;;
      *) die "The ZIP contains a special file ('$name'). Rejected." ;;
    esac
    isdir=0
    if [ "$type" = "d" ]; then
      isdir=1
      name="${name%/}"
    else
      case "$name" in */) die "Entry '$name' ends in '/' but is not a directory. Rejected." ;; esac
      [[ "${SIZES[$i]}" =~ ^[0-9]+$ ]] || die "Could not read the size of '$name'."
      [ "${SIZES[$i]}" -le "$MAX_FILE_BYTES" ] || die "File '$name' is larger than $((MAX_FILE_BYTES / 1024 / 1024)) MB. Rejected."
    fi
    prob="$(path_problem "$name")"
    [ -z "$prob" ] || die "Unsafe path in the ZIP: '${NAMES[$i]}' ($prob). Rejected."
    [ -z "${SEEN[$name]:-}" ] || die "Duplicate entry in the ZIP: $name"
    SEEN[$name]=1
    if [ "$isdir" -eq 0 ]; then FILE_ENTRIES+=("$name"); fi
  done

  # ---- 3. Extract to a private temporary folder -------------------------
  TMP="$(mktemp -d "${TMPDIR:-/tmp}/jenga-batch.XXXXXX")"
  unzip -q "$ZIP" -d "$TMP/x" || die "Extraction failed."
  if [ -n "$(find "$TMP/x" -mindepth 1 ! -type f ! -type d 2>/dev/null)" ]; then
    die "The extracted ZIP contains links or special files. Rejected."
  fi

  # ---- 4. Manifest ------------------------------------------------------
  local MANIFEST="$TMP/x/BATCH_MANIFEST.md"
  [ -f "$MANIFEST" ] || die "BATCH_MANIFEST.md is missing from the top level of the ZIP."

  local h
  for h in "${REQUIRED_HEADINGS[@]}"; do
    grep -Fxq "## $h" "$MANIFEST" || die "BATCH_MANIFEST.md is missing the required section '## $h'."
  done
  [ "$(grep -c '^```jenga-manifest[[:space:]]*$' "$MANIFEST")" -eq 1 ] || die "BATCH_MANIFEST.md must contain exactly one 'jenga-manifest' block."

  local block
  block="$(awk 'BEGIN{f=0} /^```jenga-manifest[[:space:]]*$/ {f=1; next} f && /^```[[:space:]]*$/ {exit} f {print}' "$MANIFEST")"

  local M_BATCH="" M_TITLE="" M_BRANCH="" M_BASE="" M_COMMIT=""
  local M_FILES=()
  local key val
  while IFS= read -r line || [ -n "$line" ]; do
    line="${line%$'\r'}"
    [ -n "${line//[[:space:]]/}" ] || continue
    case "$line" in \#*) continue ;; esac
    key="${line%%:*}"
    val="${line#*:}"
    val="${val# }"
    case "$key" in
      batch) M_BATCH="$val" ;;
      title) M_TITLE="$val" ;;
      branch) M_BRANCH="$val" ;;
      base) M_BASE="$val" ;;
      commit-message) M_COMMIT="$val" ;;
      file) M_FILES+=("$val") ;;
      *) die "Unknown key '$key' in the manifest block." ;;
    esac
  done <<<"$block"

  [[ "$M_BATCH" =~ ^[A-Za-z0-9._-]{1,20}$ ]] || die "Manifest 'batch' is missing or invalid."
  [[ "$M_TITLE" =~ $TEXT_RE ]] && [ "${#M_TITLE}" -le 100 ] || die "Manifest 'title' is missing or contains unsupported characters."
  [[ "$M_BRANCH" =~ ^[A-Za-z0-9._/-]+$ ]] || die "Manifest 'branch' is missing or invalid."
  [[ "$M_BASE" == "none" || "$M_BASE" =~ ^[0-9a-f]{7,40}$ ]] || die "Manifest 'base' must be 'none' or a commit hash."
  if [ -n "$M_COMMIT" ]; then
    [[ "$M_COMMIT" =~ $TEXT_RE ]] && [ "${#M_COMMIT}" -le 120 ] || die "Manifest 'commit-message' contains unsupported characters."
  else
    M_COMMIT="Batch $M_BATCH: $M_TITLE"
  fi
  [ "${#M_FILES[@]}" -gt 0 ] || die "The manifest lists no files."

  local ACTIONS=() PATHS=() SHAS=()
  local entry action path sha extra
  declare -A MSEEN=()
  for entry in "${M_FILES[@]}"; do
    read -r action path sha extra <<<"$entry"
    [ -z "${extra:-}" ] || die "Malformed manifest file line: '$entry'"
    case "$action" in ADD|MODIFY) ;; *) die "Manifest action must be ADD or MODIFY (got '$action'). Batch ZIPs cannot delete files." ;; esac
    [ "$path" != "BATCH_MANIFEST.md" ] || die "BATCH_MANIFEST.md must not list itself."
    prob="$(path_problem "$path")"
    [ -z "$prob" ] || die "Unsafe path in the manifest: '$path' ($prob)."
    [[ "$sha" =~ ^[0-9a-f]{64}$ ]] || die "Missing or invalid sha256 for '$path'."
    [ -z "${MSEEN[$path]:-}" ] || die "Manifest lists '$path' twice."
    MSEEN[$path]=1
    if [ "$path" = "scripts/install-batch-zip.sh" ] && [ "$action" = "MODIFY" ] && [ "$ALLOW_INSTALLER" -eq 0 ]; then
      die "This batch modifies the installer itself. If you trust it, re-run with --allow-installer-update."
    fi
    ACTIONS+=("$action"); PATHS+=("$path"); SHAS+=("$sha")
  done

  # The ZIP must contain exactly the files the manifest lists.
  local zip_list manifest_list diff_a diff_b
  zip_list="$(printf '%s\n' "${FILE_ENTRIES[@]}" | grep -vx 'BATCH_MANIFEST.md' | LC_ALL=C sort || true)"
  manifest_list="$(printf '%s\n' "${PATHS[@]}" | LC_ALL=C sort)"
  diff_a="$(LC_ALL=C comm -23 <(echo "$zip_list") <(echo "$manifest_list") | sed '/^$/d')"
  diff_b="$(LC_ALL=C comm -13 <(echo "$zip_list") <(echo "$manifest_list") | sed '/^$/d')"
  if [ -n "$diff_a" ]; then echo "$diff_a" | sed 's/^/  in ZIP but not in manifest: /' >&2; fi
  if [ -n "$diff_b" ]; then echo "$diff_b" | sed 's/^/  in manifest but not in ZIP: /' >&2; fi
  [ -z "$diff_a$diff_b" ] || die "The ZIP contents do not match its manifest. Rejected."

  local actual
  for i in "${!PATHS[@]}"; do
    actual="$(sha256sum "$TMP/x/${PATHS[$i]}" | awk '{print $1}')"
    [ "$actual" = "${SHAS[$i]}" ] || die "Checksum mismatch for '${PATHS[$i]}'. The ZIP was damaged or altered. Download it again."
  done

  # ---- 5. Compare with the repository -----------------------------------
  [ "$branch" = "$M_BRANCH" ] || die "You are on branch '$branch' but this batch is for '$M_BRANCH'."

  if [ "$M_BASE" != "none" ]; then
    git cat-file -e "$M_BASE^{commit}" 2>/dev/null || die "This batch was built on commit $M_BASE, which your repository does not have. Run 'git pull' and try again."
    git merge-base --is-ancestor "$M_BASE" HEAD || die "Your repository does not include commit $M_BASE, which this batch builds on. Run 'git pull' and try again."
  fi

  local dest cur part parts parent
  for i in "${!PATHS[@]}"; do
    path="${PATHS[$i]}"
    action="${ACTIONS[$i]}"
    dest="$ROOT/$path"
    # No symbolic link anywhere along the destination path.
    cur="$ROOT"
    IFS=/ read -ra parts <<<"$path"
    for part in "${parts[@]}"; do
      cur="$cur/$part"
      [ ! -L "$cur" ] || die "'$path' passes through a symbolic link ($cur). Refusing."
    done
    parent="$(dirname "$dest")"
    if [ "$action" = "ADD" ]; then
      [ ! -e "$dest" ] || die "ADD '$path' but that file already exists. Refusing to overwrite it."
      if git ls-files --error-unmatch -- "$path" >/dev/null 2>&1; then
        die "ADD '$path' but Git already tracks it. Refusing."
      fi
      # Every existing ancestor must be a directory.
      cur="$ROOT"
      IFS=/ read -ra parts <<<"$(dirname "$path")"
      for part in "${parts[@]}"; do
        [ "$part" != "." ] || continue
        cur="$cur/$part"
        if [ -e "$cur" ] && [ ! -d "$cur" ]; then die "'$cur' exists and is not a directory, so '$path' cannot be added."; fi
      done
    else
      git ls-files --error-unmatch -- "$path" >/dev/null 2>&1 || die "MODIFY '$path' but Git does not track that file. Refusing."
      [ -f "$dest" ] || die "MODIFY '$path' but the file is missing from your working tree."
    fi
  done

  # ---- 6. Report, and stop here for a dry run ---------------------------
  echo ""
  echo "Batch:  $M_BATCH - $M_TITLE"
  echo "Branch: $branch (matches the batch)"
  echo "Files:  ${#PATHS[@]} (this batch cannot delete files)"
  for i in "${!PATHS[@]}"; do echo "  ${ACTIONS[$i]}  ${PATHS[$i]}"; done

  if [ "$DRY" -eq 1 ]; then
    STATE="done"
    echo ""
    echo "Dry run: every check passed. Nothing was changed."
    return 0
  fi

  # ---- 7. Apply ---------------------------------------------------------
  STATE="applying"
  for i in "${!PATHS[@]}"; do
    path="${PATHS[$i]}"
    dest="$ROOT/$path"
    if [ "${ACTIONS[$i]}" = "ADD" ]; then
      ADDED+=("$path")
      mkdir -p -- "$(dirname "$dest")"
      cp -- "$TMP/x/$path" "$dest"
      chmod 644 -- "$dest"
    else
      MODIFIED+=("$path")
      cat -- "$TMP/x/$path" >"$dest"
    fi
  done

  # ---- 8. Verify what changed ------------------------------------------
  local status_out changed_path unexpected=0
  status_out="$(git status --porcelain --untracked-files=all)"
  while IFS= read -r line; do
    [ -n "$line" ] || continue
    changed_path="${line:3}"
    if [ -z "${MSEEN[$changed_path]:-}" ]; then
      echo "  unexpected change: $line" >&2
      unexpected=1
    fi
  done <<<"$status_out"
  [ "$unexpected" -eq 0 ] || die "Git reports changes that are not in the manifest."

  local ws="" out f
  out="$(git --no-pager diff --check 2>&1 || true)"
  if [ -n "$out" ]; then ws="$out"; fi
  for f in "${ADDED[@]}"; do
    out="$(git --no-pager diff --check --no-index -- /dev/null "$f" 2>&1 || true)"
    if [ -n "$out" ]; then ws="$ws"$'\n'"$out"; fi
  done
  if [ -n "$ws" ]; then
    echo "$ws" >&2
    die "git diff --check found whitespace problems (listed above). Ask for a corrected ZIP."
  fi

  local unchanged=()
  for i in "${!PATHS[@]}"; do
    if [ "${ACTIONS[$i]}" = "MODIFY" ] && ! grep -Fxq -- " M ${PATHS[$i]}" <<<"$status_out"; then
      unchanged+=("${PATHS[$i]}")
    fi
  done

  local patch="$gitdir/jenga-last-batch.diff"
  {
    git --no-pager diff --no-color
    for f in "${ADDED[@]}"; do
      git --no-pager diff --no-color --no-index -- /dev/null "$f" || true
    done
  } >"$patch"

  STATE="done"

  echo ""
  echo "=== git status --short ==="
  git status --short --untracked-files=all
  echo ""
  echo "=== git diff --check: no problems ==="
  echo ""
  echo "Added:    ${#ADDED[@]}"
  echo "Modified: $(( ${#MODIFIED[@]} - ${#unchanged[@]} ))"
  echo "Deleted:  0"
  if [ "${#unchanged[@]}" -gt 0 ]; then
    echo "Note: the manifest lists these MODIFY files, but they are identical to what you already have:"
    printf '  %s\n' "${unchanged[@]}"
  fi
  echo ""
  echo "=== git diff --stat (modified files) ==="
  git --no-pager diff --stat
  echo ""
  echo "Full diff saved to: $patch"
  if [ "$SUMMARY_ONLY" -eq 0 ]; then
    echo ""
    echo "=== Full diff ==="
    cat "$patch"
  else
    echo "View it with:  cat \"$patch\""
  fi

  echo ""
  echo "=============================================================="
  echo "Batch installed into your working tree. NOTHING is staged,"
  echo "committed or pushed. Review the diff above, then run these"
  echo "yourself, one at a time:"
  echo ""
  echo "  git add -- ${PATHS[*]}"
  echo "  git diff --cached --stat"
  echo "  git commit -m \"$M_COMMIT\""
  echo "  git push"
  echo "  git log -1 --oneline"
  echo ""
  echo "To discard this batch instead:"
  if [ "${#MODIFIED[@]}" -gt 0 ]; then echo "  git checkout -- ${MODIFIED[*]}"; fi
  if [ "${#ADDED[@]}" -gt 0 ]; then echo "  rm -f -- ${ADDED[*]}"; fi
  echo "=============================================================="
}

main "$@"; exit $?
