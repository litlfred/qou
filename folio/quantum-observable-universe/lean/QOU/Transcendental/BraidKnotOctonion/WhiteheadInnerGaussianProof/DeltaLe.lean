import QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof.SumBound

/-!
# `WhiteheadInnerGaussianProof`, step 7 of 11: `delta_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot.WhiteheadInner

open Real QOU.Knot.FigureEightVolume

/-- Window error with `N = t⁵`, `R = t³`: `δ ≤ (8π + 1440π²)/t`. -/
theorem delta_le {N : ℕ} {t : ℝ} (ht1 : 1 ≤ t) (hN5 : t ^ 5 = N) :
    stepErr N (t ^ 3 + 2) * (2 * t ^ 3 + 2) ≤ (8 * π + 1440 * π ^ 2) * t⁻¹ := by
  have hpi := Real.pi_pos
  have ht0 : 0 < t := by linarith
  set s : ℝ := t⁻¹ with hs
  have hs0 : 0 < s := by positivity
  have hts : t * s = 1 := by rw [hs]; field_simp
  have hNs : ((N : ℝ))⁻¹ = s ^ 5 := by rw [← hN5, hs, inv_pow]
  have ht3 : 1 ≤ t ^ 3 := one_le_pow₀ ht1
  have hst3 : t ^ 3 * s ^ 3 = 1 := by rw [← mul_pow, hts, one_pow]
  have hst6 : t ^ 6 * s ^ 6 = 1 := by rw [← mul_pow, hts, one_pow]
  unfold stepErr
  rw [div_eq_mul_inv (2 * π), div_eq_mul_inv _ ((N : ℝ) ^ 2), ← inv_pow, hNs]
  have hR2 : (t ^ 3 + 2) ^ 2 ≤ 9 * t ^ 6 := by nlinarith
  have hA : 40 * π ^ 2 * (t ^ 3 + 2) ^ 2 * (s ^ 5) ^ 2 ≤ 360 * π ^ 2 * s ^ 4 := by
    have := mul_le_mul_of_nonneg_left hR2 (by positivity : (0 : ℝ) ≤ 40 * π ^ 2 * (s ^ 5) ^ 2)
    calc 40 * π ^ 2 * (t ^ 3 + 2) ^ 2 * (s ^ 5) ^ 2
        = 40 * π ^ 2 * (s ^ 5) ^ 2 * (t ^ 3 + 2) ^ 2 := by ring
      _ ≤ 40 * π ^ 2 * (s ^ 5) ^ 2 * (9 * t ^ 6) := this
      _ = 360 * π ^ 2 * s ^ 4 * (t ^ 6 * s ^ 6) := by ring
      _ = _ := by rw [hst6, mul_one]
  have hB : 2 * t ^ 3 + 2 ≤ 4 * t ^ 3 := by linarith
  have hsum : 2 * π * s ^ 5 + 40 * π ^ 2 * (t ^ 3 + 2) ^ 2 * (s ^ 5) ^ 2
      ≤ 2 * π * s ^ 5 + 360 * π ^ 2 * s ^ 4 := by linarith
  have hs1 : s ≤ 1 := by rw [hs]; exact inv_le_one_of_one_le₀ ht1
  calc (2 * π * s ^ 5 + 40 * π ^ 2 * (t ^ 3 + 2) ^ 2 * (s ^ 5) ^ 2) * (2 * t ^ 3 + 2)
      ≤ (2 * π * s ^ 5 + 360 * π ^ 2 * s ^ 4) * (4 * t ^ 3) :=
        mul_le_mul hsum hB (by positivity) (by positivity)
    _ = (8 * π * s ^ 2 + 1440 * π ^ 2 * s) * (t ^ 3 * s ^ 3) := by ring
    _ = 8 * π * s ^ 2 + 1440 * π ^ 2 * s := by rw [hst3, mul_one]
    _ ≤ (8 * π + 1440 * π ^ 2) * s := by
        have : s ^ 2 ≤ s := by nlinarith
        nlinarith

/-- The tail profile `f(t) = 2 t⁵ e^{−t/2} (e^{244} t^{1200} + 1)`. -/
noncomputable def tailProf (t : ℝ) : ℝ :=
  2 * t ^ 5 * Real.exp (-(t / 2)) * (Real.exp 244 * t ^ 1200 + 1)

end QOU.Knot.WhiteheadInner
