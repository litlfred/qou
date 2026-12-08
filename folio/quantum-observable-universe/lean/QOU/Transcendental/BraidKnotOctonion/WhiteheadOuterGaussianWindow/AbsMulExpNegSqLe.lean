import QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow.TsumGaussianSubRangeLe

/-!
# `WhiteheadOuterGaussianWindow`, step 7 of 17: `abs_mul_exp_neg_sq_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadOuterGaussianWindow.lean`.

Archimedean step: T3 abs_mul_exp_neg_sq_le
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Real

/-- `|x| e^{−b x²} ≤ K e^{−(b/2) x²}` whenever `K² b ≥ 2`. -/
theorem abs_mul_exp_neg_sq_le {b K x : ℝ} (hb : 0 < b) (hK : 0 < K) (hKb : 2 ≤ K ^ 2 * b) :
    |x| * Real.exp (-b * x ^ 2) ≤ K * Real.exp (-(b / 2) * x ^ 2) := by
  set u := |x| / K with hu
  have hu0 : 0 ≤ u := by positivity
  have hux : |x| = K * u := by rw [hu]; field_simp
  have hu2 : u ^ 2 ≤ b / 2 * x ^ 2 := by
    have hx2 : |x| ^ 2 = x ^ 2 := sq_abs x
    have : K ^ 2 * u ^ 2 = x ^ 2 := by rw [← hx2, hux]; ring
    nlinarith [sq_nonneg u]
  have hle : u ≤ Real.exp (b / 2 * x ^ 2) := by
    have h1 : u ≤ u ^ 2 + 1 := by nlinarith [sq_nonneg (u - 1)]
    have h2 := Real.add_one_le_exp (u ^ 2)
    have h3 : Real.exp (u ^ 2) ≤ Real.exp (b / 2 * x ^ 2) := Real.exp_le_exp.mpr hu2
    linarith
  have hsplit : Real.exp (-b * x ^ 2) = (Real.exp (b / 2 * x ^ 2))⁻¹ * Real.exp (-(b / 2) * x ^ 2) := by
    rw [← Real.exp_neg, ← Real.exp_add]; congr 1; ring
  rw [hux, hsplit]
  have hepos := Real.exp_pos (b / 2 * x ^ 2)
  have : u * (Real.exp (b / 2 * x ^ 2))⁻¹ ≤ 1 := by
    rw [mul_inv_le_iff₀ hepos]; linarith
  calc K * u * ((Real.exp (b / 2 * x ^ 2))⁻¹ * Real.exp (-(b / 2) * x ^ 2))
      = K * (u * (Real.exp (b / 2 * x ^ 2))⁻¹) * Real.exp (-(b / 2) * x ^ 2) := by ring
    _ ≤ K * 1 * Real.exp (-(b / 2) * x ^ 2) := by
        gcongr
    _ = K * Real.exp (-(b / 2) * x ^ 2) := by ring

end QOU.MathlibExt
