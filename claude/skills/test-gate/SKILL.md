---
name: test-gate
description: Run the whole test suite before a push and refuse to ship when it is red. Use when the user wants a pre-push test gate, wants to stop pushing broken code, asks to run tests before pushing or committing, or wants a git hook that blocks a push when tests fail. Works in any language — auto-detects the test command.
---

# Pre-push test gate

Stop broken code from leaving the machine. Before any push, run the project's **full** test
suite, report the result honestly, and **do not green-light the push unless it passes**.

## The one rule that matters most

**Never tell the user "ready to push" while tests are failing, skipped, or unrun.** A gate that
quietly waves red code through is worse than no gate — it manufactures false confidence. If the
suite fails, say so plainly and block. If it couldn't run at all, that is also a block, not a pass.

## Step 1 — Detect the test command

Use the project's own command — don't invent one. Detect in this order:

1. A repo override: a `.testgate` file containing `TEST_CMD="..."`.
2. `Makefile` with a `test:` target → `make test`.
3. `package.json` with a `"test"` script → `pnpm test` / `yarn test` / `npm test` (by lockfile).
4. Python (`pyproject.toml`, `pytest.ini`, or a `tests/` dir) → `uv run pytest` if `uv.lock` exists, else `pytest`.
5. `go.mod` → `go test ./...`.  `Cargo.toml` → `cargo test`.
6. Nothing detected → **ask the user** for the command; don't guess and don't pass by default.

`scripts/pre-push` already encodes this detection.

## Step 2 — Run the full suite

Run the whole suite from a clean state, not a hand-picked subset — a push ships everything, so
the gate tests everything. Show the real output. Don't summarize a run you didn't actually do.

## Step 3 — Report honestly

- Passed: say so, with the pass count if the runner gives one.
- Failed: show the failing tests and their output in full. Never round a failure away.
- **Skipped or couldn't run** (missing deps, no DB, import error): report it as a *non-pass*.
  The user decides whether that's acceptable — you don't decide it silently for them.

## Step 4 — Gate the push

- **Green** → give the ready-to-run push command.
- **Red** → do **not** push and do **not** suggest pushing. List what failed, and offer to fix it.
  If the user insists on pushing anyway, the bypass is theirs to type (`git push --no-verify`);
  you don't type it for them.

## Step 5 — Offer the automatic hook (optional)

Offer to install `scripts/pre-push` as the repo's git pre-push hook so the gate runs for every
push without anyone remembering:

```
cp scripts/pre-push .git/hooks/pre-push && chmod +x .git/hooks/pre-push
```

Explain two things when you install it:
- A git hook is **local to this clone** — it isn't shared by `git clone`. For the whole team,
  wire the same command into CI as well (one line in the CI config), so the server enforces it too.
- The emergency bypass is `git push --no-verify`. It exists on purpose; just don't make it a habit.

## Tone with the user

Plain English, concise. Be the honest gate: report red bluntly, never dress up a failing or
skipped run as a pass. The point is code that works, not a green light.
