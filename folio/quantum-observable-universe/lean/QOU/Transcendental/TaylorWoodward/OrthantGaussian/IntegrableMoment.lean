/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussian.IntegrableMass

set_option autoImplicit false

/-!
# Gaussian integrals over the positive orthant: `integrable_moment`
-/

namespace MathlibExt.OrthantGaussian

open MeasureTheory Set Filter Topology

noncomputable section

variable {n : ℕ} {C : Fin n → Fin n → ℝ} {s : Fin n → ℝ}

theorem integrable_moment (h : Unital C) (i : Fin n) : Integrable (fun s => s i * Real.exp (-quad C s)) (orthant n) :=
  integrable_mul h (p := fun s => s i) (by fun_prop) fun s => abs_le_prod s i

end

end MathlibExt.OrthantGaussian
