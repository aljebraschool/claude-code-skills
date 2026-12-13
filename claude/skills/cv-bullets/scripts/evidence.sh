#!/usr/bin/env bash
# evidence.sh — gather deterministic CV evidence for ONE author in the current git repo.
# Usage: scripts/evidence.sh "Author Name or email"   (match is a case-insensitive regex)
# Prints a plain-text brief. Writes nothing. Numbers come from git/files, never guessed.

set -euo pipefail

AUTHOR="${1:-}"
if [ -z "$AUTHOR" ]; then
  echo "usage: evidence.sh \"<author name or email>\"" >&2
  exit 2
fi

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "Not inside a git repository." >&2
  exit 1
fi

line() { printf '\n===== %s =====\n' "$1"; }

line "AUTHOR FILTER"
echo "matching (regex, case-insensitive): $AUTHOR"

# -E (extended regex) so a multi-identity filter like "ridwan|aljebra|versavvy" works:
# git treats | literally under its default basic regex, silently matching nothing.
AFILTER=(--author="$AUTHOR" --regexp-ignore-case --extended-regexp)

line "COMMIT COUNT (reachable from HEAD, no merges)"
git log HEAD "${AFILTER[@]}" --no-merges --oneline | wc -l

line "COMMITS (newest first)"
git log HEAD "${AFILTER[@]}" --no-merges \
  --date=short --pretty="%ad %h %s"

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
- Every number above is raw: confirm it belongs to the AUTHOR and is substantiatable before it enters a bullet.
- Test counts and endpoint counts span the whole repo / team. Attribute only what git blame supports.
- Verify a headline file's author:  git log -1 --format='%an' -- <path>
EOF
