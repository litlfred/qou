---
# qou-tx5g
$schema: bean/1.0.0
title: 'Formalise the exponential- and Kummer-sequence identifications of thm:qu-to-qou items 2–3 in Lean'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T21:30:00Z
updated_at: 2026-12-22T22:27:00Z
parent: qou-rtxm
---

thm:qu-to-qou (folio/quantum-observable-universe/lifting-and-descent/qu-to-qou.ts) has lean.ref QOU.LiftingDescent.QuToQou.qu_to_qou_items, which proves item 1, the arithmetic of item 3 (χ ∈ nℤ ⇔ χ = 0 in ℤ/n ⇔ n ∣ χ; finitely many n for χ ≠ 0) and the lifting criterion (item 5, exists_lift_iff). Not formalised, proved in the narrative prf:qu-to-qou only: (a) the obstruction to lifting a U(1)-torsor along ℤ → ℝ → U(1) is the connecting map δ = c₁, and H¹(S, U(1)) ≅ H²(S, ℤ) since the sheaf of smooth real functions is fine; (b) H²(S, μₙ) ≅ ℤ/n, the cokernel of multiplication by n, from the Kummer sequence on a closed surface. Owner card 2026-12-11 ("Split: prove, cite, remark"). If formalisation stays out of reach, the alternative is a citation (provedIn) of a textbook statement of these facts in a separate lemma block.

## Done when

Either Lean derives (a) and (b) (sheaf cohomology of a smooth surface, connecting maps) and qu_to_qou_items gains them, or each is split into a cited lemma with provedIn and its own Lean bean.

## 2026-12-22T15:11:57Z (thread "Work the backlog, lane 3 of 3 (evening)", https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

Claimed (round 5, lane R5-N2).

## 2026-12-22T15:58:04Z (thread "Work the backlog, lane 3 of 3 (evening)", https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

Done on a local branch: QU-to-QOU items 1, 2, 3 and 5 as one theorem, QOU.LiftingDescent.QuToQou.qu_to_qou (exponential sequence on paracompact Hausdorff spaces; Ȟ²(S; μₙ) ≅ ℤ/n and obstruction e mod n on closed oriented triangulated surfaces). Item 3 was false as stated (Hopf bundle: e = ±1, χ = 2, n = 2); the corrected criterion is n ∣ e. Waiting for the owner's card to open the PR (not on main yet).

- 2026-12-22 (lane 3): in PR #17443 (owner card "Open the PR", DR-1894). Close after the merge.

- 2026-12-22T22:19:36Z: merged in PR #17443 (38b616907a). Closed by thread "Work the backlog, lane 3 of 3 (evening)".
