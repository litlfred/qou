import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.Fourier.AddCircle
import Mathlib.Analysis.PSeries

/-!
# A Fourier series: `sinh(s(1 − 2x))/sinh s`

One step of the chain in `FigureEightResurgence.lean`.

The difference `f(x) = 1 − 2x − sinh(s(1 − 2x))/sinh s` vanishes at `0` and `1`, and
`f'' = 4s²(f − (1 − 2x))`. Integrating by parts twice gives its Fourier coefficients, which are summable.

Archimedean step: T3 hasSum_sinh_ratio
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- `1 − 2x − sinh(s(1 − 2x))/sinh s = ∑ₙ 2s² sin(2πnx)/(πn(π²n² + s²))` for `0 ≤ x < 1`. -/
theorem hasSum_sinh_ratio {s : ℝ} (hs : 0 < s) {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x < 1) :
    HasSum (fun n : ℕ => 2 * s ^ 2 * Real.sin (2 * Real.pi * n * x) /
      (Real.pi * n * (Real.pi ^ 2 * n ^ 2 + s ^ 2)))
      (1 - 2 * x - Real.sinh (s * (1 - 2 * x)) / Real.sinh s) := by
  have hS : (Real.sinh s : ℂ) ≠ 0 := by exact_mod_cast (Real.sinh_pos_iff.2 hs).ne'
  have hpi : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  let f : ℝ → ℂ := fun x => 1 - 2 * x - sinh (s * (1 - 2 * x)) / Real.sinh s
  let f1 : ℝ → ℂ := fun x => -2 + 2 * s * cosh (s * (1 - 2 * x)) / Real.sinh s
  let f2 : ℝ → ℂ := fun x => 4 * s ^ 2 * f x - 4 * s ^ 2 * (1 - 2 * x)
  have d0 : ∀ x : ℝ, HasDerivAt (fun x : ℝ => (s : ℂ) * (1 - 2 * x)) (-(2 * s)) x := fun x => by
    have := (((ofRealCLM.hasDerivAt (x := x)).const_mul (2 : ℂ)).const_sub 1).const_mul (s : ℂ)
    refine this.congr_deriv ?_
    simp; ring
  have dg : ∀ x : ℝ, HasDerivAt (fun x : ℝ => (1 - 2 * x : ℂ)) (-2) x := fun x => by
    have := ((ofRealCLM.hasDerivAt (x := x)).const_mul (2 : ℂ)).const_sub 1
    exact this.congr_deriv (by simp)
  have d1 : ∀ x, HasDerivAt f (f1 x) x := fun x => by
    refine ((dg x).sub (((hasDerivAt_sinh _).comp x (d0 x)).div_const (Real.sinh s : ℂ))).congr_deriv ?_
    simp only [f1]; ring
  have d2 : ∀ x, HasDerivAt f1 (f2 x) x := fun x => by
    refine (((((hasDerivAt_cosh _).comp x (d0 x)).const_mul (2 * s : ℂ)).div_const (Real.sinh s : ℂ)).const_add (-2)).congr_deriv ?_
    simp only [f2, f]; ring
  have cf : Continuous f := continuous_iff_continuousAt.2 fun x => (d1 x).continuousAt
  have cf1 : Continuous f1 := continuous_iff_continuousAt.2 fun x => (d2 x).continuousAt
  have cf2 : Continuous f2 := by
    simp only [f2]
    exact (continuous_const.mul cf).sub (by fun_prop)
  have e01 : f 0 = 0 ∧ f 1 = 0 := by
    have hm : (s : ℂ) * (1 - 2 * ((1 : ℝ) : ℂ)) = -s := by push_cast; ring
    refine ⟨?_, ?_⟩
    · simp only [f]
      rw [ofReal_zero, mul_zero, sub_zero, mul_one, ← ofReal_sinh, div_self hS, sub_self]
    · simp only [f]
      rw [hm, sinh_neg, ← ofReal_sinh, neg_div, div_self hS]; push_cast; ring
  have e11 : f1 1 = f1 0 := by
    have hm : (s : ℂ) * (1 - 2 * ((1 : ℝ) : ℂ)) = -s := by push_cast; ring
    simp only [f1]
    rw [hm, cosh_neg, ofReal_zero, mul_zero, sub_zero, mul_one]
  -- the coefficients
  let C : (ℝ → ℂ) → ℤ → ℂ := fun g n => fourierCoeffOn (zero_lt_one' ℝ) g n
  have ibp : ∀ (g g' : ℝ → ℂ) (n : ℤ), n ≠ 0 → (∀ x, HasDerivAt g (g' x) x) → Continuous g' →
      C g n = 1 / (-2 * Real.pi * I * n) * ((g 1 - g 0) - C g' n) := fun g g' n hn h1 h2 => by
    have := fourierCoeffOn_of_hasDerivAt (zero_lt_one' ℝ) hn (fun x _ => h1 x) (h2.intervalIntegrable _ _)
    simp only [C]
    rw [this]; simp
  have lin : ∀ (n : ℤ), C f2 n = 4 * s ^ 2 * C f n - 4 * s ^ 2 * C (fun x : ℝ => 1 - 2 * x) n := fun n => by
    simp only [C, fourierCoeffOn_eq_integral, f2]
    have c1 : Continuous fun x : ℝ => fourier (-n) (x : AddCircle ((1 : ℝ) - 0)) :=
      (map_continuous _).comp (AddCircle.continuous_mk' _)
    have i1 : IntervalIntegrable (fun x : ℝ => fourier (-n) (x : AddCircle ((1 : ℝ) - 0)) • f x) volume 0 1 :=
      (c1.smul cf).intervalIntegrable _ _
    have i2 : IntervalIntegrable (fun x : ℝ => fourier (-n) (x : AddCircle ((1 : ℝ) - 0)) • (1 - 2 * x : ℂ))
      volume 0 1 := (c1.smul (by fun_prop)).intervalIntegrable _ _
    have : ∀ x : ℝ, fourier (-n) (x : AddCircle ((1 : ℝ) - 0)) • (4 * s ^ 2 * f x - 4 * s ^ 2 * (1 - 2 * x) : ℂ) =
        4 * s ^ 2 * (fourier (-n) (x : AddCircle ((1 : ℝ) - 0)) • f x) -
          4 * s ^ 2 * (fourier (-n) (x : AddCircle ((1 : ℝ) - 0)) • (1 - 2 * x : ℂ)) := fun x => by
      simp only [smul_eq_mul]; ring
    simp only [this]
    rw [intervalIntegral.integral_sub (i1.const_mul _) (i2.const_mul _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, smul_sub]
    simp
  have cc : ∀ (n : ℤ), n ≠ 0 → ∀ c : ℂ, C (fun _ => c) n = 0 := fun n hn c => by
    have h0 : C (fun _ => 0) n = 0 := by simp only [C, fourierCoeffOn_eq_integral]; simp
    rw [ibp (fun _ => c) (fun _ => 0) n hn (fun x => hasDerivAt_const _ _) continuous_const, h0]; simp
  have hc : ∀ n : ℤ, n ≠ 0 → C f n = s ^ 2 / (Real.pi * I * n * (Real.pi ^ 2 * n ^ 2 + s ^ 2)) := fun n hn => by
    have hn' : (n : ℂ) ≠ 0 := by exact_mod_cast hn
    have k1 := ibp f f1 n hn d1 cf1
    have k2 := ibp f1 f2 n hn d2 cf2
    have k3 := ibp (fun x : ℝ => (1 - 2 * x : ℂ)) (fun _ => -2) n hn dg continuous_const
    rw [cc n hn] at k3
    rw [e01.1, e01.2, sub_zero, zero_sub] at k1
    rw [e11, sub_self, zero_sub, lin] at k2
    have hD : (Real.pi ^ 2 * n ^ 2 + s ^ 2 : ℂ) ≠ 0 := by
      have : (0 : ℝ) < Real.pi ^ 2 * (n : ℝ) ^ 2 + s ^ 2 := by positivity
      exact_mod_cast this.ne'
    have hg : C (fun x : ℝ => (1 - 2 * x : ℂ)) n = 1 / (Real.pi * I * n) := by
      rw [k3]; push_cast; field_simp; ring
    rw [k2, hg] at k1
    have hI := I_sq
    rw [eq_div_iff (by simp [hpi, hn', hD, I_ne_zero])]
    have k4 : C f n * (Real.pi ^ 2 * n ^ 2) * 4 * I ^ 2 = 4 * s ^ 2 * C f n - 4 * s ^ 2 * (1 / (Real.pi * I * n)) := by
      have := congrArg (fun z => z * ((Real.pi * n) ^ 2 * 4 * I ^ 2)) k1
      rw [show C f n * (Real.pi ^ 2 * n ^ 2) * 4 * I ^ 2 = C f n * ((Real.pi * n) ^ 2 * 4 * I ^ 2) by ring, this]
      field_simp
      ring
    rw [hI] at k4
    have k5 : C f n * (Real.pi ^ 2 * n ^ 2 + s ^ 2) = s ^ 2 * (1 / (Real.pi * I * n)) := by
      linear_combination -(1 / 4) * k4
    calc _ = C f n * (Real.pi ^ 2 * n ^ 2 + s ^ 2) * (Real.pi * I * n) := by ring
      _ = _ := by rw [k5]; field_simp
  -- the function on the circle
  haveI : Fact (0 < (1 : ℝ)) := ⟨zero_lt_one⟩
  let Fc : C(AddCircle (1 : ℝ), ℂ) := ⟨AddCircle.liftIco 1 0 f,
    AddCircle.liftIco_zero_continuous (by rw [e01.1, e01.2]) cf.continuousOn⟩
  have co : ∀ n, fourierCoeff Fc n = C f n := fun n => by
    have := fourierCoeff_liftIco_eq (T := 1) (a := 0) f n
    simp only [C]
    convert this using 2
    · simp
  have sm : Summable (fourierCoeff Fc) := by
    have h2 : Summable fun n : ℤ => s ^ 2 / Real.pi ^ 3 * (1 / |(n : ℝ)| ^ (2 : ℝ)) :=
      (Real.summable_one_div_int_pow.2 (by norm_num : 1 < 2) |>.congr fun n => by
        rw [← sq_abs]; norm_cast).mul_left _
    refine Summable.of_norm_bounded_eventually h2 ?_
    refine (Set.finite_singleton (0 : ℤ)).subset fun n hn => ?_
    by_contra h0
    apply hn
    have h0' : n ≠ 0 := h0
    have a1 : 1 ≤ |(n : ℝ)| := by exact_mod_cast Int.one_le_abs h0'
    show ‖fourierCoeff Fc n‖ ≤ s ^ 2 / Real.pi ^ 3 * (1 / |(n : ℝ)| ^ (2 : ℝ))
    rw [co, hc n h0', norm_div, norm_mul, norm_mul, norm_mul, norm_I, mul_one, norm_pow, norm_real,
      norm_real, Real.norm_of_nonneg hs.le, Real.norm_of_nonneg Real.pi_pos.le, norm_intCast]
    have : ‖(Real.pi ^ 2 * n ^ 2 + s ^ 2 : ℂ)‖ = Real.pi ^ 2 * |(n : ℝ)| ^ 2 + s ^ 2 := by
      rw [show (Real.pi ^ 2 * n ^ 2 + s ^ 2 : ℂ) = ((Real.pi ^ 2 * (n : ℝ) ^ 2 + s ^ 2 : ℝ) : ℂ) by push_cast; rfl,
        norm_real, Real.norm_of_nonneg (by positivity), sq_abs]
    rw [this, div_mul_div_comm, mul_one, Real.rpow_two]
    refine div_le_div_of_nonneg_left (by positivity) (by positivity) ?_
    have := Real.pi_pos
    calc _ = Real.pi * 1 * (Real.pi ^ 2 * |(n : ℝ)| ^ 2) := by ring
      _ ≤ _ := by gcongr; linarith [sq_nonneg s]
  have pt : ∀ y : ℝ, 0 ≤ y → y ≤ 1 → HasSum (fun n : ℤ => C f n * exp (2 * Real.pi * I * n * y)) (f y) := by
    intro y h0 h1
    have h := has_pointwise_sum_fourier_series_of_summable sm (y : AddCircle (1 : ℝ))
    have e : Fc (y : AddCircle (1 : ℝ)) = f y := by
      rcases h1.lt_or_eq with h1 | rfl
      · show AddCircle.liftIco 1 0 f y = f y
        exact AddCircle.liftIco_zero_coe_apply (f := f) ⟨h0, h1⟩
      · have : ((1 : ℝ) : AddCircle (1 : ℝ)) = ((0 : ℝ) : AddCircle (1 : ℝ)) := by simp
        rw [this, e01.2, ← e01.1]
        show AddCircle.liftIco 1 0 f ((0 : ℝ) : AddCircle (1 : ℝ)) = f 0
        exact AddCircle.liftIco_zero_coe_apply (f := f) ⟨le_rfl, zero_lt_one⟩
    rw [e] at h
    refine h.congr_fun fun n => ?_
    rw [co, fourier_coe_apply, smul_eq_mul]; simp
  have rfl' : f (1 - x) = -f x := by
    simp only [f]
    rw [show (s : ℂ) * (1 - 2 * ((1 - x : ℝ) : ℂ)) = -(s * (1 - 2 * x)) by push_cast; ring, sinh_neg]
    push_cast; ring
  have odd : HasSum (fun n : ℤ => C f n * (I * sin (2 * Real.pi * n * x))) (f x) := by
    have h := ((pt x hx0 hx1.le).sub (pt (1 - x) (by linarith) (by linarith))).div_const 2
    rw [rfl', show (f x - -f x) / 2 = f x by ring] at h
    refine h.congr_fun fun n => ?_
    have e1 : exp (2 * Real.pi * I * n * ((1 - x : ℝ) : ℂ)) = exp (-(2 * Real.pi * n * x) * I) := by
      rw [show 2 * Real.pi * I * n * ((1 - x : ℝ) : ℂ) = n * (2 * Real.pi * I) + -(2 * Real.pi * n * x) * I by
        push_cast; ring, exp_add, exp_int_mul_two_pi_mul_I, one_mul]
    rw [e1, show 2 * Real.pi * I * n * x = (2 * Real.pi * n * x) * I by ring, sin]
    linear_combination (C f n * (exp (-(2 * Real.pi * n * x) * I) - exp (2 * Real.pi * n * x * I)) / 2) * I_sq
  have nat := odd.nat_add_neg
  rw [Int.cast_zero, mul_zero, zero_mul, sin_zero, mul_zero, mul_zero, add_zero] at nat
  have key : HasSum (fun n : ℕ => ((2 * s ^ 2 * Real.sin (2 * Real.pi * n * x) /
      (Real.pi * n * (Real.pi ^ 2 * n ^ 2 + s ^ 2)) : ℝ) : ℂ))
      ((1 - 2 * x - Real.sinh (s * (1 - 2 * x)) / Real.sinh s : ℝ) : ℂ) := by
    have ef : ((1 - 2 * x - Real.sinh (s * (1 - 2 * x)) / Real.sinh s : ℝ) : ℂ) = f x := by
      simp only [f]; push_cast; rfl
    rw [ef]
    refine nat.congr_fun fun n => ?_
    rcases eq_or_ne n 0 with rfl | hn
    · simp
    have hn' : (n : ℂ) ≠ 0 := by exact_mod_cast hn
    have hD : (Real.pi ^ 2 * n ^ 2 + s ^ 2 : ℂ) ≠ 0 := by
      have : (0 : ℝ) < Real.pi ^ 2 * (n : ℝ) ^ 2 + s ^ 2 := by positivity
      exact_mod_cast this.ne'
    rw [hc n (by exact_mod_cast hn), hc (-n) (by simpa using hn)]
    push_cast
    rw [show 2 * (Real.pi : ℂ) * -n * x = -(2 * Real.pi * n * x) by ring, sin_neg, neg_sq]
    field_simp
    ring
  exact_mod_cast key

end QOU.QCalculus.FigureEightResurgence
