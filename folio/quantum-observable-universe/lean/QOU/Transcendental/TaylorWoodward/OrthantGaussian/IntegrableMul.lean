/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussian.ContinuousQuad

set_option autoImplicit false

/-!
# Gaussian integrals over the positive orthant: `integrable_mul`
-/

namespace MathlibExt.OrthantGaussian

open MeasureTheory Set Filter Topology

noncomputable section

variable {n : ℕ} {C : Fin n → Fin n → ℝ} {s : Fin n → ℝ}

/-- integrability of a monomial of degree at most two times the Gaussian -/
theorem integrable_mul (h : Unital C) {p : (Fin n → ℝ) → ℝ} (hp : Continuous p) (hb : ∀ s, |p s| ≤ ∏ i, (1 + s i ^ 2)) :
    Integrable (fun s => p s * Real.exp (-quad C s)) (orthant n) := by
  refine (integrable_major n).mono' ((hp.mul (Real.continuous_exp.comp (continuous_quad C).neg)).aestronglyMeasurable) ?_
  filter_upwards [ae_pos n] with s hs
  rw [Real.norm_eq_abs, abs_mul, abs_of_pos (Real.exp_pos _), major_eq]
  exact mul_le_mul (hb s) (Real.exp_le_exp.2 (neg_le_neg (le_quad h fun i => (hs i).le))) (Real.exp_pos _).le
    (zero_le_one.trans (one_le_prod s))

end

end MathlibExt.OrthantGaussian
