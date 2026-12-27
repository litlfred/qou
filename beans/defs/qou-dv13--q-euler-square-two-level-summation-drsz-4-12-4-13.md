---
# qou-dv13
$schema: bean/1.0.0
title: 'Di Vizio, Ramis, Sauloy and Zhang, Remark 4.12 and Theorem 4.13: the square of the q-Euler series'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-27T15:10:00Z
updated_at: 2026-12-27T15:10:00Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claims `equations-aux-q-differences#remark:4.12`, `#theorem:4.13`.

- 2026-12-27. Plan. With p = q^(1/2) and g(x) = (1 + x)/(1 - x), the q-Borel transform of the square is the sum of q^(-n^2) x^(2n) g(q^(-n) x). A Laplace transform L with base p maps it to L g(x) / (1 - x^2/p), which continues beyond the disc of convergence. The second one gives the sum, and both factors of the operator follow from x s L = L x, where s is the shift by p.
- 2026-12-27. Both claims are proved in Lean on scratch files, axioms propext, Classical.choice, Quot.sound only. Next: one-theorem modules and the repository checks. Erratum found: (4.11.5) lacks a factor 2, because the residue of the transform at q^m is -2 q^(m^2+m).


2026-12-27: the ratchets first found one local `classical` and four infinite sums with no rate; repaired (`phi_convergesTo`, `realTheta_convergesTo`, `integral_inv_theta`). All 16 ratchets, KG check, preflight pass on base d569c86276. Card posted to litlfred.

2026-12-27: Opened as PR 20873 (head 7ec70f9341), handed to the merge thread.

2026-12-27: PR 20873 merged into main at 17:13Z (head 7ec70f9341). The audit reports remark 4.12 and theorem 4.13 as proved.
