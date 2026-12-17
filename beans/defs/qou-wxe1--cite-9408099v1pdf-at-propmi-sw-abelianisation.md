---
# qou-wxe1
$schema: bean/1.0.0
title: 'Cite 9408099v1.pdf at prop:mi-sw-abelianisation'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:36:36Z
updated_at: 2026-11-15T14:10:00Z
parent: qou-19m0
---

prop:mi-sw-abelianisation states the SW-period identity with an empty cites list; the existing seiberg1994 entry is itself cited nowhere in the corpus despite the machinery being used across two chapters. Fix the primary citation first.

**From the source**
- abstract + sec. 3-4 (exact moduli-space metric and BPS spectrum for SU(2) with matter) — For SU(2) N=2 gauge theory with matter hypermultiplets the exact quantum moduli space, its metric via the periods (a, a_D), and the exact stable massive spectrum are determined, with electric-magnetic duality manifest when conformal invariance is broken only by masses.
  Use here: The literature home of the lambda_SW / a_D period formalism that prop:mi-sw-abelianisation and prop:sw-period-residue-sum use without citation; the matter case is the one with branch points and a spectral curve, matching the corpus's colour spectral-curve setting.

Source: `library/arxiv-hep-th-9408099v1/9408099v1.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-hep-th-9408099v1/  ->  [seiberg-witten1994b]
  Monopoles, duality and chiral symmetry breaking in N=2 supersymmetric QCD

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [seiberg-witten1994b] as the citation key when you do it.

DONE 2026-11-15 on branch claude/exposition-cite-queue-2026-11-15 (thread "Polish the paper's exposition"). Citation added with a locator checked against the held library text; wording scoped to what the source proves.
