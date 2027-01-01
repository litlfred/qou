import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import QOU.Transcendental.MathlibExt.CyclicPoch.NormEdge
import QOU.Transcendental.MathlibExt.CyclicPoch.NormLiTwo

/-!
# The constant of the interpolation

Archimedean step: T3 norm_const_sq
-/

set_option autoImplicit false

namespace MathlibExt.CyclicPoch

open QOU.MathlibExt Complex Filter Topology Finset

/-- If `interp z = c exp (upperLog z)` on the upper half of the strip, then `|c|² = N`: let `y → ∞` in `norm_interp_edge`. -/
theorem norm_const_sq {N : ℕ} (hN : N ≠ 0) {c : ℂ} (hc : ∀ z : ℂ, -1 < z.re → z.re < 1 → 0 < z.im → interp N z = c * cexp (upperLog N z)) :
    ‖c‖ ^ 2 = N := by
  have hπ := Real.pi_pos
  have hNr : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  have hd : 0 < 2 * Real.pi / N := by positivity
  -- each term of `upperLog` tends to `0`
  have ht : ∀ k : ℕ, Tendsto (fun y : ℝ => tau N (-(1 / 2) + y * I + (k + 1))) atTop (𝓝 0) := fun k => by
    have hQ : ∀ y : ℝ, ‖Q N (-(1 / 2) + y * I + (k + 1))‖ = Real.exp (-(2 * Real.pi / N * y)) := fun y => by
      rw [Q, norm_exp, show 2 * Real.pi * I / N * (-(1 / 2) + y * I + (k + 1)) = ((2 * Real.pi / N : ℝ) : ℂ) * (I * (-(1 / 2) + y * I + (k + 1))) by
        push_cast; ring, re_ofReal_mul]
      congr 1; simp
    have e0 : Tendsto (fun y : ℝ => Real.exp (-(2 * Real.pi / N * y))) atTop (𝓝 0) :=
      Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop hd)
    have e1 : Tendsto (fun y : ℝ => y * Real.exp (-(2 * Real.pi / N * y))) atTop (𝓝 0) := by
      have := ((Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 1).comp (tendsto_id.const_mul_atTop hd)).const_mul (2 * Real.pi / N)⁻¹
      rw [mul_zero] at this
      refine this.congr fun y => ?_
      simp only [Function.comp, id, pow_one]
      rw [← mul_assoc, ← mul_assoc, inv_mul_cancel₀ hd.ne', one_mul]
    have e2 : Tendsto (fun y : ℝ => (k + 2 + N) / N * (3 / 2 * Real.exp (-(2 * Real.pi / N * y))) +
        1 / N * (3 / 2 * (y * Real.exp (-(2 * Real.pi / N * y)))) + 2 * Real.exp (-(2 * Real.pi / N * y))) atTop (𝓝 0) := by
      simpa using (((e0.const_mul (3 / 2)).const_mul ((k + 2 + N : ℝ) / N)).add ((e1.const_mul (3 / 2)).const_mul (1 / (N : ℝ)))).add (e0.const_mul 2)
    refine squeeze_zero_norm' ?_ e2
    filter_upwards [e0.eventually (ge_mem_nhds (show (0 : ℝ) < 1 / 2 by norm_num)), eventually_ge_atTop 0] with y h1 h2
    have a := hQ y
    set u : ℂ := -(1 / 2) + y * I + (k + 1) with hu
    have b1 : ‖log (1 - Q N u)‖ ≤ 3 / 2 * ‖Q N u‖ := by
      have := norm_log_one_add_half_le_self (z := -Q N u) (by rw [norm_neg, a]; exact h1)
      rwa [norm_neg, ← sub_eq_add_neg] at this
    have b2 : ‖cLiTwo (Q N u)‖ ≤ 2 * ‖Q N u‖ := by
      refine (norm_cLiTwo_le_geom (by rw [a]; linarith)).trans ?_
      rw [div_le_iff₀ (by rw [a]; linarith)]
      nlinarith [norm_nonneg (Q N u)]
    have b3 : ‖u - N‖ ≤ (k + 2 + N) + y := by
      have : u - N = ((1 / 2 + k - N : ℝ) : ℂ) + (y : ℂ) * I := by rw [hu]; push_cast; ring
      rw [this]
      refine (norm_add_le _ _).trans ?_
      rw [norm_mul, norm_I, mul_one, norm_real, norm_real, Real.norm_of_nonneg h2, Real.norm_eq_abs]
      have : |1 / 2 + (k : ℝ) - N| ≤ k + 2 + N := abs_le.2 ⟨by linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)], by linarith⟩
      linarith
    rw [tau]
    refine (norm_add_le _ _).trans ?_
    rw [norm_mul, norm_div, norm_div, Complex.norm_natCast]
    have b4 : ‖(2 * Real.pi * I : ℂ)‖ = 2 * Real.pi := by simp [abs_of_pos hπ]
    rw [b4]
    have b5 : ‖cLiTwo (Q N u)‖ / (2 * Real.pi) ≤ 2 * ‖Q N u‖ := (div_le_self (norm_nonneg _) (by linarith [Real.pi_gt_three])).trans b2
    have b6 : ‖u - N‖ / N * ‖log (1 - Q N u)‖ ≤ ((k + 2 + N) + y) / N * (3 / 2 * ‖Q N u‖) := by gcongr
    refine (add_le_add b6 b5).trans (le_of_eq ?_)
    rw [a]; ring
  have hL : Tendsto (fun y : ℝ => upperLog N (-(1 / 2) + y * I)) atTop (𝓝 0) := by
    simpa [upperLog] using tendsto_finset_sum (range N) fun k _ => ht k
  have h1 : Tendsto (fun y : ℝ => ‖c * cexp (upperLog N (-(1 / 2) + y * I))‖ ^ 2 * (1 + Real.exp (-(2 * Real.pi * y)))) atTop (𝓝 (‖c‖ ^ 2)) := by
    have e3 : Tendsto (fun y : ℝ => Real.exp (-(2 * Real.pi * y))) atTop (𝓝 0) :=
      Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop (by positivity))
    simpa using (((hL.cexp).const_mul c).norm.pow 2).mul (e3.const_add 1)
  refine tendsto_nhds_unique h1 (tendsto_const_nhds.congr' ?_)
  filter_upwards [eventually_gt_atTop 0] with y hy
  rw [← hc _ (by norm_num) (by norm_num) (by simpa using hy), norm_interp_edge hN]

end MathlibExt.CyclicPoch
