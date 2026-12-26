/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussianSymmetry.MassPerm

set_option autoImplicit false

/-!
# Symmetry and bounds of the Gaussian integral over an orthant: `mass_nonneg`
-/

namespace MathlibExt.OrthantGaussian

open MeasureTheory

variable {n : ℕ} {C : Fin n → Fin n → ℝ}

theorem mass_nonneg (C : Fin n → Fin n → ℝ) : 0 ≤ mass C := integral_nonneg fun _ => (Real.exp_pos _).le

end MathlibExt.OrthantGaussian
