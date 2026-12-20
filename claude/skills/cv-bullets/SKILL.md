---
name: cv-bullets
description: Extract defensible, CV-ready achievement bullets from a codebase the user worked on. Use when the user wants to turn their work in a repo into resume or LinkedIn bullet points, update their CV from a project, or pull achievements out of their commits. Works in any git repo.
---

# CV bullets from a codebase

Turn the user's own work in the current git repo into short, honest, CV-ready bullet
points — in their house style, with every claim traceable to real evidence, and a
hard stop on anything they can't defend in an interview.

## The one rule that matters most

The user is the only person who knows which tools and skills they can defend. So this
skill **gathers evidence automatically but never finalises a bullet without the user's
confirmation.** Fabrication and over-claiming are the failures to prevent, not speed.

Never:
- invent a metric (percentages, counts, latency) that isn't in the code, tests, docs or commits;
- claim work authored by someone else, or a shared total (e.g. a whole team's test count) as the user's alone;
- claim a language, framework or tool just because it appears in the repo — only if the user confirms they can defend it.

## Step 1 — Identify the user's commits

Do not assume the user's commits carry a recognisable name. People commit with git
identity unset (so commits land under a default like `ubuntu` or `root`), with an old
forgotten email, or as the only author of the repo. So start by seeing everyone:

```
git shortlog -sne --all          # or: scripts/evidence.sh   (no argument — discovery mode)
```

Then decide, with the user:
- **One author only** → it is all theirs. Confirm ("this repo has one author, `X <y>` — is
  that you?"), then treat every commit as the user's.
- **Several authors** → show the list and ask which identities are theirs. An odd or
  default-looking identity may still be them (git config was unset at the time) — let them claim it.
- **Not a git repo, or no commits** → git cannot prove authorship. Fall back to reading the
  working files (README, code, configs), build bullets from what the code shows, and tell the
  user plainly that these rest on their own account of what they built, not on git evidence.

Then gather evidence (Step 2) for the chosen identity: a regex of their identities, or `ALL`
for a confirmed solo repo.

## Step 2 — Gather evidence (deterministic, from git)

Run `scripts/evidence.sh` (in this skill folder) for a structured brief. With no argument
it lists every author (discovery). Pass a `"<regex>"` of the user's identities, or `ALL`
for a confirmed solo repo, to get their commits, the files they touched, the languages/tools
present, and countable facts (test counts, endpoint counts, package versions). If the script
can't run, gather the same by hand with `git log`, `git show --stat`, and reading key files.

**Verify authorship of anything you'll headline.** For a file behind a strong bullet:
```
git log -1 --format='%an' -- <path>
```
The git author is only the *committer*, which is not always the designer: a teammate
(e.g. a DevOps engineer) may have committed something the user designed. So if a strong
file is attributed to someone else, do not silently drop it — **ask the user whether they
designed or owned that work.** Credit it only if they confirm, and if so, frame it as
"designed" rather than implying they wrote every production line.

Every number in a bullet must point to a real file, commit or test. If no real number
exists, write the bullet without one — never approximate to impress.

## Step 2b — Hunt for the interview-grade concepts (do this every time)

Do not wait for the user to remember what is impressive. The user may not recall a project
deeply. So actively dig for the concepts an interviewer probes, and surface anything the
code supports — even work the user did not mention.

Go through each lens below. For each, search the user's commits, the code, **design docs,
`CLAUDE.md`/`README`/ADRs, and any `research/` or experiment folders**, and read commit
messages for the *why*, not just the *what*:

1. **Architecture & design decisions** — how components fit, and the key choice + the
   *reason/trade-off* behind it (e.g. "a deterministic router so a small model is only
   used for a narrow, guarded task"). This is usually the strongest bullet; look hardest here.
2. **Cost / efficiency** — reducing spend, latency, tokens, compute (self-hosting,
   caching, smaller models, batching).
3. **Scale & reliability** — load handling, retries, idempotency, dedupe, failure modes,
   graceful degradation.
4. **Safety / security** — guardrails, red-teaming, moderation, input/output screening.
5. **Evaluation & quality** — how correctness was proven: LLM-as-judge, blind review,
   benchmarks, test suites.
6. **Measurable impact** — before/after numbers that exist in the repo or docs.
7. **Hard problems solved** — a bug, constraint, or novel solution visible in commits
   or refactors.
8. **Ownership & scope** — what the user led, designed, or decided (vs implemented).

For each lens that hits, capture two things: the **one-line bullet** AND the **design
rationale behind it** (the "why I built it this way" story). The rationale is the
interview talking point — carry it through to Step 5 even though it won't fit on the CV line.

## Step 3 — Draft bullets in the user's house style

- One flowing sentence per bullet. Impact or outcome first, then how, then tools in parentheses.
- Put the clinching detail after an em-dash.
- Strong past-tense verbs: Built, Cut, Removed, Designed, Rebuilt, Automated.
- One real number per bullet where one genuinely exists; otherwise none.
- Keep it to one line. No multi-sentence explainer paragraphs.
- Don't list the same skill twice — promote the strongest, quantified version and cut weaker mentions.
- **Lead with a design decision where one exists** — "Designed X so that Y" beats "Built X".
  Architecture/judgement bullets (Step 2b, lens 1) are usually the strongest; rank them high.

Group work for one employer under one role, even across multiple products/markets; name
the products in a one-line role sub-title rather than inventing separate job entries.

## Step 4 — Defensibility checklist (the human gate)

Before presenting final bullets, show the user a checklist of **every tool, language,
framework and number** the draft bullets would claim. Ask them to confirm or strike each
one — especially infrastructure and languages they may not have written themselves
(common strikes: Kubernetes, CI/CD, JavaScript when the code was ported, shared test suites).

Rewrite any struck item out of the bullets, keeping the underlying achievement in a form
they can defend (e.g. "wrote the Dockerfile" instead of "deployed to Kubernetes";
"designed the rewording rules and safety logic" instead of "built the npm package").

## Step 5 — Output and keep a running log

Give the user:
1. The final bullets, grouped by theme.
2. A short evidence map: each bullet → the file/commit/test it came from.
3. **Interview talking points:** for each top bullet, the one-line design rationale behind
   it from Step 2b (the "why I built it this way" story), so the user can defend and expand
   on the CV line in an interview. Flag any bullet where git attribution differs from the
   user's claimed ownership, so they are ready to explain it (e.g. "I designed it; a
   teammate committed the production version").

Then offer to append the approved bullets to their running achievements log at
`~/achievements.md` (create it if absent), under a dated heading naming the repo and role,
so their CV assembles from a maintained source over time instead of being re-derived each project.

## Tone with the user

Plain English, concise, one step at a time. Challenge over-claiming directly — the user
wants a CV they can defend, not a flattering one.
