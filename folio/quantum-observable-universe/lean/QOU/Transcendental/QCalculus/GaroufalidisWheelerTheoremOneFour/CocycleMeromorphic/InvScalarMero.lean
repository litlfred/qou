/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleMeromorphic.AnPoleResidueZ

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `invScalar_mero`

The continued cocycle of `S` is meromorphic in `z`, also at real `τ`.

Archimedean step: T3 `invScalar_mero`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem invScalar_mero {τ : ℂ} (h : τ ∈ slitPlane) {p : Param n} (hp : OffResonant p τ) (x : ℂ) : MeromorphicAt (fun y => invScalar y p τ) x :=
  ((MeromorphicAt.const _ x).div (an_poleResidue_z _ _ (slitPlane_ne_zero h) x 0).meromorphicAt).mul (stateIntegral_mero (x := (x, shiftA p, shiftB τ p)) h (RegularStrip.abok (z := x) hp))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
