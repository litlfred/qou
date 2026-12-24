/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.MatrixAnalyticity.AnaDet

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ana_inv`

Analyticity of matrices of functions.

Archimedean step: T3 `ana_inv`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

theorem ana_inv {k : ℕ} {M : E → Module.End ℂ (Fin k → ℂ)} {x : E} (h : ∀ i j, MultiAnalytic (fun y => entry (M y) i j) x) (h0 : IsUnit (M x)) (i j : Fin k) :
    MultiAnalytic (fun y => entry (Ring.inverse (M y)) i j) x := by
  have h1 : MultiAnalytic (fun y => detForm ℂ k (cols (M y))) x := ana_det fun i j => h j i
  simp only [entry_inverse, ← detForm_cols, Ring.inverse_eq_inv']
  refine (h1.inv ?_).mul (ana_det fun i' j' => ?_)
  · rw [detForm_cols]; exact ((LinearMap.isUnit_iff_isUnit_det _).1 h0).ne_zero
  · by_cases hi : i' = i
    · subst hi; simp only [Function.update_self]; exact MultiAnalytic.const _
    · simp only [Function.update_of_ne hi]; exact h _ _

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
