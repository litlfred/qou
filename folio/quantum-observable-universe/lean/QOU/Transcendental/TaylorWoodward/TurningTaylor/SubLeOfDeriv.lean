/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.InverseDeriv
import QOU.Transcendental.TaylorWoodward.OscillatingSolution

set_option autoImplicit false

/-!
# Taylor bounds with a small step

Taylor's formula of orders one and two with explicit constants, and the bounds on a coefficient function.
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set

noncomputable section

theorem sub_le_of_deriv {f f' : ℝ → ℝ} {s t E : ℝ} (hf : ∀ x ∈ uIcc s (s + t), HasDerivAt f (f' x) x) (hE : ∀ x ∈ uIcc s (s + t), |f' x| ≤ E) :
    |f (s + t) - f s| ≤ E * |t| := by
  have := (convex_uIcc s (s + t)).norm_image_sub_le_of_norm_hasDerivWithin_le (fun x hx => (hf x hx).hasDerivWithinAt) hE left_mem_uIcc right_mem_uIcc
  simpa [Real.norm_eq_abs] using this

end

end QOU.TaylorWoodward.TurningPoint
