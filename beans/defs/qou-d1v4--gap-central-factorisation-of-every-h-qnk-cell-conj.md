---
# qou-d1v4
$schema: bean/1.0.0
title: 'GAP: central factorisation of every H_q^(n,K) cell (conj:joint-galois-braid-action)'
status: completed
type: task
priority: normal
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:44Z
updated_at: 2026-12-27T22:35:20Z
parent: qou-uisz
---

prop:joint-galois-braid-discharged is now proved only for cells admitting alpha = e_lambda g(z_K) with g scalar on blocks and braid action by conjugation. Prove the factorisation for every cell (or find a counterexample), and fix which braid action the conjecture means (conjugation vs left multiplication). b1-current-status table now lists the general case as conjectural.

From the narrative-proof owner-items pass, 2026-11-29.



## 2026-12-27 20:45Z claimed
Claimed by 'Prove Bloch group and Borel regulator results' (session_01Qmmkt9PdEQ9PEGgumienYD).

2026-12-27: resolved by counterexample and theorem. The factorisation fails on every cell of dimension two or more; `thm:joint-galois-braid-cells` gives the exact law for both braid actions over a commutative ring. PR #21028, issue #21027. Close when it merges.

2026-12-27: PR #21028 merged (7b2fa41249). Done.



## 2026-12-27 22:35Z: litlfred/qou#21028 merged
The central factorisation fails on every cell of dimension two or more. thm:joint-galois-braid-cells gives the exact law for conjugation and for left multiplication, over a commutative ring in which the Hecke algebra splits. The b₁ status table is updated. The false conjecture and the conditional proposition are in fsh-guts.
