# claude-code-skills

My personal Claude Code skills, synced across machines.

## What's here

- `claude/skills/` — custom Claude Code skills (user-level, available in every repo).
  - `cv-bullets/` — extract defensible, CV-ready achievement bullets from any codebase.
  - `project-spec/` — facilitate writing a project spec through structured brainstorm and debate (not auto-generate it); writes `docs/project-spec.md`.
  - `new-project/` — scaffold a new project with your standard structure, rules and security, building only the parts the spec calls for.

### How the two project skills work together

```
/project-spec   →  brainstorm + write docs/project-spec.md   (you stay the decision-maker)
/new-project    →  reads that spec, scaffolds the structure   (CLAUDE.md rules + security baked in)
```

`new-project` carries three things into every project it builds: your permanent
`CLAUDE.md` rules, a `.claude/settings.json` security denylist, and the base-structure
reference image. The structure menu is a superset — each project gets only the subset it
needs. The menu and the per-project rules live in `claude/skills/new-project/reference/`,
`templates/` and `assets/`.

### How to use (starting a new project)

Once installed (see below), open Claude Code in your new, empty project folder and:

1. **Write the spec.** Type `/project-spec` and paste your rough description. Claude
   interviews you section by section, challenges weak choices, and writes
   `docs/project-spec.md`. You make every decision — it only facilitates.
2. **Scaffold.** Type `/new-project`. Claude reads the spec (or asks a few questions if
   there is no spec yet), builds only the folders/files the project needs, and drops in
   your `CLAUDE.md` rules, the security denylist, and the reference image.

You can run step 2 on its own if you'd rather answer a quick Q&A than write a full spec.

### Editing what gets built

- Change your permanent rules → `claude/skills/new-project/templates/CLAUDE.md`
- Change the security blocks → `claude/skills/new-project/templates/settings.json`
  (base) and the per-project table in `claude/skills/new-project/reference/structure.md`
- Change which folders/files belong, and when → `reference/structure.md`

Edit here (one source of truth), then `git commit` + `push`. No re-install needed —
`install.sh` symlinks the folder, so edits take effect immediately.

## Install on a new PC

```bash
git clone https://github.com/aljebraschool/claude-code-skills.git ~/claude-code-skills
cd ~/claude-code-skills && ./install.sh
```

`install.sh` symlinks each skill into `~/.claude/skills/`, so the files live here (one
source of truth) and Claude Code loads them from your home skills folder.

## Add a skill later

Put it under `claude/skills/<name>/`, then re-run `./install.sh`.
