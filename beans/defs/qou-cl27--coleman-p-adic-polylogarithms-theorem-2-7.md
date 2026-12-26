---
# qou-cl27
$schema: bean/1.0.0
title: 'Besser-de Jeu Theorem 2.7 (Coleman): existence and uniqueness of the p-adic polylogarithms on P1(C_p) minus 1 and infinity'
status: in-progress
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-26T21:25:00Z
updated_at: 2026-12-26T21:25:00Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id
`s0025-5718-07-02027-3#theorem:2.7`. Builds on the unmerged branch of qou-bs21.

Plan: rigid functions as convergent power series (composition, primitives); Li_n^(p) as a power series in 1/(1-z) of
radius p^(1/(p-1)) by recursion, its value at z = 0 from the Mahler expansion of x^(-n) on Z_p^x; constants on residue discs from
h - p^(-n) h(z^p) = f; near 1 the form -log(1-z) log(z)^(n-1)/(n-1)! + rigid, near infinity the inversion formula;
independence of log from Laurent series by averaging over roots of unity. No scored value uses it.

## Done when

- [ ] Existence
- [ ] Uniqueness, and Li_n^(p) independent of the branch
- [ ] C_p as the stated case
- [ ] No sorry, standard axioms only, ratchets clean, merged
