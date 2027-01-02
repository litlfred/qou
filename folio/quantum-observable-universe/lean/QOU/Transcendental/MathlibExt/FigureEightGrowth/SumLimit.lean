import QOU.Transcendental.MathlibExt.FigureEightGrowth.SumLimit.SqrtMulExpNeg

/-!
# The limit of the sum

Laplace's method on the left edge, and the error from the other three.

Source: H. Murakami, *The colored Jones polynomial, the Chern–Simons invariant, and the Reidemeister
torsion of the figure-eight knot* [murakami-h2011]. The proof here is not the one of the source,
which uses an integral of the quantum dilogarithm.

Archimedean step: T3 sum_asymptotics
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

/-- **The sum.** -/
theorem sum_asymptotics (hu : 0 < u) (hu1 : 2 * Real.cosh u < 3) :
    Tendsto (fun N : ℕ => (∑ k ∈ Finset.range N, interp u (xiOf u / N) (k * (xiOf u / N))) *
        exp (-(N * rateB u * growthG u (2 * Real.pi - saddleAngle u))) / √N) atTop
      (𝓝 (rateB u * (halfSinhInv u *
        (2 * Real.pi / ((2 * Real.sin (saddleAngle u) : ℝ) * rateB u)) ^ (1 / 2 : ℂ)))) := by
  have hpi := Real.pi_pos
  have hp := xiOf_norm_pos hu
  have hM := growthG_max_gt hu hu1
  set G₀ := growthG u (2 * Real.pi - saddleAngle u) with hG0
  set δ := min (2 * Real.pi * G₀ - 4 * Real.pi ^ 2 * u) (Real.pi ^ 2 * u / 2) / 2 with hδ
  have hδ0 : 0 < δ := by
    have a : 0 < 2 * Real.pi * G₀ - 4 * Real.pi ^ 2 * u := by nlinarith
    have b : 0 < Real.pi ^ 2 * u / 2 := by positivity
    rw [hδ]; exact half_pos (lt_min a b)
  have hδ1 : 2 * δ ≤ 2 * Real.pi * G₀ - 4 * Real.pi ^ 2 * u := by
    rw [hδ, mul_div_cancel₀ _ two_ne_zero]; exact min_le_left _ _
  have hδ2 : 2 * δ ≤ Real.pi ^ 2 * u / 2 := by
    rw [hδ, mul_div_cancel₀ _ two_ne_zero]; exact min_le_right _ _
  obtain ⟨K, hK, hh⟩ := horizontal_edges hu hu1 hδ0
  have hr := right_edge hu hu1 hδ0
  have hx0 : xiOf u ≠ 0 := norm_pos_iff.1 hp
  set R : ℕ → ℂ := fun N => (∫ x : ℝ in (0:ℝ)..(2 * u), sumKernel u N (x + (0:ℝ) * I)) -
    (∫ x : ℝ in (0:ℝ)..(2 * u), sumKernel u N (x + (2 * Real.pi : ℝ) * I)) +
    I * (∫ y : ℝ in (0:ℝ)..(2 * Real.pi), sumKernel u N ((2 * u : ℝ) + y * I)) with hR
  have hd : 0 < δ / ‖xiOf u‖ ^ 2 := by positivity
  have hsmall : Tendsto (fun N : ℕ => -(1 / xiOf u) * (√N * (R N * exp (-(N * rateB u * G₀)))))
      atTop (𝓝 0) := by
    rw [← mul_zero (-(1 / xiOf u))]
    refine Tendsto.const_mul _ ?_
    refine squeeze_zero_norm' ?_ (sqrt_mul_exp_neg (K := K * (2 * u) + K * (2 * u) + 2 *
        (2 * Real.pi)) hd)
    filter_upwards [hh, hr] with N h1 h2
    have hn : 0 ≤ N / ‖xiOf u‖ ^ 2 := by positivity
    set E := Real.exp (N / ‖xiOf u‖ ^ 2 * (2 * Real.pi * G₀ - δ)) with hE
    have b1 : ∀ x ∈ Icc 0 (2 * u), ‖sumKernel u N x‖ ≤ K * E ∧
        ‖sumKernel u N (x + 2 * Real.pi * I)‖ ≤ K * E := fun x hx => by
      have : Real.exp (N / ‖xiOf u‖ ^ 2 * (4 * Real.pi ^ 2 * u + δ)) ≤ E :=
        Real.exp_le_exp.2 (mul_le_mul_of_nonneg_left (by linarith) hn)
      have h3 := mul_le_mul_of_nonneg_left this hK.le
      exact ⟨(h1 x hx).1.trans h3, (h1 x hx).2.trans h3⟩
    have b2 : ∀ y ∈ Icc 0 (2 * Real.pi), ‖sumKernel u N ((2 * u : ℝ) + y * I)‖ ≤ 2 * E :=
        fun y hy => by
      refine (h2 y hy).trans (mul_le_mul_of_nonneg_left ?_ two_pos.le)
      exact Real.exp_le_exp.2 (mul_le_mul_of_nonneg_left (by linarith) hn)
    have i1 := intervalIntegral.norm_integral_le_of_norm_le_const (a := 0) (b := 2 * u) (C := K * E)
      (f := fun x : ℝ => sumKernel u N (x + (0:ℝ) * I)) fun x hx => by
        rw [uIoc_of_le (by linarith)] at hx
        simpa using (b1 x ⟨hx.1.le, hx.2⟩).1
    have i2 := intervalIntegral.norm_integral_le_of_norm_le_const (a := 0) (b := 2 * u) (C := K * E)
      (f := fun x : ℝ => sumKernel u N (x + (2 * Real.pi : ℝ) * I)) fun x hx => by
        rw [uIoc_of_le (by linarith)] at hx
        simpa using (b1 x ⟨hx.1.le, hx.2⟩).2
    have i3 := intervalIntegral.norm_integral_le_of_norm_le_const (a := 0) (b := 2 * Real.pi)
        (C := 2 * E)
      (f := fun y : ℝ => sumKernel u N ((2 * u : ℝ) + y * I)) fun x hx => by
        rw [uIoc_of_le (by linarith)] at hx
        exact b2 x ⟨hx.1.le, hx.2⟩
    rw [sub_zero, abs_of_pos (by linarith)] at i1 i2 i3
    have hRn : ‖R N‖ ≤ (K * (2 * u) + K * (2 * u) + 2 * (2 * Real.pi)) * E := by
      rw [hR]
      refine (norm_add_le _ _).trans ((add_le_add (norm_sub_le _ _) (norm_mul_le _ _)).trans ?_)
      rw [Complex.norm_I, one_mul]; linarith
    have hEn : E * ‖exp (-(N * rateB u * G₀))‖ = Real.exp (-(δ / ‖xiOf u‖ ^ 2 * N)) := by
      rw [Complex.exp_neg, norm_inv, norm_growth_factor, hE, ← Real.exp_neg,
          ← Real.exp_add]; congr 1; ring
    rw [norm_mul, norm_mul, Complex.norm_real, Real.norm_of_nonneg (Real.sqrt_nonneg _), ← hEn]
    calc _ ≤ √(N : ℝ) * ((K * (2 * u) + K * (2 * u) + 2 * (2 * Real.pi)) * E *
        ‖exp (-(N * rateB u * G₀))‖) := by
          gcongr
      _ = _ := by ring
  have h := ((left_edge hu hu1).const_mul (rateB u)).add hsmall
  rw [add_zero] at h
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with N hN
  have hNc : (√N : ℂ) ≠ 0 := by
    have : 0 < √(N : ℝ) := Real.sqrt_pos.2 (by exact_mod_cast hN)
    exact_mod_cast this.ne'
  have hsq : (√N : ℂ) * √N = N := by
    rw [← Complex.ofReal_mul, Real.mul_self_sqrt (Nat.cast_nonneg N)]; simp
  rw [sum_interp_eq hu hN]
  have hRe : rectInt (sumKernel u N) 0 (2 * u) 0 (2 * Real.pi) =
      R N - I * ∫ y in (0 : ℝ)..(2 * Real.pi), sumKernel u N (y * I) := by
    unfold rectInt; simp only [hR, Complex.ofReal_zero, zero_add]
  rw [hRe, eq_div_iff hNc, rateB]
  generalize exp (-(N * (I / xiOf u) * G₀)) = X
  generalize (∫ y in (0 : ℝ)..(2 * Real.pi), sumKernel u N (y * I)) = Y
  linear_combination (I / xiOf u * Y * X - 1 / xiOf u * R N * X) * hsq

end MathlibExt.FigureEightGrowth
