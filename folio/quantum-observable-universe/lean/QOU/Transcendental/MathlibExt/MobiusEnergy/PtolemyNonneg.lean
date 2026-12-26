import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs

/-!
# The Möbius energy of a rectifiable loop: `ptolemy_nonneg`

Archimedean step: T3 `ptolemy_nonneg`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

theorem ptolemy_nonneg (γ : ℝ → E) (t x y z : ℝ) : 0 ≤ ptolemy γ t x y z := by
  have := EuclideanGeometry.mul_dist_le_mul_dist_add_mul_dist (γ x) (γ y) (γ z) (γ t)
  simp only [dist_eq_norm] at this
  rw [ptolemy]; linarith

end MobiusEnergy
