/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussian.AePos

set_option autoImplicit false

/-!
# Gaussian integrals over the positive orthant: `integrable_major`
-/

namespace MathlibExt.OrthantGaussian

open MeasureTheory Set Filter Topology

noncomputable section

variable {n : ℕ} {C : Fin n → Fin n → ℝ} {s : Fin n → ℝ}

/-- the dominating function -/
def major (n : ℕ) (s : Fin n → ℝ) : ℝ := ∏ i, ((1 + s i ^ 2) * Real.exp (-s i ^ 2))

theorem integrable_major (n : ℕ) : Integrable (major n) (orthant n) := by
  have h : Integrable (fun t : ℝ => (1 + t ^ 2) * Real.exp (-t ^ 2)) := by
    have h0 := integrable_exp_neg_mul_sq (b := 1) one_pos
    have h2 := integrable_rpow_mul_exp_neg_mul_sq (b := 1) one_pos (s := 2) (by norm_num)
    refine (h0.add h2).congr (Eventually.of_forall fun t => ?_)
    simp only [Pi.add_apply, Real.rpow_two, neg_mul, one_mul]; ring
  exact Integrable.fintype_prod fun _ => h.restrict

end

end MathlibExt.OrthantGaussian
