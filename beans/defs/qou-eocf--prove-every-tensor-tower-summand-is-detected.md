---
# qou-eocf
$schema: bean/1.0.0
title: 'Prove or refute that every tensor-tower summand is detected by a braid closure (conj:knot-eigenbasis-detection)'
status: completed
type: task
priority: normal
parent: qou-pcit
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T05:06:06Z
updated_at: 2026-12-22T13:35:00Z
---

Split from prop:knot-eigenbasis-complete item 2 on owner card 2026-12-11, verbatim: "Cite item 1, conj 2–3 (Recommended)". Claim: for every two-row λ there is β ∈ B_n with y_λ χ_λ(ρ_n(β)) ≠ 0 in tr_M(ρ_n(β)). Known for n = 2 only (two_strand_blocks_detected).

## Done when

Proved in Lean for all n (y_λ a nonzero quantum dimension and a braid with χ_λ ≠ 0), or refuted and the conjecture retired to fsh-guts with the owner's consent.

## 2026-12-22: closed, met on main
`prop:knot-eigenbasis-detection` was restated with a knotted closure and proved (`KnotClosureDetection.exists_odd_powers_ne_zero`, owner card 2026-12-15).
