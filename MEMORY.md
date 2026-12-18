# MEMORY.md — read this first (coordinators, swarm managers, siblings)

**DO NOT USE CHAT-APP PROJECT MEMORY.** Owner rulings 2026-11-21, 2026-11-27 and 2026-12-06 (verbatim: *"No project memory. We're swarming across multiple agents. When you put it in project memory, it is hiding it from other agents."*). A fact kept there is invisible to every sibling. Store durable project knowledge here instead:

| what you learned | where it goes |
|---|---|
| An owner ruling or standing instruction | a dated row, verbatim words, in `docs/coordination/owner-rulings.md` |
| Work state, handoff, who owns what, open questions | the bean (`beans`, branch `cat/cat-harness/beans`); handoff bean `qou-ho13` (the QOU swarm work item, under the Swarm management milestone `qou-swrm`; `qou-cohd` is history); update it in the same PR or turn |
| A result, negative or positive | its PR + issue + audit doc under `docs/audits/`; a bean for any gap |
| A reusable lesson or trap | a KG skill / memory node (cat-harness `memory/`, `.claude/agent-memory/` for subagents) |
| A process rule for all agents | cat-harness `req:agent-workflow` (statement `no-project-memory`) or a skill |
| A pointer an arriving agent needs | this file (keep it short; it is an index, not a store) |

Rules: never delete from a KG without the owner's consent; `fsh-guts` is the recycle bin; every new result gets an issue and a PR; never rebaseline.

## Where things are
- Rulings ledger: `docs/coordination/owner-rulings.md` (standing rules migrated from project memory are in its last section).
- Handoff: bean `qou-ho13` under milestone `qou-swrm` (pushed at least every 30 min; `bun run cat swarm:liveness` reads staleness; `qou-cohd` is history); sibling sections `/mnt/project-files/handoff/section-*.md` (pulled into the bean every 15 min).
- Snapshot of the old chat-app memory (181 topics + index, copied verbatim 2026-12-06, originals not deleted): `docs/coordination/project-memory-migration/`. Treat as working notes; verify against PRs and beans.
- Why it happened and what fixed it: `docs/coordination/project-memory-migration/ROOT-CAUSE.md`.
- Check: `python3 scripts/check-no-project-memory.py`.
