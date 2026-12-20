import QOU.Transcendental.MassTheory.LatticeLocalCLT.ReturnKernel
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# `LatticeLocalCLT`, step 4 of 11: pointwise limit of the rescaled integrand

The overview is in `LatticeLocalCLT.lean`.

For fixed `u`, once `t > u² + 1` the point `u` is inside the window and `|u/√t| ≤ 1`, and
Mathlib's `Real.cos_bound` (`|cos x − (1 − x²/2)| ≤ (5/96)|x|⁴` for `|x| ≤ 1`) gives
`|2t(1 − cos(u/√t)) − u²| ≤ (5/48) u⁴ / t`. So `scaled t u → exp(−u²)`: the upper half of the
sandwich, `1 − cos x ≤ x²/2` up to a quartic term, squeezed at the scale `x = u/√t`.

Archimedean step: T3 scaled_tendsto
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace LatticeLocalCLT

open Real Filter Topology Set

/-- **Pointwise limit.** `scaled t u → exp(−u²)` as `t → ∞`. -/
theorem scaled_tendsto (u : ℝ) :
    Tendsto (fun t => scaled t u) atTop (𝓝 (exp (-1 * u ^ 2))) := by
  -- eventually u lies in the window and |u/√t| ≤ 1
  have hev : ∀ᶠ t in atTop, scaled t u = exp (-(2 * t * (1 - cos (u / √t)))) := by
    filter_upwards [eventually_gt_atTop (u ^ 2 + 1)] with t ht
    have h0 : 0 < t := by nlinarith
    have hs : |u| < √t := by
      rw [← sqrt_sq_eq_abs]; exact sqrt_lt_sqrt (sq_nonneg _) (by linarith)
    have hπ : √t ≤ π * √t := le_mul_of_one_le_left (sqrt_nonneg _) (by linarith [two_le_pi])
    unfold scaled
    rw [indicator_of_mem]
    constructor
    · have := neg_abs_le u; nlinarith [neg_abs_le u]
    · linarith [le_abs_self u]
  refine Tendsto.congr' (EventuallyEq.symm hev) ?_
  apply (continuous_exp.tendsto _).comp
  rw [show -1 * u ^ 2 = -(u ^ 2) by ring]
  apply Tendsto.neg
  -- 2t(1 - cos(u/√t)) → u²
  have key : Tendsto (fun t => 2 * t * (1 - cos (u / √t)) - u ^ 2) atTop (𝓝 0) := by
    have hb : Tendsto (fun t : ℝ => 5 / 48 * u ^ 4 * t⁻¹) atTop (𝓝 0) := by
      have := tendsto_inv_atTop_zero.const_mul (5 / 48 * u ^ 4)
      rwa [mul_zero] at this
    apply squeeze_zero_norm' _ hb
    filter_upwards [eventually_gt_atTop (u ^ 2 + 1)] with t ht
    have h0 : 0 < t := by nlinarith
    have hs : 0 < √t := sqrt_pos.mpr h0
    have hx : |u / √t| ≤ 1 := by
      rw [abs_div, abs_of_pos hs, div_le_one hs, ← sqrt_sq_eq_abs]
      exact sqrt_le_sqrt (by linarith)
    have hcb := cos_bound hx
    have hx2 : (u / √t) ^ 2 = u ^ 2 / t := by rw [div_pow, sq_sqrt h0.le]
    have hx4 : |u / √t| ^ 4 = u ^ 4 / t ^ 2 := by
      rw [show |u / √t| ^ 4 = ((u / √t) ^ 2) ^ 2 by rw [← sq_abs (u / √t)]; ring, hx2]; ring
    have heq : 2 * t * (1 - cos (u / √t)) - u ^ 2 = -(2 * t) * (cos (u / √t) - (1 - (u / √t) ^ 2 / 2)) := by
      rw [hx2]; field_simp; ring
    rw [Real.norm_eq_abs, heq, abs_mul, abs_neg, abs_of_pos (by linarith : (0:ℝ) < 2 * t)]
    calc 2 * t * |cos (u / √t) - (1 - (u / √t) ^ 2 / 2)|
        ≤ 2 * t * (|u / √t| ^ 4 * (5 / 96)) := by gcongr
      _ = 5 / 48 * u ^ 4 * t⁻¹ := by rw [hx4]; field_simp; ring
  have := key.add_const (u ^ 2)
  simp only [sub_add_cancel, zero_add] at this
  convert this using 2

end LatticeLocalCLT
end QOU.Archimedean
