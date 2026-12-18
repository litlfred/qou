---
# qou-9g1w
$schema: bean/1.0.0
title: 'Cite state.integrals.qseries.pdf at conj:stokes-dt-bps-bridge'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:37:38Z
updated_at: 2026-11-15T14:10:00Z
parent: qou-19m0
---

The block asserting the Stokes/DT state-integral bridge should cite the theorem that produces the q / q-tilde bilinear block structure it uses.

**From the source**
- Thm. 1.1 — The one-dimensional state integral I_{A,B}(b) equals a finite sum of products of a q-series and a q-tilde-series, obtained by residues from the factorized form of Phi_b, with generating series F_{A,B}(q,x).
  Use here: The theorem that licenses the bilinear block form Z = sum M B_sigma(q) B-tilde_{sigma'}(q-tilde) on which the 5_2 GK-bridge attack's 440 pre-registered entry comparisons and its block-row-selection successor are built; currently used with no citation for the factorization itself.
- Cor. 1.7 and Cor. 1.8 — Explicit q / q-tilde factorizations of the state-integral invariants of the 4_1 and 5_2 knots.
  Use here: The 4_1 and 5_2 block series the corpus's bilinear-bridge probes construct and compare against the Habiro-face targets; the corpus's gate for the 4_1 case currently cites the b=1 closed form of GK 1411.6062 instead.

Source: `library/stateintegralsqseries/state.integrals.qseries.pdf` — no `references.ts` entry yet
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/stateintegralsqseries/  ->  [garoufalidis2013]
  FROM STATE INTEGRALS TO q-SERIES

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [garoufalidis2013] as the citation key when you do it.

DONE 2026-11-15 on branch claude/exposition-cite-queue-2026-11-15 (thread "Polish the paper's exposition"). Citation added with a locator checked against the held library text; wording scoped to what the source proves.
