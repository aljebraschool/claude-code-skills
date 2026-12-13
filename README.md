# claude-code-skills

My personal Claude Code skills, synced across machines.

## What's here

- `claude/skills/` — custom Claude Code skills (user-level, available in every repo).
  - `cv-bullets/` — extract defensible, CV-ready achievement bullets from any codebase.

## Install on a new PC

```bash
git clone https://github.com/aljebraschool/claude-code-skills.git ~/claude-code-skills
cd ~/claude-code-skills && ./install.sh
```

`install.sh` symlinks each skill into `~/.claude/skills/`, so the files live here (one
source of truth) and Claude Code loads them from your home skills folder.

## Add a skill later

Put it under `claude/skills/<name>/`, then re-run `./install.sh`.
