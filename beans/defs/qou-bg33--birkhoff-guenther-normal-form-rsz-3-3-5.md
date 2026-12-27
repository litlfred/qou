---
# qou-bg33
$schema: bean/1.0.0
title: 'Ramis, Sauloy and Zhang, Theorem 3.3.5: the isoformal classes with integral slopes form an affine space'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-27T15:50:00Z
updated_at: 2026-12-27T15:50:00Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim `arxiv-0903.0853v3#theorem:3.3.5`; site `MathlibExt/RSZIsoformalInterface.lean`.

- 2026-12-27. Plan. Work over a complete normed commutative ring with q invertible and |1/q| < 1. Solve one level (difference of two slopes) at a time: with d the level, the coefficients satisfy X_n = q^(-n) (A X_(n+d) + W_(n+d)) A^(-1) outside 0 <= n + d < d, and the iterated sum converges. This gives a unique normal form with entries in the span of z^m, mu_i <= m < mu_j, and so the dimension.


2026-12-27: Theorem 3.3.5 proved (`isoformal_affine`), over a complete normed commutative ring, all 34 modules compile, axioms propext, Classical.choice, Quot.sound. Saved in the project files under cited-results/rsz-3-3-5; repository checks next, then a card.


2026-12-27: all 16 ratchets, KG check and paper preflight pass on base f70490f3bc; card posted. The same branch links two claims already proved on main (cspaper#theorem:1, DeTurck and co-authors remark 1).

2026-12-27: Opened as PR 20877 (head 434ede1984), handed to the merge thread.

2026-12-27: PR 20877 merged into main at 17:13Z (head 434ede1984). The audit reports theorem 3.3.5 as proved.
