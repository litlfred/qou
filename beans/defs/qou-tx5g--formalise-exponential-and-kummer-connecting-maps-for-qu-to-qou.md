---
# qou-tx5g
$schema: bean/1.0.0
title: 'Formalise the exponential- and Kummer-sequence identifications of thm:qu-to-qou items 2–3 in Lean'
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T21:30:00Z
updated_at: 2026-12-22T15:11:57Z
parent: qou-rtxm
---

thm:qu-to-qou (folio/quantum-observable-universe/lifting-and-descent/qu-to-qou.ts) has lean.ref QOU.LiftingDescent.QuToQou.qu_to_qou_items, which proves item 1, the arithmetic of item 3 (χ ∈ nℤ ⇔ χ = 0 in ℤ/n ⇔ n ∣ χ; finitely many n for χ ≠ 0) and the lifting criterion (item 5, exists_lift_iff). Not formalised, proved in the narrative prf:qu-to-qou only: (a) the obstruction to lifting a U(1)-torsor along ℤ → ℝ → U(1) is the connecting map δ = c₁, and H¹(S, U(1)) ≅ H²(S, ℤ) since the sheaf of smooth real functions is fine; (b) H²(S, μₙ) ≅ ℤ/n, the cokernel of multiplication by n, from the Kummer sequence on a closed surface. Owner card 2026-12-11 ("Split: prove, cite, remark"). If formalisation stays out of reach, the alternative is a citation (provedIn) of a textbook statement of these facts in a separate lemma block.

## Done when

Either Lean derives (a) and (b) (sheaf cohomology of a smooth surface, connecting maps) and qu_to_qou_items gains them, or each is split into a cited lemma with provedIn and its own Lean bean.

## 2026-12-22T15:11:57Z (thread "Work the backlog, lane 3 of 3 (evening)", https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

Claimed (round 5, lane R5-N2).
