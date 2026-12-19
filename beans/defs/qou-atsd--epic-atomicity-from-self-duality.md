---
# qou-atsd
$schema: bean/1.0.0
title: Atomicity from self-duality — derive TensorGenerationFree (rank-one) from the volume-form axiom + dim V=2
status: todo
type: feature
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-25T20:32:48Z
updated_at: 2026-12-19T13:10:00Z
parent: qou-rtxm
---

Replace the bare TensorGenerationFree premise (#4285) with a derivation: symplectic self-duality of V + dim V=2 => G <= Sp(V)=Sp2=SL2 => rank G <= dim V/2 = 1 => Subsingleton S. Plan: docs/workplans/2026-07-25-atomicity-from-self-duality-attack-plan.md. Children T0-T4.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-07-25 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.



Former title (before 2026-10-04, when this became a story under a programme epic): EPIC: atomicity from self-duality — derive TensorGenerationFree (rank-one) from the volume-form axiom + dim V=2


## Round 56 Progress (lane-e667)
- **PR:** https://github.com/litlfred/qou/pull/8241 (`f5d60a0cc755a36459696dc679eebd3728acc344`)
- **Module:** `QOU.Foundations.SymplecticAtomicityWenzlSemisimplicity` (`folio/quantum-observable-universe/lean/QOU/Foundations/SymplecticAtomicityWenzlSemisimplicity.lean`), wired into `QOU.lean`.
- **Theorems:** `symplecticForm2_bilinear`, `symplecticForm2_eq_det2_mul`, `sp2_iff_sl2`, `sp2_preserves_symplecticForm2` — proving non-vacuously over any `CommRing R` that `M^T J_2 M = det(M) J_2` and `Sp(2, R) = SL(2, R)` via genuine 2x2 matrix multiplication.
- **Status:** Kept at `in-progress` pending Merge Manager merge and full dependency verification.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
Not closed. TensorGenerationFree is still a class (Confinement/AtomicityRankOneOrderSeparation.lean:228); AtomicityFromSelfDuality.lean derives the rank-one half, but the premise has not been removed.

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.

## 2026-12-19 — premise removed from the atomicity conclusion (draft PR #15921)
Thread "Remove the TensorGenerationFree premise" (lead 7 of the 2026-12-19 ranking). New file `Confinement/AtomicityBridgeFromSelfDuality.lean`: under T6 (`SelfDualToSymplectic`) and T4 (`RankGroupEqRankLie`) only, `Subsingleton (Fin (rank G))` with no `TensorGenerationFree` and no chain axiom; the chain axiom on the free tower is derived; on the free tower total ⟺ rank ≤ 1; the bridge holds on the free tower by ι = id and does not by itself force rank one. lean-direct exit 0; axioms propext/choice/Quot.sound only. Remaining premises are T4 and T6 (irreducible per qou-atsd-t6), so this bean stays open. Awaiting owner approval in the thread before the draft goes ready.
