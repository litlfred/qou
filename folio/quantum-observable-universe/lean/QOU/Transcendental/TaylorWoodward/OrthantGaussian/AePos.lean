/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.NonnegativeQuadraticForm
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral

set_option autoImplicit false

/-!
# Gaussian integrals over the positive orthant

For a symmetric array `C` with nonnegative entries and `C i i = 1`, the integrals of `exp (-∑ C i j s i s j)` times
`1`, `s i`, `s i s j` over the positive orthant exist, and integration by parts in one coordinate relates them to
the integrals over the faces of the orthant.
-/

namespace MathlibExt.OrthantGaussian

open MeasureTheory Set Filter Topology

noncomputable section

/-- Lebesgue measure on the positive orthant -/
def orthant (n : ℕ) : Measure (Fin n → ℝ) := Measure.pi fun _ => (volume : Measure ℝ).restrict (Ioi 0)

instance (n : ℕ) : SigmaFinite (orthant n) := by unfold orthant; infer_instance

variable {n : ℕ} {C : Fin n → Fin n → ℝ} {s : Fin n → ℝ}

theorem ae_pos (n : ℕ) : ∀ᵐ s ∂(orthant n : MeasureTheory.Measure (Fin n → ℝ)), ∀ i, 0 < s i := by
  rw [ae_all_iff]
  intro i
  have h : ∀ᵐ t ∂((volume : Measure ℝ).restrict (Ioi 0)), 0 < t := ae_restrict_mem measurableSet_Ioi
  exact (Measure.quasiMeasurePreserving_eval (μ := fun _ : Fin n => (volume : Measure ℝ).restrict (Ioi 0)) i).ae h

end

end MathlibExt.OrthantGaussian
