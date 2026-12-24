import QOU.Observations.LambRealStateSum.RadialWeight
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# The sum over photon momenta above a cutoff, exactly

`X` marks the lowest photon momentum `K`: `X − 1/X = 2K/m`. The integrand is `−k²(2g_x + g_z)/2 · dk/dx`
with `g_x`, `g_z` from `QOU.Observations.LambRealStateSum.Mode.mode_sum`.

Archimedean step: T2 high_energy_integral
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.LambRealStateSum

open Real MeasureTheory Set Filter Topology

/-- **The sum over states above a cutoff, exact at every cutoff.** The result is
`−ln(2K/m) + ln X + r(X)` with `r` rational. -/
theorem high_energy_integral {X : ℝ} (hX : 1 < X) :
    ∫ x in Ioi X, -((x - x⁻¹) ^ 2 * (1 + x⁻¹ ^ 2)
        * (2 * (slope x (2 * x * (x ^ 4 - 1))⁻¹).ca + (slope x (2 * x * (x ^ 4 - 1))⁻¹).cb)) / 2
      = -log (X - X⁻¹) + log X
        + (27 * X ^ 6 + 99 * X ^ 4 + 37 * X ^ 2 - 3) / (24 * X ^ 2 * (X ^ 2 + 1) ^ 3) := by
  set F : ℝ → ℝ := fun x => log (1 - (x ^ 2)⁻¹)
    - (27 * x ^ 6 + 99 * x ^ 4 + 37 * x ^ 2 - 3) / (24 * x ^ 2 * (x ^ 2 + 1) ^ 3) with hF
  set f : ℝ → ℝ := fun x => (17 * x ^ 10 + 71 * x ^ 8 + 4 * x ^ 6 + 24 * x ^ 4 + 11 * x ^ 2 + 1)
    / (4 * x ^ 3 * (x ^ 2 - 1) * (x ^ 2 + 1) ^ 4) with hf
  have hsq : ∀ x : ℝ, 1 < x → 0 < x ^ 2 - 1 := fun x hx => by nlinarith
  have hcongr : ∀ x ∈ Ioi X, -((x - x⁻¹) ^ 2 * (1 + x⁻¹ ^ 2)
        * (2 * (slope x (2 * x * (x ^ 4 - 1))⁻¹).ca + (slope x (2 * x * (x ^ 4 - 1))⁻¹).cb)) / 2
      = f x := by
    intro x hx
    have hx1 : 1 < x := hX.trans hx
    have hx0 : 0 < x := by linarith
    have h1 := hsq x hx1
    have h4 : x ^ 4 - 1 ≠ 0 := by
      have : x ^ 4 - 1 = (x ^ 2 - 1) * (x ^ 2 + 1) := by ring
      rw [this]; positivity
    have h := weight_cleared (inv_mul_cancel₀ hx0.ne')
      (inv_mul_cancel₀ (mul_ne_zero (mul_ne_zero two_ne_zero hx0.ne') h4))
    simp only [hf]
    rw [eq_div_iff (by positivity), ← h]; ring
  rw [setIntegral_congr_fun measurableSet_Ioi hcongr]
  have hder : ∀ x : ℝ, 1 < x → HasDerivAt F (f x) x := by
    intro x hx
    have hx0 : x ≠ 0 := by linarith
    have h1 := hsq x hx
    have hpos : 0 < 1 - (x ^ 2)⁻¹ := by
      rw [sub_pos]; exact inv_lt_one_of_one_lt₀ (by linarith)
    have a1 := (((hasDerivAt_pow 2 x).inv (pow_ne_zero 2 hx0)).const_sub 1).log hpos.ne'
    have n1 := (((((hasDerivAt_pow 6 x).const_mul 27).add ((hasDerivAt_pow 4 x).const_mul 99)).add
      ((hasDerivAt_pow 2 x).const_mul 37)).sub_const 3)
    have d1 := ((hasDerivAt_pow 2 x).const_mul 24).mul (((hasDerivAt_pow 2 x).add_const 1).pow 3)
    have hd : 24 * x ^ 2 * (x ^ 2 + 1) ^ 3 ≠ 0 := by positivity
    have h := a1.sub (n1.div d1 hd)
    refine h.congr_deriv ?_
    have h1' := h1.ne'
    have h2' : x ^ 2 + 1 ≠ 0 := by positivity
    have e : 1 - (x ^ 2)⁻¹ = (x ^ 2 - 1) / x ^ 2 := by field_simp
    simp only [hf, Pi.mul_apply, Pi.pow_apply, Pi.inv_apply, Pi.add_apply, e]
    push_cast
    field_simp
    ring
  have hnn : ∀ x ∈ Ioi X, 0 ≤ f x := by
    intro x hx
    have hx1 : 1 < x := hX.trans hx
    have h1 := hsq x hx1
    have : 0 < x := by linarith
    simp only [hf]; positivity
  have hlim : Tendsto F atTop (𝓝 0) := by
    have i0 : Tendsto (fun x : ℝ => (x ^ 2)⁻¹) atTop (𝓝 0) :=
      tendsto_inv_atTop_zero.comp (tendsto_pow_atTop two_ne_zero)
    have l1 : Tendsto (fun x : ℝ => log (1 - (x ^ 2)⁻¹)) atTop (𝓝 0) := by
      have := (i0.const_sub 1).log (by norm_num); simpa using this
    have r1 : Tendsto (fun x : ℝ => (x ^ 2)⁻¹ * ((27 + 99 * (x ^ 2)⁻¹ + 37 * (x ^ 2)⁻¹ ^ 2
        - 3 * (x ^ 2)⁻¹ ^ 3) / (24 * (1 + (x ^ 2)⁻¹) ^ 3))) atTop
        (𝓝 (0 * ((27 + 99 * 0 + 37 * 0 ^ 2 - 3 * 0 ^ 3) / (24 * (1 + 0) ^ 3)))) :=
      i0.mul ((((tendsto_const_nhds.add (i0.const_mul 99)).add ((i0.pow 2).const_mul 37)).sub
        ((i0.pow 3).const_mul 3)).div (((i0.const_add 1).pow 3).const_mul 24) (by norm_num))
    rw [zero_mul] at r1
    have r2 := l1.sub r1
    rw [sub_zero] at r2
    refine r2.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with x hx
    simp only [hF]
    congr 1
    have : x ^ 2 + 1 ≠ 0 := by positivity
    field_simp
  rw [integral_Ioi_of_hasDerivAt_of_nonneg (hder X hX).continuousAt.continuousWithinAt
    (fun x hx => hder x (hX.trans hx)) hnn hlim]
  have hX0 : 0 < X := by linarith
  have e : 1 - (X ^ 2)⁻¹ = (X - X⁻¹) / X := by field_simp
  have hp : X - X⁻¹ ≠ 0 := by
    have := inv_lt_one_of_one_lt₀ hX
    intro h0; linarith
  simp only [hF]
  rw [e, log_div hp hX0.ne']; ring

end QOU.Observations.LambRealStateSum
