#!/usr/bin/env bash
# Claude Code SessionStart hook: get up to date and show where the last session left off,
# so Noah only has to type the task. Never fails the session.
cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0
git pull -q --ff-only origin main >/dev/null 2>&1 || echo "Note: git pull didn't fast-forward; check the branch before working."
echo "=== HANDOVER.md (where the last session left off) ==="
if [ -f HANDOVER.md ]; then cat HANDOVER.md; else echo "(no HANDOVER.md yet: create one at the end of this session)"; fi
echo
echo "=== Recent changes on main ==="
git log --oneline -8 origin/main 2>/dev/null
exit 0
