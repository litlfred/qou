---
# qou-dy2e
$schema: bean/1.0.0
title: 'Cite 1301.4504v4.pdf at rem:information-paradox-incompleteness'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:36:06Z
updated_at: 2026-11-15T14:10:00Z
parent: qou-19m0
---

rem:information-paradox-incompleteness cites only hawking1975, bekenstein1973, goedel1931 while claiming a computational-inaccessibility reading of the paradox.

**From the source**
- Sect. 3.4 (Two Counting Arguments) — A counting bound showing that decoding the relevant degrees of freedom out of the Hawking radiation requires a time exponential in the entropy, so for a wide class of black holes the experiment cannot be performed.
  Use here: External, physics-side precedent for the corpus's claim that degree-0 truth behind the horizon is unreachable by any finite computation from outside while degree-1 witnesses leak; lets rem:information-paradox-incompleteness state its position against the literature instead of alongside it.

Source: `library/arxiv-1301.4504v4/1301.4504v4.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-1301.4504v4/  ->  [arxiv-1301.4504v4]
  Quantum Computation vs. Firewalls

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [arxiv-1301.4504v4] as the citation key when you do it.

DONE 2026-11-15 on branch claude/exposition-cite-queue-2026-11-15 (thread "Polish the paper's exposition"). Citation added with a locator checked against the held library text; wording scoped to what the source proves.
