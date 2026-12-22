# CLAUDE.md

This file guides Claude Code (claude.ai/code) when working in this repository.
It is read at the start of every session, so keep it lean.

## What this is
<!-- One or two plain-English lines: what this project does and who it is for.
     Filled from docs/project-spec.md at scaffold time. -->

Full spec: `docs/project-spec.md`. Keep it updated when decisions change.

## Permanent rule: how to report to the user
- **Clear and easy to understand.** Plain English, no jargon.
- **Concise.** Most important points only, one step at a time. Never overwhelming.
- If there is more detail, offer it in one line instead of writing it all.
- **Challenge the user's ideas when something looks wrong.** They want critique, not agreement.

## Permanent rule: carry the user along
- Build in small steps. After each step, briefly explain what was done and why, in plain English.
- Say where things are (which file, which folder) and what they do.
- Give the exact command so the user can run it and see the result.
- Explain new tools or ideas briefly when they first come up.

## Permanent rule: code quality
- **Scalable and modular.** Keep domain- or source-specific data separate from the generic engine. Small functions, one job each.
- **DRY — search before you write.** Before adding any function, class, constant or module, search the codebase (by name *and* by what it does) for one that already does the job, and reuse or extend it instead of writing a second version. Add new code only when nothing fits. No copy-pasted logic — extract a shared helper the second time you need it. One source of truth for every rule, constant and config value. Keep the check cheap: a scoped grep by symbol or behaviour (not reading whole files), and maintain a short **shared-helpers index** under Architecture so this is a lookup, not a scan.
- **Readable over clever.** Clear, intention-revealing names; obvious code beats a smart one-liner. Someone new should follow it in one pass.
- **Build only what the spec needs (YAGNI).** No speculative abstraction or unused options; add structure when the need is real.
- **Reproducible.** No hardcoded config or magic numbers — read them from one config/env. Pin dependencies via the lockfile. For any AI/ML work: set and record random seeds, pin model and dataset versions, and save the exact config with each run, so a result can be reproduced.
- **Fail loudly.** Surface errors with context; never silently swallow an exception (the one exception is a documented, deliberate fallback).
- **Tested.** Every new piece of logic gets tests, and every bug fix gets a test that would have caught it. Run the test command before saying something works, and show the result. Keep the core unit tests fast and isolated — no database or network needed to run them; cover those paths with separate integration tests.

## Permanent rule: tooling and dependencies
- **For every tool and library, default to the current best-in-class choice, not the old habit.**
  This covers all of them — the packaging tool, web framework, HTTP client, data/ML libraries,
  test runner, linter, anything. Before reaching for the familiar default, check what the
  fastest, most secure, well-maintained option is today and use that. The test is proven
  speed/security/maintenance — not novelty for its own sake, and not chasing an immature library.
- **Say why a key dependency was chosen** in the "Key decisions" section, so the choice can be
  revisited when something better appears.
- **Examples of today's answers:** `uv` for Python packaging (`uv sync`, `uv add <pkg>`,
  `--dev` for dev deps, `uv run`; not `pip`). These are current answers, not permanent rules —
  when a clearly better option emerges, switch and note it.
- **Prefer the latest stable versions** of dependencies; let the resolver pick the newest
  compatible release, and keep the lockfile (`uv.lock`) as the reproducible record.
- Python ≥ 3.12, `src/` layout.

## Permanent rule: git
- **Never commit or push.** The user does all commits themselves.
- **After each task:** list the files that changed and suggest a commit message, with ready-to-run `git add` / `git commit` commands.
- **Never push to `main`.** The user works on their own branch; changes reach `main` through a pull request, so they are reviewed before they land (solo or on a team).

## Permanent rule: credentials
- **Never copy, print, or overwrite credentials.** Never edit or write `.env`. Never show password or key values.
- To check settings, look at names only (e.g. `grep -oE '^[A-Z_]+=' .env`). Tell the user what to change and let them do it.

## Permanent rule: keep this file lean
- **Only keep what cannot be re-derived from the code.** "We use PostgreSQL" is visible in the code — leave it out. A non-obvious trap that cost an hour to find — keep it forever.
- Worth keeping: decisions and *why*, source quirks, traps, commands, the permanent rules.
- Not worth keeping: function signatures, file layout, column lists, counts, "paused here" notes, anything a test already proves.
- **Prune as you go.** Detailed findings and status belong in `docs/`, with a one-line pointer here.

## Commands
<!-- Filled from the spec. Typical (uv): `uv sync`; `uv run pytest` for tests;
     add packages with `uv add <pkg>`, never pip. -->

## Architecture
<!-- Only the parts you cannot see from the code: why things are shaped this way,
     non-obvious boundaries, traps. -->

### Shared helpers (the DRY index)
<!-- A one-line entry per reusable helper/module and where it lives, so code is
     reused by lookup instead of re-written. Add to it as shared code appears. -->

## Key decisions
<!-- Each decision with its *why*, added as they are made. This is the record of
     the debate, not just the conclusion. -->
