/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussian.IntegrableMajor

set_option autoImplicit false

/-!
# Gaussian integrals over the positive orthant: `major_eq`
-/

namespace MathlibExt.OrthantGaussian

open MeasureTheory Set Filter Topology

noncomputable section

variable {n : ℕ} {C : Fin n → Fin n → ℝ} {s : Fin n → ℝ}

theorem major_eq (s : Fin n → ℝ) : major n s = (∏ i, (1 + s i ^ 2)) * Real.exp (-∑ i, s i ^ 2) := by
  rw [major, Finset.prod_mul_distrib, ← Real.exp_sum, Finset.sum_neg_distrib]

end

end MathlibExt.OrthantGaussian
