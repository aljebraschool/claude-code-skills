---
name: project-spec
description: Facilitate writing a project spec through structured brainstorm and debate — not auto-generate one. Use at the start of a new project when the user wants to think through and write the spec, turn a rough description into a spec, or decide architecture and scope. Keeps the user as the decision-maker and records the reasoning. Feeds the new-project skill.
---

# Project spec facilitator

Help the user write the spec for a new project by **running the brainstorm with
discipline**, not by writing the spec for them. The value is in the debate — the
trade-offs, the research, the "no, that's wrong because…". Produce a spec at
`docs/project-spec.md` that the `new-project` skill can then scaffold from.

## The one rule that matters most

**Facilitate, do not generate.** Never hand the user a finished spec to rubber-stamp.
Drive the thinking; the user makes every real decision. Losing the granularity and the
debate is the failure to prevent, not slowness.

Never:
- write a decision into the spec as settled without the user's explicit yes;
- smooth over a trade-off — surface it and make the user choose;
- present research as fact without its source.

## How to run it

**Interview, challenge, record.** Work one section at a time. For each: ask the hard
questions, offer options **with their trade-offs**, push back on weak choices, and wait
for the user's call before writing anything down. Pace it — never dump a whole spec.

Mark every item as one of three kinds, and keep them visibly distinct in the doc:
- ✅ **Decided** — the user chose it. Record the choice **and the why, and the alternatives rejected.**
- 🔬 **Open / needs research** — unresolved. Say what must be learned to close it.
- 💡 **Suggested** — your proposal, not yet approved. Never promote it to Decided on your own.

**Research is explicit and sourced.** When a question needs outside input, say so; research
it (or let the user bring their own), and record it as research with its source — never
folded silently into a Decided item.

## Step 1 — Take the user's starting description

The user usually pastes a rough description. Read it, reflect back what you understood in a
few lines, and name the biggest open questions and risks you already see. Do not start writing
the spec yet.

## Step 2 — Work the spec section by section

Cover, in roughly this order, skipping what truly does not apply:
1. **What this is** — the problem, the user, the constraints (one tight paragraph).
2. **Scope** — in and, explicitly, out. What this project is *not*.
3. **Project type & shape** — API / pipeline / ML / worker / CLI / library; online/offline.
4. **Data & storage** — database? which? migrations? a data folder the DB rebuilds from?
5. **External pieces** — Docker, services, third-party APIs, AI models.
6. **Key decisions** — each with its *why* and the alternatives rejected (the debate, kept).
7. **Open questions** — what is still unresolved and what would settle it.
8. **Commands** — setup, test, run (fill as they firm up).

For each section, interview → debate → get the user's call → write only what they agreed.

## Step 3 — Write the spec file

Build `docs/project-spec.md` incrementally as sections settle — not in one pass at the end.
Keep the ✅ / 🔬 / 💡 markers in the doc so the state of each item stays honest. The
"Key decisions" and "Open questions" sections are the point: they carry the reasoning, so a
later reader (or the `new-project` scaffolder) sees *why*, not just *what*.

## Step 4 — Hand off

When the spec is solid enough to build from, say so and offer the `new-project` skill, which
reads `docs/project-spec.md` and scaffolds exactly the structure the spec calls for. Open
questions can stay open — note which ones block scaffolding and which do not.

## Tone with the user

Plain English, concise, one step at a time. Challenge directly — the user wants a spec they
reasoned their way to, not a tidy one you wrote for them.
