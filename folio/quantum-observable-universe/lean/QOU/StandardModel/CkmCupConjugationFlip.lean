/-
Copyright (c) 2027 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.CkmMirrorNullLine

/-!
# The up/down flip as the cup conjugation `H ↦ H̃`

The Standard Model writes the up-type Yukawa with `H̃ = iσ₂ H*`. On the rank-two fibre the
q-deformed `iσ₂` is the transcribed cup `E_s = (0, 1; -s, 0)`, read as a map. This file takes the flip
to be the negated cup `X = -E_s = (0, -1; s, 0)`, with the sign chosen so that the first up step is
positive (the orientation bit), and shows:

* `negCup_mirror`: `Xᵀ E_s X = -s · E_sᵀ`, so `X` carries the vacuum algebra onto its reversal with
  `μ = -s ≠ 0`;
* `negCup_gives_premise`: with positive Clebsches and coupling, `X` is an instance of
  `VacuumOrientationReversalPremise`. So the cup-conjugation reading implies the block's premise;
* `negCup_up_steps`: the up steps are `i s c^u φ_d`. Beyond the phase, the reading fixes the ratio of
  the up scale to the down scale to `s = q⁻¹`. The premise alone leaves that ratio free;
* `negCup_classical`: at `s = 1`, `X = (0, -1; 1, 0) = J`, i.e. `-iσ₂` read on the real plane.
-/

namespace QOU.StandardModel.CkmCupConjugationFlip

open QOU.StandardModel.ComplexSkewCayleyJarlskog
open QOU.StandardModel.CkmCyclicSelectionRuleTexture
open QOU.StandardModel.CkmMirrorNullLine

variable {S : Type*} [CommRing S]

/-- The negated cup, read as a map: `-E_s = (0, -1; s, 0)`. -/
def negCup (s : S) : PlaneEndo S := ⟨0, -1, s, 0⟩

/-- **The cup conjugation reverses the vacuum algebra**, with `μ = -s`. -/
theorem negCup_mirror (s : S) :
    PlaneEndo.pullback (negCup s) (PlaneEndo.vacuumE s) =
      PlaneEndo.smul (-s) (PlaneEndo.transpose (PlaneEndo.vacuumE s)) := by
  ext <;> simp [PlaneEndo.pullback, PlaneEndo.transpose, PlaneEndo.comp, PlaneEndo.vacuumE,
    PlaneEndo.smul, negCup]

/-- **At the classical point the cup conjugation is `J`.** -/
theorem negCup_classical : negCup (1 : S) = PlaneEndo.hodgeJ := by
  ext <;> simp [negCup, PlaneEndo.hodgeJ]

/-- **The cup-conjugation reading implies the block's premise.** -/
theorem negCup_gives_premise {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (s cu12 cu23 yd12 yd23 phid : S) (hs : 0 < s ∧ s ≠ 1) (hcu : 0 < cu12) (hphi : 0 < phid)
    (hyd : 0 < yd12 ∧ 0 < yd23) :
    VacuumOrientationReversalPremise s (negCup s) cu12 cu23 yd12 yd23 phid
      (CkmGauss.mul ⟨0, s⟩ ⟨cu12 * phid, 0⟩) (CkmGauss.mul ⟨0, s⟩ ⟨cu23 * phid, 0⟩)
      ⟨yd12 * phid, 0⟩ ⟨yd23 * phid, 0⟩ :=
  { deformed := hs
    mirror := ⟨-s, neg_ne_zero.mpr (ne_of_gt hs.1), negCup_mirror s⟩
    oriented_nonzero := by simpa [negCup] using mul_pos hs.1 hcu
    phid_pos := hphi
    yd_pos := hyd
    up_hops := by simp [negCup]
    down_hops := ⟨rfl, rfl⟩ }

/-- **The up steps under the cup conjugation** are `i s c^u φ_d`: the up/down scale ratio is `s`. -/
theorem negCup_up_steps (s c phid : S) :
    CkmGauss.mul ⟨(negCup s).e11, (negCup s).e21⟩ ⟨c * phid, 0⟩ = ⟨0, s * (c * phid)⟩ := by
  simp [negCup, CkmGauss.mul]

end QOU.StandardModel.CkmCupConjugationFlip
