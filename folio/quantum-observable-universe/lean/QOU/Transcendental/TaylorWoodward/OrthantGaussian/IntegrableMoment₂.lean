/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussian.IntegrableMoment

set_option autoImplicit false

/-!
# Gaussian integrals over the positive orthant: `integrable_moment₂`
-/

namespace MathlibExt.OrthantGaussian

open MeasureTheory Set Filter Topology

noncomputable section

variable {n : ℕ} {C : Fin n → Fin n → ℝ} {s : Fin n → ℝ}

theorem integrable_moment₂ (h : Unital C) (i j : Fin n) :
    Integrable (fun s => s i * s j * Real.exp (-quad C s)) (orthant n) :=
  integrable_mul h (p := fun s => s i * s j) (by fun_prop) fun s => abs_mul_le_prod s i j

end

end MathlibExt.OrthantGaussian
