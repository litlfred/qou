---
# qou-hbf5
$schema: bean/1.0.0
title: 'McPhail-Snyder and Reshetikhin, Theorem 4.5: the holonomy braiding factors into four quantum dilogarithms'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-27T13:25:00Z
updated_at: 2026-12-27T14:20:00Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim `arxiv-2509.02354v2#theorem:4.5`.

- 2026-12-27. Proved in Lean over any commutative ring in which N and 1 - omega^j are units (`MathlibExt/HolonomyBraiding`): the R-matrix intertwines the automorphism of the Weyl algebra and is unique up to a scalar; both factorisations; the negative matrix is the inverse. Erratum: three prefactors at a negative crossing have the wrong sign in the source.
- Theorem 4.7 (holonomy Yang-Baxter equation) is not covered: its scalar rests on a determinant formula and on the complex Chern-Simons invariant of tangles, proved in arXiv papers of McPhail-Snyder. Up to a scalar it would follow from the uniqueness here.
- 2026-12-27. All checks passed on main 31356ddc73 (16 ratchets, preflight, KG, deletion guard). Saved as a patch in the project files; the owner card to open the pull request is posted.

## 2026-12-27T14:20:00Z claimed (thread "Drain swarm handover epics", epic owner for qou-swrm and qou-s028)

Epic owner per the owner's 2026-12-27 14:07Z instruction (one agent per epic). Lanes already live on this bean keep their work; this thread tracks it, closes it when done, and works what is left.
- 2026-12-27. Owner card tapped "Open it, merge when checks pass" (DR-3389). Pull request #20789, head 55027a95ba, handed to the merge steward.
- 2026-12-27. Pull request #20789 merged.
