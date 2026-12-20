#!/usr/bin/env bash
# evidence.sh — gather deterministic CV evidence from the current git repo.
#
# Usage:
#   scripts/evidence.sh            # discovery: list every author, so you can spot the user's identity
#   scripts/evidence.sh "<regex>"  # evidence for commits whose author matches (name or email)
#   scripts/evidence.sh ALL        # no author filter: a solo repo where every commit is the user's
#
# The match is a case-insensitive extended regex. Prints a plain-text brief, writes nothing.
# Every number comes from git or the files, never guessed.

set -euo pipefail

AUTHOR="${1:-}"

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1 || ! git log -1 >/dev/null 2>&1; then
  echo "Not a git repository, or it has no commits." >&2
  echo "Fall back to reading the working files directly (README, code, configs)." >&2
  echo "Git cannot confirm authorship here, so say so and rely on the user's own account of what they built." >&2
  exit 1
fi

line() { printf '\n===== %s =====\n' "$1"; }

# Always show every author first. This is how an unconfigured, default or forgotten
# identity (e.g. "ubuntu", "root", an old email) becomes visible instead of silently missed.
line "ALL AUTHORS IN THIS REPO (commits  name <email>)"
git shortlog -sne --all 2>/dev/null || git log --all --format='%an <%ae>' | sort | uniq -c | sort -rn
DISTINCT=$(git log --all --format='%ae' | sort -u | wc -l | tr -d ' ')
echo "distinct authors: $DISTINCT"

# Discovery mode: no identity supplied yet.
if [ -z "$AUTHOR" ]; then
  line "NEXT STEP"
  if [ "$DISTINCT" = "1" ]; then
    echo "Only one author — everything here is almost certainly the user's."
    echo "Confirm with the user, then re-run:  evidence.sh ALL"
  else
    echo "Several authors. Ask the user which identities above are theirs — an odd or"
    echo "default-looking one may still be them (git config was unset at the time)."
    echo "Then re-run with a regex, e.g.:  evidence.sh \"jane|jsmith@acme\""
    echo "If the user is truly the only real contributor, use:  evidence.sh ALL"
  fi
  exit 0
fi

# "ALL" (any case) means no author filter: match every commit. "." matches any author under
# extended regex, which keeps the filter non-empty (safe under set -u).
MODE="matching author regex (case-insensitive): $AUTHOR"
if printf '%s' "$AUTHOR" | grep -qiE '^all$'; then
  AUTHOR="."
  MODE="no author filter — EVERY commit counted (solo-repo mode; confirm the repo is single-author)"
fi
# -E (extended regex) so a multi-identity filter like "jsmith|jane.smith|jsmith@acme" works:
# git treats | literally under its default basic regex, silently matching nothing.
AFILTER=(--author="$AUTHOR" --regexp-ignore-case --extended-regexp)

line "AUTHOR FILTER"
echo "$MODE"

line "COMMIT COUNT (reachable from HEAD, no merges)"
git log HEAD "${AFILTER[@]}" --no-merges --oneline | wc -l

line "COMMITS (newest first)"
git log HEAD "${AFILTER[@]}" --no-merges --date=short --pretty="%ad %h %s"

line "FILES THE AUTHOR TOUCHED (by number of their commits)"
git log HEAD "${AFILTER[@]}" --no-merges --name-only --pretty=format: \
  | sed '/^$/d' | sort | uniq -c | sort -rn | head -40

line "LANGUAGES / FILE TYPES IN THOSE FILES"
git log HEAD "${AFILTER[@]}" --no-merges --name-only --pretty=format: \
  | sed '/^$/d' | sort -u | sed -n 's/.*\.\([A-Za-z0-9]\+\)$/\1/p' | sort | uniq -c | sort -rn

line "COUNTABLE FACTS (verify before using in a bullet)"
TESTS=$(grep -rhoE "def test_[A-Za-z0-9_]+|it\(|test\(" tests test 2>/dev/null | wc -l || echo 0)
echo "test-like definitions in tests/ (SHARED across team — do NOT claim as yours): $TESTS"
for f in package.json pyproject.toml; do
  [ -f "$f" ] && echo "$f: $(grep -E '\"?version\"?\s*[:=]' "$f" | head -1 | tr -d ' ')"
done
ENDPOINTS=$(grep -rhoE "@app\.(get|post|put|delete|patch)|@router\.(get|post|put|delete|patch)" src app 2>/dev/null | wc -l || echo 0)
echo "FastAPI-style route decorators found (whole repo, not author-filtered): $ENDPOINTS"

line "REMINDERS"
cat <<'EOF'
- Every number above is raw: confirm it belongs to the user and is substantiatable before it enters a bullet.
- Test counts and endpoint counts span the whole repo / team. Attribute only what git blame supports.
- Verify a headline file's author:  git log -1 --format='%an' -- <path>
EOF
