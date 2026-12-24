import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.MeasureTheory.Function.JacobianOneDim
import Mathlib.Analysis.Calculus.Deriv.Mul

/-!
# The Coulomb dipole resolvent: `energy_cov`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 energy_cov
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- The change of variable `k = p²(1/y² − 1)` from the photon energy to `y = p/κ`, for any norm `N` and any matrix element `M(κ)`. -/
theorem energy_cov (N : ℝ) (M : ℝ → ℝ) {p ε : ℝ} (hp : 0 < p) (hε : 0 < ε) (hε1 : ε < 1) :
    p * ∫ k in (0:ℝ)..p ^ 2 * (1 / ε ^ 2 - 1), (N - k * M (√(p ^ 2 + k)))
      = ∫ y in ε..1, 2 * p ^ 3 / y ^ 3 * (N - ((p / y) ^ 2 - p ^ 2) * M (p / y)) := by
  set f : ℝ → ℝ := fun y => p ^ 2 * (1 / y ^ 2 - 1) with hf
  have hK : 0 ≤ p ^ 2 * (1 / ε ^ 2 - 1) := by
    have : 1 ≤ 1 / ε ^ 2 := by rw [le_div_iff₀ (by positivity)]; nlinarith
    exact mul_nonneg (by positivity) (by linarith)
  have hd : ∀ y ∈ Ioo ε 1, HasDerivWithinAt f (-(2 * p ^ 2 / y ^ 3)) (Ioo ε 1) y := by
    intro y hy
    have hy0 : y ≠ 0 := (hε.trans hy.1).ne'
    have h := (((hasDerivAt_pow 2 y).inv (pow_ne_zero 2 hy0)).sub_const 1).const_mul (p ^ 2)
    have h' : HasDerivAt f (-(2 * p ^ 2 / y ^ 3)) y := by
      convert h using 1
      · funext z; simp [hf]
      · field_simp; norm_num
    exact h'.hasDerivWithinAt
  have hsqrt : ∀ y ∈ Ioo ε 1, √(p ^ 2 + f y) = p / y := by
    intro y hy
    have hy0 : 0 < y := hε.trans hy.1
    rw [show p ^ 2 + f y = (p / y) ^ 2 by simp only [hf]; field_simp; ring]
    exact Real.sqrt_sq (by positivity)
  have hinj : InjOn f (Ioo ε 1) := by
    intro a ha b hb hab
    have := (hsqrt a ha).symm.trans ((congrArg (fun z => √(p ^ 2 + z)) hab).trans (hsqrt b hb))
    have ha0 : a ≠ 0 := (hε.trans ha.1).ne'
    have hb0 : b ≠ 0 := (hε.trans hb.1).ne'
    field_simp at this
    exact this.symm
  have himg : f '' Ioo ε 1 = Ioo 0 (p ^ 2 * (1 / ε ^ 2 - 1)) := by
    ext k
    constructor
    · rintro ⟨y, hy, rfl⟩
      have hy0 : 0 < y := hε.trans hy.1
      have h1 : 1 < 1 / y ^ 2 := by rw [lt_div_iff₀ (by positivity)]; nlinarith [hy.2]
      have h2 : 1 / y ^ 2 < 1 / ε ^ 2 := by
        apply one_div_lt_one_div_of_lt (by positivity); nlinarith [hy.1]
      exact ⟨mul_pos (by positivity) (by linarith),
        mul_lt_mul_of_pos_left (by linarith) (by positivity)⟩
    · rintro ⟨h0, h1⟩
      have hs : 0 < √(p ^ 2 + k) := Real.sqrt_pos.2 (by positivity)
      have hsq : √(p ^ 2 + k) ^ 2 = p ^ 2 + k := Real.sq_sqrt (by positivity)
      refine ⟨p / √(p ^ 2 + k), ⟨?_, ?_⟩, ?_⟩
      · rw [lt_div_iff₀ hs]
        have h2 : (ε * √(p ^ 2 + k)) ^ 2 < p ^ 2 := by
          rw [mul_pow, hsq]
          have : ε ^ 2 * (p ^ 2 * (1 / ε ^ 2 - 1)) = p ^ 2 - ε ^ 2 * p ^ 2 := by field_simp
          nlinarith [mul_lt_mul_of_pos_left h1 (by positivity : 0 < ε ^ 2)]
        exact lt_of_pow_lt_pow_left₀ 2 hp.le h2
      · rw [div_lt_one hs]
        exact lt_of_pow_lt_pow_left₀ 2 hs.le (by rw [hsq]; linarith)
      · simp only [hf]
        rw [div_pow, hsq]
        have : p ^ 2 + k ≠ 0 := by positivity
        field_simp; ring
  rw [intervalIntegral.integral_of_le hK, intervalIntegral.integral_of_le hε1.le,
    integral_Ioc_eq_integral_Ioo, integral_Ioc_eq_integral_Ioo, ← himg,
    integral_image_eq_integral_abs_deriv_smul measurableSet_Ioo hd hinj,
    ← MeasureTheory.integral_const_mul]
  refine setIntegral_congr_fun measurableSet_Ioo fun y hy => ?_
  have hy0 : 0 < y := hε.trans hy.1
  have hfy : f y = (p / y) ^ 2 - p ^ 2 := by simp only [hf]; field_simp
  rw [hsqrt y hy, hfy, abs_neg, abs_of_pos (by positivity), smul_eq_mul]
  ring

end QOU.Observations.CoulombDipoleResolvent
