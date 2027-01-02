import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.LeadingTerm.LeadCNeZero

/-!
# The leading term: `jones_limit`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `jones_limit`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41)

namespace MathlibExt.MurakamiYokota

/-- **The asymptotics of the colored Jones polynomial of the figure-eight knot** for small `u` with
positive real part. -/
theorem jones_limit {u : ℂ} {δ : ℝ} (hδ : 0 < δ) (hd : SmallData u δ) :
    Tendsto (fun N : ℕ => coloredJones41 (exp (xiC u / N)) N *
      exp (-(N * (expoC u (saddle u) / xiC u))) / √N) atTop (𝓝 (leadC u)) := by
  obtain ⟨K, d, hK, hd0, hJ⟩ := jones_sub_integral hδ hd
  have h1 := (integral_limit hδ hd).const_mul (I / xiC u)
  have h2 : Tendsto (fun N : ℕ => (coloredJones41 (exp (xiC u / N)) N - N / xiC u *
      (I * ∫ y in (3 : ℝ)..(xiC u).im, kernelC u N ((saddle u).re + y * I))) *
        exp (-(N * (expoC u (saddle u) / xiC u))) / √N) atTop (𝓝 0) := by
    refine squeeze_zero_norm' ?_ (sqrt_mul_exp_neg (K := K) hd0)
    filter_upwards [hJ, eventually_gt_atTop 0] with N hN h0
    have h0' : (0 : ℝ) < N := by exact_mod_cast h0
    have hq : 0 < √(N : ℝ) := Real.sqrt_pos.2 h0'
    have hqq : √(N : ℝ) * √(N : ℝ) = N := Real.mul_self_sqrt h0'.le
    have e1 : ‖exp (-(N * (expoC u (saddle u) / xiC u)))‖ =
        Real.exp (-(N * rateC u (saddle u))) := by
      rw [norm_exp, Complex.neg_re, ← Complex.ofReal_natCast, Complex.re_ofReal_mul]; rfl
    rw [norm_div, norm_mul, e1, Complex.norm_real, Real.norm_of_nonneg hq.le, div_le_iff₀ hq]
    refine (mul_le_mul_of_nonneg_right hN.2 (Real.exp_pos _).le).trans (le_of_eq ?_)
    rw [mul_assoc, ← Real.exp_add, show N * (rateC u (saddle u) - d) + -(N * rateC u (saddle u)) =
      -(d * N) by ring]
    linear_combination -K * Real.exp (-(d * N)) * hqq
  have h3 := h1.add h2
  rw [add_zero] at h3
  refine h3.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with N h0
  have h0' : (0 : ℝ) < N := by exact_mod_cast h0
  have hq : ((√(N : ℝ) : ℝ) : ℂ) ≠ 0 := by exact_mod_cast (Real.sqrt_pos.2 h0').ne'
  have hqq : ((√(N : ℝ) : ℝ) : ℂ) * ((√(N : ℝ) : ℝ) : ℂ) = N := by
    exact_mod_cast Real.mul_self_sqrt h0'.le
  rw [eq_div_iff hq, add_mul, div_mul_cancel₀ _ hq]
  linear_combination I / xiC u * exp (-(N * (expoC u (saddle u) / xiC u))) *
    (∫ y in (3 : ℝ)..(xiC u).im, kernelC u N ((saddle u).re + y * I)) * hqq

end MathlibExt.MurakamiYokota
