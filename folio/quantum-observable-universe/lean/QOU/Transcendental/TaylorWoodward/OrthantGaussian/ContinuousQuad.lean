/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussian.MajorEq

set_option autoImplicit false

/-!
# Gaussian integrals over the positive orthant: `continuous_quad`
-/

namespace MathlibExt.OrthantGaussian

open MeasureTheory Set Filter Topology

noncomputable section

variable {n : ℕ} {C : Fin n → Fin n → ℝ} {s : Fin n → ℝ}

theorem continuous_quad (C : Fin n → Fin n → ℝ) : Continuous (quad C) := by unfold quad; fun_prop

end

end MathlibExt.OrthantGaussian
