/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleMeromorphic.CocycleScalarMero

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `contCocycleS_mero`

The continued cocycle of `S` is meromorphic in `z`, also at real `τ`.

Archimedean step: T3 `contCocycleS_mero`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

/-- the continued cocycle of `S` is meromorphic in `z` -/
theorem contCocycleS_mero {τ : ℂ} (h : τ ∈ slitPlane) {p : Param n} (hp : OffResonant p τ) (x : ℂ) (i j : Fin (n + 1)) : MeromorphicAt (fun y => entry (contCocycleS y p τ) i j) x := by
  refine mero_mul (M := fun y => ofEntries fun i l : Fin (n + 1) => cocycleScalar (y - (i : ℕ) - (l : ℕ) * τ) p τ) (fun i l => ?_) (fun i l => ?_) i j
  · have := mero_shift (x := x) (c := -(i : ℕ) - (l : ℕ) * τ) one_ne_zero (cocycleScalar_mero h hp _)
    simp only [entry_ofEntries]
    refine this.congr (.of_forall fun y => ?_)
    simp only [div_one]; congr 1; ring
  · simpa using mero_ratMatrix p τ one_ne_zero x i l

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
