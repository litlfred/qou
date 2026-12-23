import QOU.Observations.CoulombFineStructure
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral

/-!
# QOU.Transcendental.Observations.CoulombRadialIntegralReal — the radial integrals over `ℝ`

`QOU.Observations.CoulombRadialIntegral` and `CoulombContact` are stated for any functional that
integrates by parts (`IsRadialIntegral`, `IsBoundaryIntegral`). The integral itself is analytic and
kept here, behind the transcendental boundary: for `a > −1` and `c > 0`,

  `radialReal a c Q = ∫₀^∞ r^a e^{−cr} Q(r) dr`

is such a functional (`isRadialIntegral_real`, `isBoundaryIntegral_real`) with `radialReal a c 1 ≠ 0`
(`radialReal_one_pos`). So the averages proved there are the averages of the hydrogen states, and
the hypotheses are not vacuous. The integration-by-parts rule is the recurrence of the Gamma
function.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombRadialIntegralReal

open Polynomial MeasureTheory Set Real QOU.Observations.CoulombRadialLadder

theorem integrableOn_pow {a c : ℝ} (ha : -1 < a) (hc : 0 < c) (k : ℕ) :
    IntegrableOn (fun r : ℝ => r ^ a * rexp (-(c * r)) * r ^ k) (Ioi 0) := by
  have h := integrableOn_rpow_mul_exp_neg_mul_rpow (s := a + k) (p := 1) (b := c)
    (by have : (0 : ℝ) ≤ k := k.cast_nonneg
        linarith) le_rfl hc
  refine h.congr_fun (fun r hr => ?_) measurableSet_Ioi
  have hr' : (0 : ℝ) < r := hr
  simp only [rpow_one, neg_mul]
  rw [rpow_add hr', rpow_natCast]; ring

theorem integral_pow {a c : ℝ} (ha : -1 < a) (hc : 0 < c) (k : ℕ) :
    ∫ r in Ioi (0 : ℝ), r ^ a * rexp (-(c * r)) * r ^ k
      = (1 / c) ^ (a + k + 1) * Gamma (a + k + 1) := by
  have h := integral_rpow_mul_exp_neg_mul_Ioi (a := a + k + 1) (r := c)
    (by have : (0 : ℝ) ≤ k := k.cast_nonneg
        linarith) hc
  rw [← h]
  refine setIntegral_congr_fun measurableSet_Ioi fun r hr => ?_
  have hr' : (0 : ℝ) < r := hr
  rw [add_sub_cancel_right, rpow_add hr', rpow_natCast]; ring

theorem integrableOn_eval {a c : ℝ} (ha : -1 < a) (hc : 0 < c) (Q : ℝ[X]) :
    IntegrableOn (fun r : ℝ => r ^ a * rexp (-(c * r)) * Q.eval r) (Ioi 0) := by
  induction Q using Polynomial.induction_on' with
  | add P Q hP hQ => simpa only [eval_add, mul_add] using hP.add hQ
  | monomial k q =>
    refine IntegrableOn.congr_fun (Integrable.const_mul (integrableOn_pow ha hc k) q)
      (fun r _ => ?_) measurableSet_Ioi
    simp only [eval_monomial]; ring

/-- `Q ↦ ∫₀^∞ r^a e^{−cr} Q(r) dr`. -/
noncomputable def radialReal {a c : ℝ} (ha : -1 < a) (hc : 0 < c) : ℝ[X] →ₗ[ℝ] ℝ where
  toFun Q := ∫ r in Ioi (0 : ℝ), r ^ a * rexp (-(c * r)) * Q.eval r
  map_add' P Q := by
    simp only [eval_add, mul_add]
    exact integral_add (integrableOn_eval ha hc P) (integrableOn_eval ha hc Q)
  map_smul' q P := by
    simp only [smul_eq_C_mul, eval_mul, eval_C, smul_eq_mul, RingHom.id_apply]
    rw [← integral_const_mul]
    exact integral_congr_ae (Filter.Eventually.of_forall fun r => by simp only; ring)

theorem radialReal_X_pow {a c : ℝ} (ha : -1 < a) (hc : 0 < c) (k : ℕ) :
    radialReal ha hc (X ^ k) = (1 / c) ^ (a + k + 1) * Gamma (a + k + 1) := by
  rw [← integral_pow ha hc k]
  simp only [radialReal, LinearMap.coe_mk, AddHom.coe_mk, eval_pow, eval_X]

/-- The Gamma recurrence, on moments. -/
theorem radialReal_moment {a c : ℝ} (ha : -1 < a) (hc : 0 < c) (k : ℕ) :
    c * radialReal ha hc (X ^ (k + 1)) = (a + 1 + k) * radialReal ha hc (X ^ k) := by
  have hk : (0 : ℝ) < a + k + 1 := by have : (0 : ℝ) ≤ k := k.cast_nonneg
                                      linarith
  have hc' : (0 : ℝ) < 1 / c := one_div_pos.2 hc
  rw [radialReal_X_pow, radialReal_X_pow]
  have e : a + ((k + 1 : ℕ) : ℝ) + 1 = (a + k + 1) + 1 := by push_cast; ring
  rw [e, Gamma_add_one hk.ne', rpow_add_one hc'.ne']
  field_simp
  ring

/-- **The integral satisfies the rule** of `CoulombRadialIntegral`. -/
theorem isRadialIntegral_real {a c : ℝ} (ha : -1 < a) (hc : 0 < c) :
    IsRadialIntegral a c (radialReal ha hc) := by
  intro Q
  induction Q using Polynomial.induction_on' with
  | add P Q hP hQ =>
    rw [← add_zero (0 : ℝ)]
    nth_rewrite 1 [← hP]
    rw [← hQ, ← map_add]
    congr 1
    rw [derivative_add]; ring
  | monomial k q =>
    have h := radialReal_moment ha hc k
    have e : X * derivative (monomial k q) + (C (a + 1) - C c * X) * monomial k q
        = (q * (a + 1 + k)) • (X : ℝ[X]) ^ k - (q * c) • X ^ (k + 1) := by
      rw [← C_mul_X_pow_eq_monomial, derivative_C_mul_X_pow]
      rcases k with _ | k
      · simp [smul_eq_C_mul]; ring
      · simp only [smul_eq_C_mul, C_add, C_mul, C_1, map_natCast, Nat.add_sub_cancel]
        push_cast; ring
    rw [e, map_sub, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
    linear_combination -q * h

/-- **The boundary term** of `CoulombContact`, at weight `0`. -/
theorem isBoundaryIntegral_real {c : ℝ} (hc : 0 < c) :
    IsBoundaryIntegral c (radialReal (a := 0) (by norm_num) hc) := by
  intro Q
  set J := radialReal (a := 0) (by norm_num) hc with hJ
  have h1 : c * J 1 = 1 := by
    have := radialReal_X_pow (a := 0) (by norm_num) hc 0
    rw [pow_zero] at this
    rw [hJ, this]; simp [Gamma_one, hc.ne']
  have hr := isRadialIntegral_real (a := 0) (by norm_num) hc
  rw [← hJ] at hr
  have hQ : Q = X * divX Q + C (Q.coeff 0) := (X_mul_divX_add Q).symm
  have h2 := hr (divX Q)
  have e : derivative Q - C c * Q
      = (X * derivative (divX Q) + (C (0 + 1) - C c * X) * divX Q)
        - (Q.coeff 0 * c) • (1 : ℝ[X]) := by
    conv_lhs => rw [hQ]
    simp only [derivative_add, derivative_mul, derivative_X, derivative_C, zero_add, C_1,
      smul_eq_C_mul, C_mul]
    ring
  rw [e, map_sub, h2, map_smul, smul_eq_mul]
  linear_combination -(Q.coeff 0) * h1

/-- The normalisation integral is positive. -/
theorem radialReal_one_pos {a c : ℝ} (ha : -1 < a) (hc : 0 < c) : 0 < radialReal ha hc 1 := by
  have := radialReal_X_pow ha hc 0
  rw [pow_zero] at this
  rw [this]
  exact mul_pos (rpow_pos_of_pos (one_div_pos.2 hc) _) (Gamma_pos_of_pos (by push_cast; linarith))

end QOU.Transcendental.Observations.CoulombRadialIntegralReal
