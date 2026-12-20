import QOU.Transcendental.MassTheory.GammaGammaEscapesSingleCrossing
import QOU.Core.DiprotonSecondOrder

/-!
# The γγ-selected diproton binding is second order in the deformation: the archimedean step

The algebraic part of this module lives in `QOU.Core.DiprotonSecondOrder` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `log_one_add_le` (kept with it, because their statements or proofs are analytic or use it: `le_log_one_add`, `ratio_eq_one_add_of_linear_response`, `binding_magnitude_second_order`, `binding_negative_of_pos_response`, `bound_at_small_h_sq`, `bound_on_q_interval`, `response_bounded_of_deviation_bounded`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 log_one_add_le

Archimedean step: T3 `log_one_add_le`. The remaining 5 statement(s) of this file are one per module in the `DiprotonSecondOrder/` chain; import `QOU.Transcendental.MassTheory.DiprotonSecondOrder.BoundOnQInterval` for all of them.
-/

namespace QOU.Mass.DiprotonSecondOrder

open QOU.Mass.GammaGammaWordSelection
open QOU.Mass.GammaGammaVertexOrder

/-- `log(1 + x) ≤ x` for `x > -1`. -/
theorem log_one_add_le {x : ℝ} (hx : -1 < x) : Real.log (1 + x) ≤ x := by
  have h1 : (0:ℝ) < 1 + x := by linarith
  have := Real.log_le_sub_one_of_pos h1
  linarith

/-- **The bookkeeping step.** If the interface trace is linear in the bond — `tr(W·(1 + M))
= tr W + tr (W·M)`, which the Markov trace is — and the bond's deviation is `h² • D`, then
the ratio is `1 + h²·r` with `r` the relative response `tr(W·D)/tr W`. Stated on the
scalars, so it applies block by block and to the weighted sum alike. -/
theorem ratio_eq_one_add_of_linear_response {trW trWD hsq : ℝ} (hW : trW ≠ 0) :
    (trW + hsq * trWD) / trW = 1 + hsq * (trWD / trW) := by
  field_simp

/-- **The relative response is bounded independently of `h`.** If the numerator `tr(W·D)` is
bounded by `K` and the free trace is bounded away from zero by `m > 0`, then `|r| ≤ K/m` — a
bound with no `h` in it. This is what makes `binding_magnitude_second_order` a statement about
a *scale*: without it, `r := (μ − 1)/h²` is a definition and the bracket is vacuous. -/
theorem response_bounded_of_deviation_bounded {trWD trW K m : ℝ} (hm : 0 < m)
    (hlow : m ≤ |trW|) (hK : |trWD| ≤ K) : |trWD / trW| ≤ K / m := by
  have hW : trW ≠ 0 := by
    intro h0
    rw [h0, abs_zero] at hlow
    linarith
  rw [abs_div]
  have hKnn : 0 ≤ K := le_trans (abs_nonneg _) hK
  have hWpos : 0 < |trW| := lt_of_lt_of_le hm hlow
  rw [div_le_div_iff₀ hWpos hm]
  calc |trWD| * m ≤ K * m := mul_le_mul_of_nonneg_right hK hm.le
    _ ≤ K * |trW| := mul_le_mul_of_nonneg_left hlow hKnn

end QOU.Mass.DiprotonSecondOrder
