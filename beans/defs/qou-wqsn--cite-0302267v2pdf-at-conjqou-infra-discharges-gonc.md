---
# qou-wqsn
$schema: bean/1.0.0
title: 'Cite 0302267v2.pdf at conj:qou-infra-discharges-goncharov-zeta5'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T16:12:36Z
updated_at: 2026-11-15T14:10:00Z
parent: qou-19m0
---

The zeta_5 / mu_N depth-3 blocks presuppose the motivic pi_1 of P^1 \ {0, infinity, mu_N} constructed in §5.

**From the source**
- §5 (motivic pi_1 of P^1 \ {0, infinity, mu_N}); Introduction p. 2 — Construction of the motivic unipotent fundamental group of the projective line punctured at 0, infinity and the N-th roots of unity, with the structure of the motivic Galois action on it; for N = 1 this yields Terasoma's upper bound in Zagier's conjecture on the number of Q-independent weight-w multiple zeta values.
  Use here: The mu_N setting is exactly where conj:qou-infra-discharges-goncharov-zeta5 (F = Q(zeta_5), depth 3) and conj:bring-trilog-depth-3-witness (the four values Li_3(zeta_5^k), k = 1..4) live. Citing §5 gives those blocks the actual motivic framework their statements presuppose, and the N = 1 / Zagier-bound remark is the correct source for rem:transcendental-accounting's MZV-dimension bookkeeping (currently unattributed).

Source: `library/arxiv-math-0302267v2/0302267v2.pdf` — no `references.ts` entry yet
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-math-0302267v2/  ->  [deligne-goncharov2005]
  Groupes fondamentaux motiviques de Tate mixte

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [deligne-goncharov2005] as the citation key when you do it.

DONE 2026-11-15 on branch claude/exposition-cite-queue-2026-11-15 (thread "Polish the paper's exposition"). Citation added with a locator checked against the held library text; wording scoped to what the source proves.
