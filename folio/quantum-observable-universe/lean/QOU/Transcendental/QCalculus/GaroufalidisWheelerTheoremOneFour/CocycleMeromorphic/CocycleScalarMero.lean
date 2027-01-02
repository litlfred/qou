/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleMeromorphic.MeroShift

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `cocycleScalar_mero`

The continued cocycle of `S` is meromorphic in `z`, also at real `τ`.

Archimedean step: T3 `cocycleScalar_mero`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem cocycleScalar_mero {τ : ℂ} (h : τ ∈ slitPlane) {p : Param n} (hp : OffResonant p τ) (x : ℂ) : MeromorphicAt (fun y => cocycleScalar y p τ) x := by
  have h1 : ∀ x, MeromorphicAt (fun y => nodeWeight (b τ p) 0 / poleResidue y (shiftA (dualParam τ p)) (shiftB τ (dualParam τ p)) τ 0 * stateIntegral (integralPoint y (dualParam τ p) τ)) x := fun x =>
    ((MeromorphicAt.const _ x).div (an_poleResidue_z _ _ (slitPlane_ne_zero h) x 0).meromorphicAt).mul (stateIntegral_mero (x := (x, shiftA (dualParam τ p), shiftB τ (dualParam τ p))) h (RegularStrip.abok (z := x) hp.dual))
  have h2 := mero_shift (x := x) (c := ∑ i, (shiftA p i - shiftB τ p i) + (n + 1) * (1 + τ)) one_ne_zero (h1 _)
  simpa only [div_one, ← add_assoc] using! h2

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
