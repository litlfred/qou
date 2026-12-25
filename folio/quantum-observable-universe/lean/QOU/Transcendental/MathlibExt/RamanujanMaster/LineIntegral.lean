/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.RamanujanMaster.PointwiseBound
import QOU.Transcendental.MathlibExt.RamanujanMaster.Holomorphic
import QOU.Transcendental.MathlibExt.RamanujanMaster.ExpDecay

/-!
# The integral along one vertical line

It converges absolutely, with an explicit bound.

Archimedean step: T3 `Admissible.line_integrable`
-/

set_option autoImplicit false

namespace Complex.RamanujanMaster

open MeasureTheory Set Filter Topology

variable {φ : ℂ → ℂ} {A P C δ : ℝ}

/-- Convergence and size of the integral along `Re s = σ`, for `σ` off the poles. -/
theorem Admissible.line_integrable (H : Admissible φ A P C δ) {x : ℝ} (hx : 0 < x) {n : ℕ}
    {σ : ℝ} (h0 : 0 < σ + n) (h1 : σ < δ) (hj : ∀ j < n, σ + (j : ℝ) ≠ 0) :
    Integrable (fun y : ℝ => R φ x n n (σ + y * I)) ∧
      ‖∫ y : ℝ, R φ x n n (σ + y * I)‖
        ≤ M A P C σ n x * ∫ y : ℝ, Real.exp (-((angle A - A) * |y|)) := by
  have hline : ∀ y : ℝ, ‖R φ x n n (σ + y * I)‖
      ≤ M A P C σ n x * Real.exp (-((angle A - A) * |y|)) := by
    intro y
    have h := H.norm_R_le hx n (s := σ + y * I) (by simpa using h0) (by simpa using h1)
    simp only [add_re, ofReal_re, mul_re, I_re, mul_zero, ofReal_im, I_im, mul_one, sub_self,
      add_zero, add_im, mul_im, zero_add] at h
    refine h.trans ?_
    have hC := H.basic.1
    have hcos := H.basic.2.2.2.2
    have hG : 0 < Real.Gamma (σ + n) := Real.Gamma_pos_of_pos h0
    have hp : 0 < ∏ j ∈ Finset.range n, |σ + (j : ℝ)| :=
      Finset.prod_pos fun j hj' => abs_pos.2 (hj j (Finset.mem_range.1 hj'))
    unfold M cG
    gcongr with j hj'
    have := abs_re_le_norm ((σ : ℂ) + y * I + j)
    simpa using this
  have hη : 0 < angle A - A := H.basic.2.2.2.1
  have hb := (integrable_exp_neg_mul_abs hη).const_mul (M A P C σ n x)
  have hc : Continuous fun y : ℝ => R φ x n n (σ + y * I) := by
    rw [continuous_iff_continuousAt]
    intro y
    have := (H.differentiableAt_R hx (m := n) (k := n) (s := σ + y * I) (by simpa using h0)
      (by simpa using h1) (fun j hj' h => hj j hj' (by simpa using congrArg re h))).continuousAt
    exact ContinuousAt.comp (f := fun y : ℝ => (σ : ℂ) + y * I) this (by fun_prop)
  refine ⟨hb.mono' hc.aestronglyMeasurable (ae_of_all _ (hline)), ?_⟩
  rw [← integral_const_mul]
  exact norm_integral_le_of_norm_le hb (ae_of_all _ (hline))

end Complex.RamanujanMaster
