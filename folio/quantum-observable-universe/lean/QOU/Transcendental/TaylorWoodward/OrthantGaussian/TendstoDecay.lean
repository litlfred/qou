/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussian.HasDerivAtQuad

set_option autoImplicit false

/-!
# Gaussian integrals over the positive orthant: `tendsto_decay`
-/

namespace MathlibExt.OrthantGaussian

open MeasureTheory Set Filter Topology

noncomputable section

variable {n : ℕ} {C : Fin n → Fin n → ℝ} {s : Fin n → ℝ}

section parts

variable {C : Fin (n + 1) → Fin (n + 1) → ℝ} {k : Fin (n + 1)}

/-- decay in one coordinate -/
theorem tendsto_decay (h : Unital C) (k : Fin (n + 1)) {y : Fin n → ℝ} (hy : ∀ i, 0 < y i) {p : ℝ → ℝ} {c : ℝ}
    (hp : ∀ t, 0 ≤ t → |p t| ≤ t + c) :
    Tendsto (fun t => p t * Real.exp (-quad C (k.insertNth t y))) atTop (𝓝 0) := by
  have lim : Tendsto (fun t : ℝ => (t + c) * Real.exp (-t)) atTop (𝓝 0) := by
    have a := Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 1
    have b := (Real.tendsto_exp_neg_atTop_nhds_zero).const_mul c
    have := a.add b
    rw [mul_zero, add_zero] at this
    exact this.congr fun t => by simp only [pow_one]; ring
  refine squeeze_zero_norm' ?_ lim
  filter_upwards [eventually_ge_atTop 1] with t ht
  have t0 : 0 ≤ t := zero_le_one.trans ht
  have q := le_quad h (s := k.insertNth t y) fun i => by
    rcases Fin.eq_self_or_eq_succAbove k i with rfl | ⟨j, rfl⟩
    · simpa using t0
    · simpa using (hy j).le
  rw [Fin.sum_univ_succAbove _ k] at q
  simp only [Fin.insertNth_apply_same, Fin.insertNth_apply_succAbove] at q
  have r : 0 ≤ ∑ i, y i ^ 2 := Finset.sum_nonneg fun i _ => sq_nonneg _
  rw [Real.norm_eq_abs, abs_mul, abs_of_pos (Real.exp_pos _)]
  exact mul_le_mul (hp t t0) (Real.exp_le_exp.2 (by nlinarith)) (Real.exp_pos _).le ((abs_nonneg _).trans (hp t t0))

end parts

end

end MathlibExt.OrthantGaussian
