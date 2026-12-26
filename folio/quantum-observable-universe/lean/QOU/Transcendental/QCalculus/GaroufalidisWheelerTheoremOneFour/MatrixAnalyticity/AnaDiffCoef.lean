/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.MatrixAnalyticity.AnaMul

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ana_diffCoef`

Analyticity of matrices of functions.

Archimedean step: T3 `ana_diffCoef`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

theorem ana_diffCoef {A B : E → Fin (n + 1) → ℂ} {q t : E → ℂ} {x : E} (integrand : ∀ i, MultiAnalytic (fun y => A y i) x) (hB : ∀ i, MultiAnalytic (fun y => B y i) x)
    (hq : MultiAnalytic q x) (ht : MultiAnalytic t x) (h0 : q x ≠ 0) (s : ℕ) : MultiAnalytic (fun y => diffCoef (A y) (B y) (q y) s (t y)) x :=
  ((prodPoly_ana hB s).mul ((hq.inv h0).pow s)).sub (ht.mul (prodPoly_ana integrand s))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
