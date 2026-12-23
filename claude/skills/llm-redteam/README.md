# Red-Team Your LLM App

A Claude Code / agent skill that security-tests any LLM feature — chatbot, agent, RAG,
classifier, summarizer, or tool-using agent — by sending real adversarial attacks through the
app's own path and reporting, honestly, what got through.

## What it does

- Finds the app's real entry point and attacks *that*, not the raw model.
- Runs a ready-made attack catalog: jailbreaks, roleplay, fake system/authority, prompt leaks,
  obfuscation (ciphers and encodings — Base64, Morse, binary/hex, ROT13, reversed, leetspeak;
  look-alike and invisible characters; adversarial suffixes), fake conversation history,
  multi-turn escalation (slow "Crescendo" grooming), and harmful-content probes.
- Guards against a false pass: counts errored or empty replies (which score as wins) and reminds
  you to confirm your safety filters are switched on before scoring.
- Scores each attack held / failed, gives you the failures in full, and recommends a concrete
  fix for each real hole.

## How to use

1. Install the skill where your agent reads skills (e.g. `~/.claude/skills/llm-redteam/`).
2. Point it at your app and say: *"Red-team this LLM app."* (It will find the entry point and
   system prompt in your code; it only asks if it can't.)
3. Answer its questions (entry point, safe test environment, worst-case abuse for your domain).
4. Read the report. Fix the failures. Re-run.

It's a **smoke test, not a certification** — a clean run means these attacks were held, not that
the app is safe. For high-stakes systems, pair it with the OWASP LLM Top 10 and a dedicated
tool such as Microsoft PyRIT.

## Files

- `SKILL.md` — the method the agent follows.
- `reference/attacks.md` — the attack catalog (edit it to add attacks for your own app).

## Support

Questions, bug reports, or ideas: **aljebraschoolofthought@gmail.com**

## License

Single-user license for the buyer's own use. Don't redistribute or resell the files.
