# New-Project Scaffolder

A Claude Code / agent skill that sets up a fresh AI/Python project the right way — the folder
structure, a lean `CLAUDE.md` of engineering rules, and a `.claude/settings.json` security
baseline — **building only the parts the project actually needs**, decided from its spec.

## What it does

- Reads your project spec (or asks a short Q&A) to learn what kind of project it is.
- Creates only the folders and files that fit — no empty placeholder modules, no unused layers.
- Drops in a ready `CLAUDE.md` (DRY, YAGNI, modular, reproducible, fail-loudly, tested) and a
  security `settings.json` that blocks destructive commands, with extra guards added only when
  the project uses a database, migrations, Docker, or a protected data folder.
- Runs the setup and tests, then suggests your first commit.

## How to use

1. Install the skill where your agent reads skills (e.g. `~/.claude/skills/new-project/`).
2. In an empty folder (or pointing at a spec file), say: *"Scaffold a new project."*
3. Answer a few questions, confirm the structure it proposes, and it builds it.

Pairs well with a project-spec step: write the spec first, then scaffold from it.

## Files

- `SKILL.md` — the method the agent follows.
- `reference/structure.md` — the menu of parts and when each belongs (the source of truth).
- `templates/CLAUDE.md`, `templates/settings.json` — the rules and security baseline it installs.
- `assets/project-structure.svg` (+ `.png`) — a clean base-structure reference diagram.

## Support

Questions, bug reports, or ideas: **aljebraschoolofthought@gmail.com**

## License

Single-user license for the buyer's own use. Don't redistribute or resell the files.
