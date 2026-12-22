# Pre-Push Test Gate

A Claude Code / agent skill that stops broken code from leaving your machine. Before any push it
runs your **full** test suite, reports the result honestly, and refuses to green-light the push
when it's red. Works in any language — it auto-detects your test command.

## What it does

- Finds your project's own test command (`make test`, `npm`/`pnpm`/`yarn test`, `pytest` /
  `uv run pytest`, `go test ./...`, `cargo test`, or a command you set).
- Runs the whole suite and shows the real output.
- **Blocks the push** if anything fails — or was skipped or couldn't run. No false green lights.
- Optionally installs a git **pre-push hook** so the gate runs automatically on every push.

## How to use

1. Install the skill where your agent reads skills (e.g. `~/.claude/skills/test-gate/`).
2. In your repo, say: *"Gate my push"* or *"run the tests before I push."*
3. It detects the command, runs the suite, and either hands you the push command or shows you
   what failed.

### Automatic hook (set and forget)

```
cp scripts/pre-push .git/hooks/pre-push && chmod +x .git/hooks/pre-push
```

Now `git push` runs your tests first and refuses if they fail.

- **Override the command** for a repo: `echo 'TEST_CMD="make test"' > .testgate`
- **Emergency bypass:** `git push --no-verify`
- A git hook is **local to each clone** — for the whole team, also wire the same command into CI.

## Files

- `SKILL.md` — the method the agent follows.
- `scripts/pre-push` — the installable git pre-push hook.

## Support

Questions, bug reports, or ideas: **aljebraschoolofthought@gmail.com**

## License

Single-user license for the buyer's own use. Don't redistribute or resell the files.
