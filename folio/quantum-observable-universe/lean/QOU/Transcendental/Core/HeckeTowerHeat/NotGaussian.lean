import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# A sum of blocks is not a Gaussian

Bean `qou-zljf`. On the diagonal the `q`-Gaussian on `ℝⁿ` is `C t^(-n/2)`. A sum over finitely many blocks is
`c₀ + ∑ c i exp (-(μ i t))` with all `μ i > 0`. With `t = s²`:

* `not_gaussian`: no such sum equals `C / sⁿ` for all `s ≥ 1`, if `n ≥ 1` and `C ≠ 0`.

So the Gaussian comes from the spatial modes, which have a continuous spectrum, and not from the blocks.

Archimedean step: T2 not_gaussian
-/

set_option autoImplicit false

namespace QOU.Core.HeckeTowerRates

open Finset Filter Real

theorem not_gaussian {ι : Type*} (S : Finset ι) (c μ : ι → ℝ) (hμ : ∀ i ∈ S, 0 < μ i) (c₀ C : ℝ)
    (hC : C ≠ 0) (n : ℕ) (hn : n ≠ 0) :
    ¬ ∀ s : ℝ, 1 ≤ s → C / s ^ n = c₀ + ∑ i ∈ S, c i * exp (-(μ i * s ^ 2)) := by
  intro h
  have decay : ∀ k : ℕ, ∀ a : ℝ, 0 < a → Tendsto (fun s : ℝ => s ^ k * exp (-(a * s ^ 2))) atTop (nhds 0) := by
    intro k a ha
    have e := (tendsto_pow_mul_exp_neg_atTop_nhds_zero k).comp (tendsto_id.const_mul_atTop ha)
    have e' : Tendsto (fun s : ℝ => (a ^ k)⁻¹ * ((a * s) ^ k * exp (-(a * s)))) atTop (nhds 0) := by
      simpa using e.const_mul ((a ^ k)⁻¹)
    refine squeeze_zero' ?_ ?_ e'
    · filter_upwards [eventually_ge_atTop (1 : ℝ)] with s hs
      positivity
    · filter_upwards [eventually_ge_atTop (1 : ℝ)] with s hs
      have hs0 : (0 : ℝ) ≤ s := by linarith
      rw [mul_pow, mul_assoc, inv_mul_cancel_left₀ (pow_ne_zero k ha.ne')]
      refine mul_le_mul_of_nonneg_left (exp_le_exp.mpr (neg_le_neg ?_)) (pow_nonneg hs0 k)
      exact mul_le_mul_of_nonneg_left (by nlinarith) ha.le
  have total : ∀ k : ℕ, Tendsto (fun s : ℝ => ∑ i ∈ S, c i * (s ^ k * exp (-(μ i * s ^ 2)))) atTop (nhds 0) := by
    intro k
    simpa using tendsto_finset_sum S fun i hi => (decay k (μ i) (hμ i hi)).const_mul (c i)
  have hinv : Tendsto (fun s : ℝ => C / s ^ n) atTop (nhds 0) :=
    tendsto_const_nhds.div_atTop (tendsto_pow_atTop hn)
  have h0 : c₀ = 0 := by
    have a : Tendsto (fun s : ℝ => C / s ^ n - ∑ i ∈ S, c i * (s ^ 0 * exp (-(μ i * s ^ 2)))) atTop
        (nhds (0 - 0)) := hinv.sub (total 0)
    have b : Tendsto (fun _ : ℝ => c₀) atTop (nhds (0 - 0)) := a.congr' (by
      filter_upwards [eventually_ge_atTop (1 : ℝ)] with s hs
      simp [h s hs])
    simpa using tendsto_nhds_unique tendsto_const_nhds b
  have b : Tendsto (fun _ : ℝ => C) atTop (nhds 0) := (total n).congr' (by
    filter_upwards [eventually_ge_atTop (1 : ℝ)] with s hs
    have hs0 : s ^ n ≠ 0 := pow_ne_zero n (by linarith)
    have := h s hs
    rw [h0, zero_add, div_eq_iff hs0] at this
    rw [this, sum_mul]
    exact sum_congr rfl fun i _ => by ring)
  exact hC (tendsto_nhds_unique tendsto_const_nhds b)

#print axioms not_gaussian
end QOU.Core.HeckeTowerRates
