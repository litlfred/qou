---
# qou-zavw
$schema: bean/1.0.0
title: Settle star^2 on Omega^k(A) for the categorical Hodge star
status: completed
type: task
priority: normal
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:50Z
updated_at: 2026-12-27T21:27:50Z
parent: qou-uisz
---

prop:categorical-hodge-star-exists no longer claims star^2 = id (classical value (-1)^{k(n-k)}). def:categorical-hodge-star, rem:categorical-hodge-star-remark and vertex-algebra-relations still assert star^2 = id, and self-duality of instantons uses it. Compute star o star from the defining identity alpha ^ star beta = int(alpha* beta) vol, fix the sign, and propagate; also justify non-degeneracy of the wedge pairing Omega^k x Omega^{n-k} -> Omega^n.

From the narrative-proof owner-items pass, 2026-11-29.



## 2026-12-27 19:33Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations' (session_01Qmmkt6dpvByZmfxNxuzADw).



# qou-zavw: note for 2026-12-27

Status: in progress. A card is posted asking to correct the three blocks. The draft is in /mnt/project-files/hodge-square/.

Proved in Lean (`QuantumHodgeSquare.lean`, over a commutative ring):
- On the quantum exterior algebra with a diagonal metric, star^2 x_I = g_I g_{I^c} (-q)^{-k(n-k)} x_I.
- At q = 1 this is (-1)^{k(n-k)}.
- The wedge pairing is non-degenerate, and the star is unique.
- With the unit metric on the 2-forms of four generators, star^2 = q^-4, so self-duality needs a metric condition.

Once the card is approved, the PR fixes def:categorical-hodge-star, rem:categorical-hodge-star-remark and the vertex-algebra catalogue (C-3, C-7). Close the bean when that PR merges.

## 2026-12-27 21:28Z: litlfred/qou#20993 merged
Closed.
