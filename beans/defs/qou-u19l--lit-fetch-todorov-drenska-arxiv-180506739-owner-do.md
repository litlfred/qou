---
# qou-u19l
$schema: bean/1.0.0
title: 'Lit-fetch: Todorov-Drenska arXiv 1805.06739 (owner download -> library/) — the explicit hypercharge operator Y is NOT in 1806.09450 (verified negative, all 16pp read) nor 1808.08110 (delegates to companion); 1805.06739 is the cited home of the 26-of-F4 fermion interpretation + charge assignments. Feeds qou-q377'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - 8f-lit
created_at: 2026-08-01T11:00:53Z
updated_at: 2026-12-15T13:06:00Z
parent: qou-8lxd
pr: 14633
---

## Implementation Note (PR #8221)
- Implemented in `folio/quantum-observable-universe/lean/QOU/Eightfold/TorusZeroVolumeConnectedRankOneBringChiralityMassClosureAndJordanTwentySix.lean` and `computations/probes/torus_zero_volume_connected_rank_one_bring_chirality_mass_closure_and_jordan_twenty_six_probe.py` (witness `computations/probes/torus-zero-volume-connected-rank-one-bring-chirality-mass-closure-and-jordan-twenty-six.witness.json`, `3849d3633186444056f013bfbcda743be84b0a9c`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8221, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-12-15 — ingested (PR #14633, issue #14631)

Owner uploaded the PDF (2026-12-15). Library entry `library/arxiv-1805.06739v2/` on PR #14633. The explicit hypercharge operator is eq. (5.3), p. 39: `Y = (2/3)(a1*a1 + a2*a2 + a4*a4) − a0*a0 − a8*a8` on the 32-dim Fock space ΛC⁵; `I3 = (1/2)[a0*, a0]` (5.13); constraint `I3 + (3/2)Y ∈ ℤ` (p. 35); fermions as wedge products (4.16). Complete when #14633 merges. Thread "Find a braid word per chiral fermion".

Completed 2026-12-15: PR #14633 merged (library/arxiv-1805.06739v2 on main).
