---
name: new-project
description: Scaffold a new AI/Python project with a clean, modern structure, engineering rules and security baked in. Use when the user wants to start a new project, bootstrap a repo, set up the base structure, or "set up a new project". Spec-driven — builds only the parts the project actually needs.
---

# New project scaffolder

Set up a fresh project with the user's house structure, permanent rules (`CLAUDE.md`)
and security blocks (`.claude/settings.json`) — building **only the parts this project
needs**, decided from its spec. The full menu is a superset; most projects use a subset.

## The one rule that matters most

**The spec decides the structure — never dump the whole menu.** `notebooks/`, `static/`,
`routers/`, a database layer and Docker are all optional. Including parts the project does
not need is the failure to prevent. When unsure whether to include something, ask.

## Step 1 — Get the spec

Two ways in (support both):
1. **Spec file exists** — the user points at `docs/project-spec.md` (or any path), usually
   written with the `project-spec` skill. Read it and pull out: project type (API /
   data pipeline / ML / worker / CLI / library), whether it uses a database (which one),
   migrations, Docker, notebooks, a web frontend / static assets, and any protected data
   folder the DB rebuilds from.
2. **No spec yet** — ask a short Q&A, one compact set of questions:
   - What kind of project? (web API · data/ML pipeline · worker/service · CLI · library)
   - Database? Which one, and migrations (Alembic)?
   - Docker for local services?
   - Jupyter notebooks for exploration?
   - A web frontend / static assets?
   - Any data folder the database rebuilds from (should be write-protected)?

   If the user would rather write a proper spec first, point them at the `project-spec` skill.

## Step 2 — Decide the subset

Open `reference/structure.md` and select the rows whose "Include when" is true for this
project. That file is the single source of truth for what each part is and when it belongs.
Confirm the selected list with the user in a few lines before creating anything.

## Step 3 — Build the structure

Create the selected folders and starter files. For each code file, write a minimal,
runnable stub (a docstring and the obvious skeleton), not an empty file — enough that the
project imports and tests run. Always:
- `pyproject.toml` (uv, `src/` layout, Python ≥ 3.12), `README.md`, `.gitignore`, `tests/`
- `.env.example` with key **names** only (never values); an empty `.env` (git-ignored)
- `Makefile` with at least `test` and `run` targets

Never hand-write `uv.lock` — it comes from `uv sync`.

## Step 4 — Drop in the constants (every project)

1. **CLAUDE.md** — copy `templates/CLAUDE.md` to the project root. Fill the `What this is`
   and `Commands` placeholders from the spec. Leave the permanent rules exactly as they are.
2. **`.claude/settings.json`** — copy `templates/settings.json`, then append the per-project
   security blocks from `reference/structure.md` that apply (DB, Alembic, Docker, protected
   data folder). Name the real data folder — do not invent one.
3. **Reference diagram** — copy `assets/project-structure.svg` into the project's `docs/` so the
   base-structure diagram travels with the project (a `.png` is alongside it for quick previews).

## Step 5 — Finish

- `git init` if the folder is not already a repo. Do **not** commit (permanent git rule).
- Run `uv sync` and the test command; show the result.
- List what was created and what was intentionally left out (and why), in a few lines.
- Suggest the first commit with ready-to-run `git add` / `git commit` commands.

## Tone with the user

Plain English, concise, one step at a time. Explain each choice briefly. Challenge a
request to include something the project does not need.
