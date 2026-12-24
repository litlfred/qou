/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesPoles.QhContPole
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ResidueSumAnalytic.LineIntegralEqLattice

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `GenericParam.fw`

Duality of the `q`-hypergeometric series and the dual series.

Archimedean step: T3 `GenericParam.fw`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

/-- the parameters are generic -/
structure GenericParam (a b : ι → ℂ) (q : ℂ) : Prop where
  q0 : q ≠ 0
  q1 : ‖q‖ < 1
  a0 : ∀ i, a i ≠ 0
  b0 : ∀ i, b i ≠ 0
  d : ∀ i j, ∀ m n : ℕ, b i * q ^ m = b j * q ^ n → i = j ∧ m = n

variable {a b : ι → ℂ} {q : ℂ}

theorem GenericParam.fw (h : GenericParam a b q) (j : ι) (t : ℂ) : SeriesOK (nodeParam a b q j t) := by
  refine ⟨h.q0, h.q1, fun i l hl => ?_⟩
  simp only [QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.nodeParam] at hl
  have := h.b0 j
  have := h.d i j (l + 1) 0 (by field_simp at hl; rw [pow_zero, mul_one, ← hl, pow_succ]; ring)
  omega

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
