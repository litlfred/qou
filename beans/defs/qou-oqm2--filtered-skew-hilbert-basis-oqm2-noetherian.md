---
# qou-oqm2
$schema: bean/1.0.0
title: 'Filtered skew Hilbert basis theorem (leading-term shifts) + O_q(M_2) left and right Noetherian'
status: in-progress
type: task
parent: qou-rtxm
priority: normal
created_at: 2026-12-25T14:10:00Z
updated_at: 2026-12-25T14:10:00Z
---

Claimed 2026-12-25 by thread "Prove the quantum plane is Noetherian" (branch claude/filtered-skew-hilbert-2026-12-25).

1. MathlibExt/SkewMonomialNoetherian.lean: weaken the shift hypothesis to leading terms. Generators act as x_i * b_m = unit * b_{m+e_i} + terms strictly below m+e_i (monomial order). The same leading-coefficient proof gives left/right Noetherian. Old theorems stay as corollaries.
2. O_q(M_2) = R<a,b,c,d>/(FRT relations), any CommRing, q a unit: PBW basis a^i b^j c^k d^l, then left and right Noetherian.
Feeds qou-7l5v (O_q(SL3)): once its PBW basis lands, the filtered theorem gives Noetherian. Math PR needs Carl's card.

## 2026-12-25 progress

Done on branch `claude/filtered-skew-hilbert-2026-12-25` (head 1ac415a3da), sorry-free, axioms propext/Classical.choice/Quot.sound only:
- `MathlibExt/SkewMonomialNoetherian.lean`: `isNoetherianRing_of_basis_leading` / `_op_` (leading-term shifts); the exact-shift theorems are corollaries, signatures unchanged; dependents rebuild clean.
- `MathlibExt/QuantumMatrixTwoNoetherian.lean`: PBW basis `dˡcᵏbʲaⁱ` of O_q(M₂) (any comm ring, unit q), `isNoetherianRing` (lex, a-degree dominates), `isNoetherianRing_op` (anti-automorphism a ↔ d).
PR waits on the owner's card (math PR). Next lead: O_q(M_n) / O_q(SL₃) PBW for qou-7l5v via the same filtered theorem.

## 2026-12-25 later: all n

Head 9e948fca5f. New: `isNoetherianRing_of_span_leading` (spanning family, no independence); `MathlibExt/GAlgebraNoetherian.lean` (G-algebras / solvable type are left Noetherian; ordered monomials span); `MathlibExt/QuantumMatrixNoetherian.lean` (O_q(Mₙ) and O_q(SLₙ) left and right Noetherian, every n); `MathlibExt/QuantumSLTwoNoetherian.lean`. This also settles the Noetherian half of qou-7l5v (O_q(SL₃)); the PBW *basis* (independence) for n ≥ 3 is still open there.
