/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.MatrixAnalyticity.AnaInv

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ana_mul`

Analyticity of matrices of functions.

Archimedean step: T3 `ana_mul`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

theorem ana_mul {k : ℕ} {M N : E → Module.End ℂ (Fin k → ℂ)} {x : E} (h : ∀ i j, MultiAnalytic (fun y => entry (M y) i j) x) (h' : ∀ i j, MultiAnalytic (fun y => entry (N y) i j) x) (i j : Fin k) :
    MultiAnalytic (fun y => entry (M y * N y) i j) x := by
  simp only [entry_mul]
  exact MultiAnalytic.sum _ fun l _ => (h _ _).mul (h' _ _)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
