/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.LaplaceCubic.AbsExpNegSubLe
import QOU.Transcendental.MathlibExt.LaplaceCubic.CubicMomentLe
import QOU.Transcendental.MathlibExt.GaussPoly.AbsGaussWindowSubSqrtLe

/-!
# Laplace's method with a cubic remainder, to order `1/√N`

Let `f` be continuous on `[−a, a]` (`a > 0`), and let `κ > 0`, `C ≥ 0` with, for `|x| ≤ a`,

  `|f(x) − κx²/2| ≤ C|x|³`   and   `f(x) ≥ κx²/4`.

Then for every `N > 0`

  `|√N · ∫_{−a}^{a} e^{−N f(x)} dx − √(2π/κ)| ≤ (16C/κ² + 4/(κa)) / √N`.

No smoothness beyond continuity is used: the cubic bound replaces Taylor's theorem, and the
quadratic lower bound replaces a separate tail estimate. (Both follow from `f(0) = f′(0) = 0`,
`f″(0) = κ` and a bound on `f‴` near `0` once `a` is small enough.)

Proof, three explicit pieces:
* `abs_exp_neg_sub_le`: `|e^{−Nf} − e^{−Nκx²/2}| ≤ NC|x|³ e^{−Nκx²/4}` pointwise;
* `integral_cube_mul_exp_neg_mul_sq_le`, reflected to `[−a, 0]`: `∫_{−a}^{a} |x|³ e^{−cx²} ≤ 1/c²`
  with `c = Nκ/4`, so the model error is at most `16C/(Nκ²)`;
* `abs_gauss_window_sub_sqrt_le`: the window Gaussian is within `4/(Nκa)` of `√(2π/(Nκ))`.

The `π` sits in `√(2π/κ)` only: one period per Gaussian, compare
`QOU.EightfoldWay.PeriodWeightGrading`. This is the integral form of the analytic input that
bean `fybg` needs for `hc` in `OneLoopPrefactorInvariance`; the Riemann-sum step from the lattice
sum `Σ_k` to this integral is separate.

Archimedean step: T3 abs_laplace_cubic_le
-/

namespace MathlibExt

open Real MeasureTheory Set intervalIntegral

theorem abs_laplace_cubic_le {f : ℝ → ℝ} {a κ C N : ℝ} (ha : 0 < a) (hκ : 0 < κ) (hC : 0 ≤ C)
    (hN : 0 < N) (hf : ContinuousOn f (Icc (-a) a))
    (hcub : ∀ x ∈ Icc (-a) a, |f x - κ * x ^ 2 / 2| ≤ C * |x| ^ 3)
    (hlow : ∀ x ∈ Icc (-a) a, κ * x ^ 2 / 4 ≤ f x) :
    |Real.sqrt N * (∫ x in (-a)..a, Real.exp (-(N * f x))) - Real.sqrt (2 * π / κ)|
      ≤ (16 * C / κ ^ 2 + 4 / (κ * a)) / Real.sqrt N := by
  have hpi := Real.pi_pos
  have haa : -a ≤ a := by linarith
  have hIcc : uIcc (-a) a = Icc (-a) a := uIcc_of_le haa
  set b : ℝ := N * κ / 2 with hb
  set c : ℝ := N * κ / 4 with hcdef
  have hb0 : 0 < b := by positivity
  have hc0 : 0 < c := by positivity
  -- integrands
  have hFi : IntervalIntegrable (fun x => Real.exp (-(N * f x))) volume (-a) a := by
    apply ContinuousOn.intervalIntegrable
    rw [hIcc]; exact (hf.const_smul N).neg.rexp
  have hGc : Continuous fun x : ℝ => Real.exp (-b * x ^ 2) := by fun_prop
  have hHc : Continuous fun x : ℝ => N * C * (|x| ^ 3 * Real.exp (-c * x ^ 2)) := by fun_prop
  -- pointwise comparison with the Gaussian model
  have hpt : ∀ x ∈ Icc (-a) a,
      |Real.exp (-(N * f x)) - Real.exp (-b * x ^ 2)| ≤ N * C * (|x| ^ 3 * Real.exp (-c * x ^ 2)) := by
    intro x hx
    have h1 : c * x ^ 2 ≤ N * f x := by
      have := mul_le_mul_of_nonneg_left (hlow x hx) hN.le; rw [hcdef]; nlinarith
    have h2 : c * x ^ 2 ≤ b * x ^ 2 := by
      rw [hb, hcdef]; nlinarith [sq_nonneg x, mul_pos hN hκ]
    have key := abs_exp_neg_sub_le h1 h2
    rw [show -(b * x ^ 2) = -b * x ^ 2 by ring, show -(c * x ^ 2) = -c * x ^ 2 by ring] at key
    have h3 : |N * f x - b * x ^ 2| ≤ N * (C * |x| ^ 3) := by
      rw [show N * f x - b * x ^ 2 = N * (f x - κ * x ^ 2 / 2) by rw [hb]; ring, abs_mul,
        abs_of_pos hN]
      exact mul_le_mul_of_nonneg_left (hcub x hx) hN.le
    calc _ ≤ |N * f x - b * x ^ 2| * Real.exp (-c * x ^ 2) := key
      _ ≤ N * (C * |x| ^ 3) * Real.exp (-c * x ^ 2) :=
          mul_le_mul_of_nonneg_right h3 (Real.exp_pos _).le
      _ = _ := by ring
  -- model error
  have hmodel : |(∫ x in (-a)..a, Real.exp (-(N * f x))) - ∫ x in (-a)..a, Real.exp (-b * x ^ 2)|
      ≤ N * C * (∫ x in (-a)..a, |x| ^ 3 * Real.exp (-c * x ^ 2)) := by
    rw [← intervalIntegral.integral_sub hFi (hGc.intervalIntegrable _ _),
      ← intervalIntegral.integral_const_mul]
    have := intervalIntegral.norm_integral_le_of_norm_le (μ := volume)
      (f := fun x => Real.exp (-(N * f x)) - Real.exp (-b * x ^ 2)) haa
      (Filter.Eventually.of_forall fun x hx => hpt x (Ioc_subset_Icc_self hx))
      (hHc.intervalIntegrable _ _)
    simpa [Real.norm_eq_abs, mul_assoc] using this
  -- the absolute cubic moment on `[−a, a]`
  have hhalf : ∫ x in (0:ℝ)..a, |x| ^ 3 * Real.exp (-c * x ^ 2)
      = ∫ x in (0:ℝ)..a, x ^ 3 * Real.exp (-c * x ^ 2) := by
    apply intervalIntegral.integral_congr
    intro x hx
    rw [uIcc_of_le ha.le] at hx
    simp only [abs_of_nonneg hx.1]
  have hmom : ∫ x in (-a)..a, |x| ^ 3 * Real.exp (-c * x ^ 2) ≤ 1 / c ^ 2 := by
    have hHc' : Continuous fun x : ℝ => |x| ^ 3 * Real.exp (-c * x ^ 2) := by fun_prop
    rw [← intervalIntegral.integral_add_adjacent_intervals (b := 0) (hHc'.intervalIntegrable _ _)
      (hHc'.intervalIntegrable _ _)]
    have hneg : ∫ x in (-a)..0, |x| ^ 3 * Real.exp (-c * x ^ 2)
        = ∫ x in (0:ℝ)..a, |x| ^ 3 * Real.exp (-c * x ^ 2) := by
      have := intervalIntegral.integral_comp_neg (a := (0:ℝ)) (b := a)
        (fun x => |x| ^ 3 * Real.exp (-c * x ^ 2))
      simp only [abs_neg, neg_sq, neg_zero] at this
      exact this.symm
    rw [hneg, hhalf]
    have := integral_cube_mul_exp_neg_mul_sq_le (T := a) hc0
    have e : 1 / c ^ 2 = 2 * (1 / (2 * c ^ 2)) := by field_simp
    rw [e]; linarith
  -- window Gaussian
  have hwin := abs_gauss_window_sub_sqrt_le hb0 (neg_lt_zero.mpr ha) ha
  rw [neg_sq, neg_neg] at hwin
  have hwin' : |(∫ x in (-a)..a, Real.exp (-b * x ^ 2)) - √(π / b)| ≤ 2 / (b * a) := by
    have hE : Real.exp (-b * a ^ 2) ≤ 1 := Real.exp_le_one_iff.mpr (by
      have : 0 ≤ b * a ^ 2 := by positivity
      linarith)
    have hba : 0 < b * a := by positivity
    calc _ ≤ _ := hwin
      _ = 2 * Real.exp (-b * a ^ 2) / (b * a) := by ring
      _ ≤ 2 * 1 / (b * a) := by gcongr
      _ = 2 / (b * a) := by ring
  -- combine at scale `1/N`
  have hI : |(∫ x in (-a)..a, Real.exp (-(N * f x))) - √(π / b)|
      ≤ (16 * C / κ ^ 2 + 4 / (κ * a)) / N := by
    have hm := mul_le_mul_of_nonneg_left hmom (by positivity : 0 ≤ N * C)
    have e1 : N * C * (1 / c ^ 2) = 16 * C / κ ^ 2 / N := by rw [hcdef]; field_simp; ring
    have e2 : 2 / (b * a) = 4 / (κ * a) / N := by rw [hb]; field_simp; ring
    calc _ ≤ |(∫ x in (-a)..a, Real.exp (-(N * f x))) - ∫ x in (-a)..a, Real.exp (-b * x ^ 2)|
            + |(∫ x in (-a)..a, Real.exp (-b * x ^ 2)) - √(π / b)| := abs_sub_le _ _ _
      _ ≤ N * C * (1 / c ^ 2) + 2 / (b * a) := add_le_add (hmodel.trans hm) hwin'
      _ = _ := by rw [e1, e2]; ring
  have hsN : 0 < Real.sqrt N := Real.sqrt_pos.mpr hN
  have hroot : Real.sqrt N * √(π / b) = Real.sqrt (2 * π / κ) := by
    rw [← Real.sqrt_mul hN.le, hb]; congr 1; field_simp
  rw [← hroot, ← mul_sub, abs_mul, abs_of_pos hsN]
  calc Real.sqrt N * |(∫ x in (-a)..a, Real.exp (-(N * f x))) - √(π / b)|
      ≤ Real.sqrt N * ((16 * C / κ ^ 2 + 4 / (κ * a)) / N) :=
        mul_le_mul_of_nonneg_left hI hsN.le
    _ = _ := by
        have h := Real.mul_self_sqrt hN.le
        rw [eq_div_iff hsN.ne']
        calc Real.sqrt N * ((16 * C / κ ^ 2 + 4 / (κ * a)) / N) * Real.sqrt N
            = (16 * C / κ ^ 2 + 4 / (κ * a)) * ((Real.sqrt N * Real.sqrt N) / N) := by ring
          _ = _ := by rw [h, div_self hN.ne', mul_one]

end MathlibExt
