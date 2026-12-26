import QOU.Transcendental.Observations.DipoleStates.InnerExpL2ToLp

/-!
# DipoleStates: `resolvent_eq`

One archimedean statement of `QOU.Transcendental.Observations.DipoleStates`.

Archimedean step: T3 resolvent_eq
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.DipoleStates

open MeasureTheory Set Polynomial InnerProductSpace Filter Topology
open QOU.Observations.CoulombDipoleResolvent QOU.Observations.BetheLogSeries
open QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution
open QOU.Transcendental.Observations.CoulombLevels
open QOU.Transcendental.Observations.CoulombGap
open QOU.Transcendental.Observations.CoulombSpectrum
open QOU.Transcendental.Observations.DipoleWeakResolvent
open QOU.Transcendental.Observations.LogMomentIntegrable
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {p : ℝ}

/-- **The weak resolvent on the dipole is the explicit one.** -/
theorem resolvent_eq (hp : 0 < p) {k : ℝ} (hk : 0 < k) {w : formSpace 1 (p / 2) (kapForm p)}
    (hw : w + k • green (toL2 1 (p / 2) (kapForm p)) w
      = green (toL2 1 (p / 2) (kapForm p)) (dipole hp))
    (hκ : p < 2 * √(p ^ 2 + k)) :
    toL2 1 (p / 2) (kapForm p) w = (resS_memLp hp hκ).toLp _ := by
  set κ := √(p ^ 2 + k) with hκd
  have hκ0 : 0 < κ := by linarith
  have hsq : κ ^ 2 = p ^ 2 + k := Real.sq_sqrt (by positivity)
  have hpκ : p < κ := by
    refine lt_of_pow_lt_pow_left₀ 2 hκ0.le ?_; rw [hsq]; linarith
  rw [← sub_eq_zero]
  refine eq_zero_of_lag (ℓ := 1) hκ0 fun n => ?_
  set d : ℝ := defect 1 (p / 2) κ n with hd
  have hd0 : d ≠ 0 := by
    have : 0 ≤ (n : ℝ) * κ := by positivity
    rw [hd, defect]; push_cast; nlinarith
  have hs : (p / 2) ^ 2 + kapForm p ^ 2 - κ ^ 2 = -k := by rw [kapForm_sq, hsq]; ring
  -- the weak equation of `w`
  have h1 : (d : ℂ) * ⟪expL2 hκ0 (X ^ 1 * lg 1 κ n), toL2 1 (p / 2) (kapForm p) w⟫
      = ((∫ r in Ioi (0:ℝ), expPoly κ (X ^ 2 * lg 1 κ n) r * dip p r : ℝ) : ℂ) := by
    have h := core_defect (ℓ := 1) (β := p / 2) (kapForm_ne hp) hκ0 n w
    rw [hs, neg_smul, sub_neg_eq_add, hw, green_inner, toL2_core (kapForm_ne hp), toL2_dipole,
      ← hd] at h
    rw [← h, dipL2, inner_expL2, expInt_eq]
    refine congrArg _ (integral_congr_ae (Eventually.of_forall fun r => ?_))
    simp only [← expPoly_mul]
    simp only [expPoly, dip, eval_X]; ring
  -- the weak equation of `resS`
  have h2 : (d : ℂ) * ⟪expL2 hκ0 (X ^ 1 * lg 1 κ n), (resS_memLp hp hκ).toLp _⟫
      = ((∫ r in Ioi (0:ℝ), expPoly κ (X ^ 2 * lg 1 κ n) r * dip p r : ℝ) : ℂ) := by
    rw [← green_resS hp hκ, inner_expL2_toLp, ← Complex.ofReal_mul, ← integral_const_mul]
    refine congrArg _ (integral_congr_ae (Eventually.of_forall fun r => ?_))
    have hpoly := hamPoly_lag 1 (p / 2) (kapForm p) κ n
    have e : X * (-(X * derivative (derivative (lg 1 κ n))) - C 4 * derivative (lg 1 κ n)
        + C (2 * κ) * (X * derivative (lg 1 κ n)) + C (4 * κ - 2 * p) * lg 1 κ n)
        = C d * (X ^ 1 * lg 1 κ n) := by
      rw [← hd, hamPoly] at hpoly
      have e1 : 2 * (((1:ℕ) : ℝ) + 1) = 4 := by norm_num
      have e2 : 2 * (((1:ℕ) : ℝ) + 1) * (κ - p / 2) = 4 * κ - 2 * p := by push_cast; ring
      rw [e2, e1] at hpoly
      linear_combination X * hpoly
    simp only
    rw [e]; simp only [expPoly, eval_mul, eval_C]; ring
  rw [inner_sub_right, sub_eq_zero]
  exact mul_left_cancel₀ (Complex.ofReal_ne_zero.2 hd0) (h1.trans h2.symm)

end QOU.Transcendental.Observations.DipoleStates
