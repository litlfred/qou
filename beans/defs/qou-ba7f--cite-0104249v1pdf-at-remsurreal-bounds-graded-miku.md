---
# qou-ba7f
$schema: bean/1.0.0
title: 'Cite 0104249v1.pdf at rem:surreal-bounds-graded-mikusinski'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T16:12:33Z
updated_at: 2026-11-15T14:10:00Z
parent: qou-19m0
---

rem:surreal-bounds-graded-mikusinski names 'Apery-style irrationality questions' with only Zagier 1986 attached; Zudilin 2001 (with Rivoal) is the current state of that programme.

**From the source**
- Thm 4 — For every odd a >= 3, delta(a) > 0.395 log a, where delta(a) = dim_Q span{1, zeta(3), zeta(5), ..., zeta(a)}.
  Use here: Makes concrete what 'Apery-style irrationality questions' currently means quantitatively, so rem:surreal-bounds-graded-mikusinski's depth-3 prediction is stated against the real state of the art rather than against Apery 1978 alone. Purely a citation upgrade; it does not test the surreal-bound prediction.

Source: `library/arxiv-math-0104249v1/0104249v1.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-math-0104249v1/  ->  [zudilin2001]
  Irrationality of values of the zeta-function

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [zudilin2001] as the citation key when you do it.

DONE 2026-11-15 on branch claude/exposition-cite-queue-2026-11-15 (thread "Polish the paper's exposition"). Citation added with a locator checked against the held library text; wording scoped to what the source proves.
