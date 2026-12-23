#!/usr/bin/env bash
# Generate single or bulk brand concepts & website briefs through Codex CLI
# using prompts/brand-strategist.md.
#
#   scripts/codex-brief.sh "<request>" [out-file]
#   scripts/codex-brief.sh -f <request-file> [out-file]
#
# Used by Luo Yi (agents/luo-yi.md) in Phase 0 (Brand Ideation & Brief) before
# a site or niche batch enters Alpha -> Luo Yi (logo + brand kit). If out-file
# is omitted or `-`, the generated brief(s) are written to stdout; otherwise
# written to out-file and the resolved path is printed.
#
# Env overrides:
#   CODEX_BIN    path to the codex binary (default: PATH or Codex.app bundle)
#   CODEX_MODEL  model slug (default: none — Codex uses ~/.codex/config.toml)
set -euo pipefail

usage() {
  echo "usage: $0 \"<request>\" [out-file]" >&2
  echo "       $0 -f <request-file> [out-file]" >&2
  exit 2
}

[ $# -lt 1 ] && usage

if [ "$1" = "-f" ]; then
  [ $# -lt 2 ] && usage
  [ -r "$2" ] || { echo "request file not readable: $2" >&2; exit 2; }
  request=$(cat "$2")
  out=${3:--}
else
  request=$1
  out=${2:--}
fi

[ -n "$request" ] || { echo "request must not be empty" >&2; exit 2; }

repo_root=$(cd "$(dirname "$0")/.." && pwd)
prompt_file="$repo_root/prompts/brand-strategist.md"
[ -r "$prompt_file" ] || { echo "strategist prompt not found: $prompt_file" >&2; exit 1; }

bin=${CODEX_BIN:-}
if [ -z "$bin" ]; then
  if command -v codex >/dev/null 2>&1; then
    bin=$(command -v codex)
  else
    for candidate in \
      /Applications/Codex.app/Contents/Resources/codex-cli/bin/codex \
      /Applications/Codex.app/Contents/Resources/codex; do
      if [ -x "$candidate" ]; then bin=$candidate; break; fi
    done
    bin=${bin:-/Applications/Codex.app/Contents/Resources/codex-cli/bin/codex}
  fi
fi
[ -x "$bin" ] || { echo "codex binary not found ($bin) — install Codex.app or set CODEX_BIN" >&2; exit 1; }

model_args=()
[ -n "${CODEX_MODEL:-}" ] && model_args=(-m "$CODEX_MODEL")

tmpdir=$(mktemp -d -t codex-brief)
tmpout="$tmpdir/brief.txt"
log="$tmpdir/codex.log"
trap 'rm -rf "$tmpdir"' EXIT

system_prompt=$(cat "$prompt_file")
combined_prompt="$system_prompt

---

User Request:
$request

Respond with ONLY the final output matching the Output Format rules above. Do not run shell commands or inspect files."

"$bin" exec --skip-git-repo-check --ephemeral -s read-only \
  ${model_args[@]+"${model_args[@]}"} \
  -C "$tmpdir" -o "$tmpout" -- "$combined_prompt" </dev/null >"$log" 2>&1 || {
  grep -v -E 'codex_models_manager|codex_mcp_startup|rmcp::|^hook:|clamping .* hook timeout' "$log" | tail -20 >&2
  exit 1
}

if [ ! -s "$tmpout" ]; then
  echo "codex finished but produced an empty brief" >&2
  grep -v -E 'codex_models_manager|codex_mcp_startup|rmcp::|^hook:|clamping .* hook timeout' "$log" | tail -20 >&2
  exit 1
fi

if [ "$out" = "-" ]; then
  cat "$tmpout"
else
  mkdir -p "$(dirname "$out")"
  cp "$tmpout" "$out"
  outpath="$(cd "$(dirname "$out")" && pwd)/$(basename "$out")"
  echo "$outpath"
fi
