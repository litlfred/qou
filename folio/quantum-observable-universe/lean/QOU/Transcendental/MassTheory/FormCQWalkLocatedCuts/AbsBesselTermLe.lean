import QOU.Transcendental.MassTheory.FormCQWalkLocatedCuts.KmsMeanChargeLocated

/-!
# `FormCQWalkLocatedCuts`, step 3 of 4: `abs_besselTerm_le`

Split from `QOU.Transcendental.MassTheory.FormCQWalkLocatedCuts` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCQWalkLocatedCuts.lean`.

Archimedean step: T3 abs_besselTerm_le
-/

set_option autoImplicit false
namespace QOU.Transcendental.FormCQWalkLocatedCuts
open QOU.Core.CutLimit
open QOU.Transcendental.GeometricSeriesLocatedCut (convergesTo_tsum_of_abs_le_geometric)
open QOU.Transcendental.InvSquareRateLocatedCut (convergesTo_tsum_of_abs_le_inv_sq)
open scoped Nat

/-! ### The Bessel series -/

/-- `|t^{2k+n}/(k!(k+n)!)| ≤ |t|ⁿ e^{2t²} (1/2)^k`. -/
theorem abs_besselTerm_le (n : ℕ) (t : ℝ) (k : ℕ) :
    |QOU.Transcendental.MassTheory.QWalkHeatKernel.besselTerm n t k| ≤
      |t| ^ n * Real.exp (2 * t ^ 2) * (1 / 2) ^ k := by
  have hkf : (0 : ℝ) < (k ! : ℝ) := by positivity
  have hk1 : (1 : ℝ) ≤ ((k + n) ! : ℝ) := by
    exact_mod_cast Nat.one_le_iff_ne_zero.mpr (Nat.factorial_ne_zero _)
  have he := Real.pow_div_factorial_le_exp (x := 2 * t ^ 2) (by positivity) k
  calc |QOU.Transcendental.MassTheory.QWalkHeatKernel.besselTerm n t k|
      = |t| ^ (2 * k + n) / ((k ! : ℝ) * ((k + n) ! : ℝ)) := by
        rw [QOU.Transcendental.MassTheory.QWalkHeatKernel.besselTerm, abs_div, abs_pow,
          abs_of_pos (by positivity : (0 : ℝ) < (k ! : ℝ) * ((k + n) ! : ℝ))]
    _ ≤ |t| ^ (2 * k + n) / (k ! : ℝ) := by
        apply div_le_div_of_nonneg_left (by positivity) hkf
        nlinarith
    _ = |t| ^ n * ((2 * t ^ 2) ^ k / (k ! : ℝ)) * (1 / 2) ^ k := by
        have h2 : (2 : ℝ) ^ k * (1 / 2) ^ k = 1 := by rw [← mul_pow]; norm_num
        rw [pow_add, pow_mul, sq_abs, mul_pow,
          show |t| ^ n * ((2 : ℝ) ^ k * (t ^ 2) ^ k / (k ! : ℝ)) * (1 / 2) ^ k =
            (t ^ 2) ^ k * |t| ^ n / (k ! : ℝ) * ((2 : ℝ) ^ k * (1 / 2) ^ k) by ring, h2, mul_one]
    _ ≤ |t| ^ n * Real.exp (2 * t ^ 2) * (1 / 2) ^ k := by gcongr

end QOU.Transcendental.FormCQWalkLocatedCuts
