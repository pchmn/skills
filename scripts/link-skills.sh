#!/usr/bin/env bash
set -euo pipefail

# NOTE: This is a dev-only script, intended for use by maintainers of this repo.
# It is not a supported installer. Modifications to it, or requests for
# modifications, will not be approved.
#
# Links the skills listed in SKILLS into the local skill directories used by
# each agent harness, and removes the links to this repo's other skills:
#   - ~/.claude/skills: Claude Code
#   - ~/.agents/skills: Codex and other Agent Skills-compatible harnesses
# Each entry is a symlink into this repo, so a `git pull` is all that's needed
# to keep installed skills up to date.

REPO="$(cd "$(dirname "$0")/.." && pwd)"
DESTS=("$HOME/.claude/skills" "$HOME/.agents/skills")

# Left out on purpose: `code-review`, `implement` and `implement-spec`, since a
# personal skill hides the project skill of the same name, and `prototype`, which
# would replace the one installed from emilkowalski/skills.
SKILLS=(
  domain-modeling
  grill-with-docs
  grilling
  interactive-form
  pr
  pr-retro
  retro
  setup-matt-pocock-skills
  shift-left
  teach
  to-spec
  to-tickets
  triage
  writing-for-agents
)

srcs=()
for name in "${SKILLS[@]}"; do
  src="$(find "$REPO/skills" -path "*/$name/SKILL.md" -not -path '*/node_modules/*' -not -path '*/deprecated/*' -exec dirname {} \;)"
  if [ ! -d "$src" ]; then
    echo "error: expected exactly one skill named $name in $REPO/skills." >&2
    exit 1
  fi
  srcs+=("$src")
done

for DEST in "${DESTS[@]}"; do
  # If $DEST is a symlink that resolves into this repo, we'd end up writing the
  # per-skill symlinks back into the repo's own skills/ tree. Detect and bail
  # out instead of polluting the working copy.
  if [ -L "$DEST" ]; then
    resolved="$(readlink -f "$DEST")"
    case "$resolved" in
      "$REPO"|"$REPO"/*)
        echo "error: $DEST is a symlink into this repo ($resolved)." >&2
        echo "Remove it (rm \"$DEST\") and re-run; the script will recreate it as a real dir." >&2
        exit 1
        ;;
    esac
  fi

  mkdir -p "$DEST"

  for link in "$DEST"/*; do
    [ -L "$link" ] || continue
    case "$(readlink "$link")" in
      "$REPO"/skills/*) ;;
      *) continue ;;
    esac
    case " ${SKILLS[*]} " in
      *" $(basename "$link") "*) ;;
      *)
        rm "$link"
        echo "unlinked $(basename "$link") ($DEST)"
        ;;
    esac
  done

  for i in "${!SKILLS[@]}"; do
    name="${SKILLS[$i]}"
    src="${srcs[$i]}"
    target="$DEST/$name"

    if [ -e "$target" ] && [ ! -L "$target" ]; then
      rm -rf "$target"
    fi

    ln -sfn "$src" "$target"
    echo "linked $name -> $src ($DEST)"
  done
done
