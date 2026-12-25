#!/usr/bin/env bash
# Install or update vstack for Grok Build, Claude Code, and/or Codex.
# Idempotent: re-running refreshes the install from this checkout.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MODE="all"
LINK=0

usage() {
  cat <<'EOF'
Usage: scripts/install.sh [--all|--cursor|--claude|--codex] [--link]

  --all      Install for Grok Build, Claude Code, and Codex (default)
  --cursor   Install vstack for Grok Build (symlink/copy into ~/.cursor/plugins/local/vstack)
  --claude   Print Claude Code marketplace install commands (and ensure harness is built)
  --codex    Install skills into ~/.agents/skills/ and agents/adapter into ~/.codex/vstack/
  --link     Prefer symlinks over copies where applicable (Grok Build + Codex)

EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --all) MODE=all ;;
    --cursor) MODE=cursor ;;
    --claude) MODE=claude ;;
    --codex) MODE=codex ;;
    --link) LINK=1 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage; exit 1 ;;
  esac
  shift
done

need_harness() {
  if [[ ! -d "$ROOT/harness/claude-code" ]]; then
    echo "Generating Claude Code harness tree..."
    node "$ROOT/scripts/generate-vstack-harness-trees.mjs"
  fi
}

install_cursor() {
  local dest="${HOME}/.cursor/plugins/local/vstack"
  mkdir -p "$(dirname "$dest")"
  if [[ -L "$dest" || -d "$dest" || -f "$dest" ]]; then
    rm -rf "$dest"
  fi
  if [[ "$LINK" -eq 1 ]]; then
    ln -s "$ROOT" "$dest"
    echo "Grok Build: symlinked $dest -> $ROOT"
  else
    mkdir -p "$dest"
    for item in agents assets automations docs skills .cursor-plugin plugin.json LICENSE README.md; do
      if [[ -e "$ROOT/$item" ]]; then
        cp -a "$ROOT/$item" "$dest/"
      fi
    done
    echo "Grok Build: installed copy at $dest"
  fi
  echo "  Then run /add-plugin vstack if the plugin is not already enabled, and /setup-vstack."
}

install_claude() {
  need_harness
  echo "Claude Code: marketplace points at harness/claude-code via .claude-plugin/marketplace.json"
  echo "  From Claude Code, run:"
  echo "    /plugin marketplace add marvinvista/vstack"
  echo "    /plugin install vstack"
  echo "  Or, for a local checkout:"
  echo "    /plugin marketplace add $ROOT"
  echo "    /plugin install vstack@vstack"
  echo "  Then run /vstack:setup-vstack."
}

# Replace or insert the managed vstack block in AGENTS.md (idempotent).
upsert_codex_agents_md() {
  local agents_md="$1"
  local marker_begin="<!-- vstack-codex-adapter:begin -->"
  local marker_end="<!-- vstack-codex-adapter:end -->"
  local block
  block=$(cat <<EOF
$marker_begin
## vstack

When using vstack skills, read \`~/.codex/vstack/docs/harness/codex.md\` once per session and map Grok Build names with that adapter.
Skill folders live in \`~/.agents/skills/\`. Agents live in \`~/.codex/vstack/agents/\`.
Prefer \`\$vstack-mode\` for rigorous work. Run \`\$setup-vstack\` to write \`## vstack model configuration\` below or elsewhere in this file.
$marker_end
EOF
)
  mkdir -p "$(dirname "$agents_md")"
  if [[ ! -f "$agents_md" ]]; then
    printf '%s\n\n' "# AGENTS.md" >"$agents_md"
  fi
  # Strip any previous managed block (new or legacy markers).
  python3 - "$agents_md" "$block" <<'PY'
import sys
from pathlib import Path
path = Path(sys.argv[1])
block = sys.argv[2]
text = path.read_text(encoding="utf-8")
begin = "<!-- vstack-codex-adapter:begin -->"
end = "<!-- vstack-codex-adapter:end -->"
legacy = "<!-- vstack-codex-adapter -->"
if begin in text and end in text:
    pre, rest = text.split(begin, 1)
    _, post = rest.split(end, 1)
    text = pre.rstrip() + "\n\n" + block + "\n" + post.lstrip()
elif legacy in text:
    # Drop legacy single-marker section through next blank-line-separated chunk end is fragile;
    # remove from marker to EOF of that appended section by cutting marker onward if it was appended last.
    pre, rest = text.split(legacy, 1)
    # Drop legacy marker and everything after it that was our old append; keep only pre.
    text = pre.rstrip() + "\n\n" + block + "\n"
else:
    text = text.rstrip() + "\n\n" + block + "\n"
path.write_text(text, encoding="utf-8")
PY
}

install_codex() {
  local skills_dest="${HOME}/.agents/skills"
  local vstack_dest="${HOME}/.codex/vstack"
  mkdir -p "$skills_dest" "${HOME}/.codex"

  # Skills
  local count=0
  for skill_dir in "$ROOT"/skills/*/; do
    [[ -f "${skill_dir}SKILL.md" ]] || continue
    local name
    name="$(basename "$skill_dir")"
    local target="${skills_dest}/${name}"
    if [[ -L "$target" || -d "$target" || -f "$target" ]]; then
      rm -rf "$target"
    fi
    if [[ "$LINK" -eq 1 ]]; then
      ln -s "$(cd "$skill_dir" && pwd)" "$target"
    else
      cp -a "$skill_dir" "$target"
    fi
    count=$((count + 1))
  done

  # Agents + Codex adapter under ~/.codex/vstack (self-contained in copy mode)
  if [[ -L "$vstack_dest" || -d "$vstack_dest" || -f "$vstack_dest" ]]; then
    rm -rf "$vstack_dest"
  fi
  if [[ "$LINK" -eq 1 ]]; then
    ln -s "$ROOT" "$vstack_dest"
    echo "Codex: symlinked $vstack_dest -> $ROOT"
  else
    mkdir -p "$vstack_dest/docs/harness"
    cp -a "$ROOT/agents" "$vstack_dest/agents"
    mkdir -p "$vstack_dest/docs/harness"
    cp -a "$ROOT/docs/harness/codex.md" "$vstack_dest/docs/harness/codex.md"
    # Convenience copies so relative docs links from agents stay useful.
    if [[ -f "$ROOT/LICENSE" ]]; then
      cp -a "$ROOT/LICENSE" "$vstack_dest/LICENSE"
    fi
    echo "Codex: copied agents + adapter into $vstack_dest"
  fi

  upsert_codex_agents_md "${HOME}/.codex/AGENTS.md"

  local note="${HOME}/.codex/vstack-README.md"
  cat >"$note" <<EOF
# vstack (Codex)

Skills: ~/.agents/skills/  ($count installed)
Agents: ~/.codex/vstack/agents/
Adapter: ~/.codex/vstack/docs/harness/codex.md

Model roles: run \$setup-vstack (or follow ~/.agents/skills/setup-vstack/SKILL.md).
It writes a \`## vstack model configuration\` section into \`~/.codex/AGENTS.md\`.

Copy mode is self-contained: paths in AGENTS.md point under ~/.codex/vstack/, not the clone.
Pass --link to symlink ~/.codex/vstack and ~/.agents/skills/* to a live checkout for editing.
EOF

  echo "Codex: installed $count skills under $skills_dest"
  echo "  Bundle: $vstack_dest"
  echo "  AGENTS.md updated (idempotent): ${HOME}/.codex/AGENTS.md"
  echo "  Restart Codex if skills do not appear, then run \$setup-vstack."
}

case "$MODE" in
  all)
    install_cursor
    install_claude
    install_codex
    ;;
  cursor) install_cursor ;;
  claude) install_claude ;;
  codex) install_codex ;;
esac
