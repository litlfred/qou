/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussianPair.MassDeriv

set_option autoImplicit false

/-!
# The derivative of the Gaussian integral over the orthant, and its value in dimension two: `mass_empty`
-/

namespace MathlibExt.OrthantGaussian

open MeasureTheory Set Filter Topology

noncomputable section

variable {n : ℕ}

theorem mass_empty (C : Fin 0 → Fin 0 → ℝ) : mass C = 1 := by
  have : ∀ s : Fin 0 → ℝ, quad C s = 0 := fun s => by simp [quad]
  simp only [mass, this, orthant]
  simp [Measure.real, Measure.pi_univ]

end

end MathlibExt.OrthantGaussian
