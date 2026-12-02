#!/usr/bin/env bash
#
# code_picker.sh - List code files from a cloned repo, pick one (1-10), copy to clipboard.
#
# Usage:
#   ./code_picker.sh <repo-url> [branch]
#
# Env:
#   KEEP_CLONE=1   keep the temp clone for inspection
#
set -euo pipefail

REPO_URL="${1:-}"
BRANCH="${2:-}"

CODE_EXTS=(c h cc cpp cxx hpp hh java py rb go rs js jsx ts tsx sh bash php lua r kt swift cs fs sql html css vue svelte json yaml yml toml ini)
SKIP_DIRS=(.git node_modules vendor dist build target bin obj .venv __pycache__ .idea .vscode)

[[ -z "$REPO_URL" ]] && { echo "Usage: $0 <repo-url> [branch]"; exit 1; }
command -v git >/dev/null 2>&1 || { echo "git not found"; exit 1; }

copy_to_clip() {
  local data="$1"
  if   command -v pbcopy  >/dev/null 2>&1; then printf '%s' "$data" | pbcopy
  elif command -v wl-copy >/dev/null 2>&1; then printf '%s' "$data" | wl-copy
  elif command -v xclip   >/dev/null 2>&1; then printf '%s' "$data" | xclip -selection clipboard
  elif command -v xsel    >/dev/null 2>&1; then printf '%s' "$data" | xsel --clipboard --input
  elif command -v clip.exe>/dev/null 2>&1; then printf '%s' "$data" | clip.exe
  else return 1; fi
}

if ! copy_to_clip "test" 2>/dev/null; then
  echo "No clipboard tool found (install pbcopy/wl-copy/xclip/xsel)." >&2
  exit 1
fi

TMP_DIR="$(mktemp -d)"
cleanup() { [[ "${KEEP_CLONE:-0}" == "1" ]] && echo "Clone kept: $TMP_DIR" || rm -rf "$TMP_DIR"; }
trap cleanup EXIT

echo "Cloning $REPO_URL ..."
CLONE_ARGS=(--depth 1)
[[ -n "$BRANCH" ]] && CLONE_ARGS+=(--branch "$BRANCH")
git clone "${CLONE_ARGS[@]}" "$REPO_URL" "$TMP_DIR/repo" 2>/dev/null || { echo "Clone failed."; exit 1; }

# Build a single, well-formed find expression:
#   find ROOT $$ -name .git -o -name node_modules ... $$ -prune -o -type f $$ -iname '*.c' -o ... $$ -print0
prune_expr=()
for d in "${SKIP_DIRS[@]}"; do
  [[ -n "$d" ]] || continue
  (( ${#prune_expr[@]} )) && prune_expr+=(-o)
  prune_expr+=(-name "$d")
done

ext_expr=()
for e in "${CODE_EXTS[@]}"; do
  [[ -n "$e" ]] || continue
  (( ${#ext_expr[@]} )) && ext_expr+=(-o)
  ext_expr+=(-iname "*.$e")
done

mapfile -d '' FILES < <(
  find "$TMP_DIR/repo" $$ "${prune_expr[@]}" $$ -prune -o -type f $$ "${ext_expr[@]}" $$ -print0
)

TOTAL="${#FILES[@]}"
[[ "$TOTAL" -eq 0 ]] && { echo "No code files found."; exit 1; }

LIMIT=$(( TOTAL < 10 ? TOTAL : 10 ))
echo
echo "Found $TOTAL code file(s). Showing first $LIMIT:"
echo "----------------------------------------"
for ((i=0; i<LIMIT; i++)); do
  printf '%2d) %s\n' $((i+1)) "${FILES[$i]#"$TMP_DIR/repo/"}"
done
echo "----------------------------------------"

read -rp "Select a number (1-$LIMIT, or q to quit): " choice
[[ "$choice" =~ ^[Qq]$ ]] && exit 0
[[ "$choice" =~ ^[0-9]+$ ]] && (( choice >= 1 && choice <= LIMIT )) || { echo "Invalid selection."; exit 1; }

selected="${FILES[$((choice-1))]}"
rel="${selected#"$TMP_DIR/repo/"}"

copy_to_clip "$(cat "$selected")" || { echo "Clipboard copy failed."; exit 1; }
echo
echo "Copied to clipboard: $rel ($(wc -c < "$selected") bytes)"
