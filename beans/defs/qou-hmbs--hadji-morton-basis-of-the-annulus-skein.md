---
# qou-hmbs
$schema: bean/1.0.0
title: 'Hadji–Morton: the basis Q_{λ,μ} of the Homfly skein of the annulus (arXiv math/0408078)'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-26T21:30:00Z
updated_at: 2026-12-26T21:30:00Z
parent: qou-nalu
---

Issue 20117. Lean had the row idempotents and Corollary 1.3 (qou-hdm3). This bean proves Theorems 3.1, 3.4 and 3.5 of the paper in the oriented Homfly skein category of `BraidKnotOctonion/OS`.

Held by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## State (2026-12-26)
Commit 53c2f33dc3148513463aad6d21fc9f7251418cb6 on the local branch `claude/annulus-basis-g0novz`; bundle `/mnt/project-files/milestone-drain-2026-12-22/round5/bundles/hadji-morton.bundle`. 28 new files, and `OS/MortonAnnulus.lean` changed (its theorem is unchanged). No `sorry`; the main theorems use propext, Classical.choice and Quot.sound only.
- `OS/HadjiMorton.lean`: `merE_A`, `merF_A` (Theorem 3.1).
- `OS/HadjiMortonGenerate.lean`: `adjoin_rows`; `OS/HadjiMortonBasis.lean`: `span_Q`, `hadji_morton_basis` (Theorem 3.4, over the ring of the paper).
- `OS/HadjiMortonProduct.lean`: `hadji_morton_product` (Theorem 3.5, every commutative ring), `annulus_polynomial` (Turaev, as the paper uses it).

## Done when
- [x] The results compile without `sorry` or new axioms.
- [ ] The checks pass.
- [ ] An agent other than the author reads the statements against the source and signs here.

## Left open
- Independence for specialised `s`, `v` (for example positive characteristic). It needs the base change of the skein category from the universal ring.
