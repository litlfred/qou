/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.Schlafli.Quadratic

set_option autoImplicit false

/-!
# Schläfli's formula for the volume as a Gaussian integral: `quartic`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem quartic (x n₀ n₁ n₂ m₀ m₁ m₂ : ℝ) : HasDerivAt (fun t => (n₀ + n₁ * Real.cosh (x + t) + n₂ * Real.cosh (x + t) ^ 2) *
      (m₀ + m₁ * Real.cosh (x + t) + m₂ * Real.cosh (x + t) ^ 2))
    (Real.sinh x * ((n₁ + 2 * n₂ * Real.cosh x) * (m₀ + m₁ * Real.cosh x + m₂ * Real.cosh x ^ 2) +
      (n₀ + n₁ * Real.cosh x + n₂ * Real.cosh x ^ 2) * (m₁ + 2 * m₂ * Real.cosh x))) 0 := by
  refine ((quadratic x n₀ n₁ n₂).mul (quadratic x m₀ m₁ m₂)).congr_deriv ?_
  simp only [add_zero]; ring

end EdgeSpace

end

end QOU.TaylorWoodward
