import QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof

/-!
# `WhiteheadInnerGaussianProof`, step 1 of 11: `abs_exp_sub_one_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot.WhiteheadInner

open Real QOU.Knot.FigureEightVolume

theorem abs_exp_sub_one_le (t : ℝ) : |Real.exp t - 1| ≤ Real.exp |t| - 1 := by
  rcases le_total 0 t with ht | ht
  · rw [abs_of_nonneg ht, abs_of_nonneg (by linarith [Real.add_one_le_exp t])]
  · rw [abs_of_nonpos ht, abs_of_nonpos (by linarith [Real.exp_le_one_iff.mpr ht])]
    have h1 := Real.add_one_le_exp t
    have h2 := Real.add_one_le_exp (-t)
    have h3 : Real.exp t * Real.exp (-t) = 1 := by rw [← Real.exp_add]; simp
    nlinarith [Real.exp_pos t, Real.exp_pos (-t)]

/-- The amplitude `B_N = exp D(⌊N/2⌋, ⌊N/4⌋)`. -/
noncomputable def ampB (N : ℕ) : ℝ := Real.exp (Dw N (N / 2) (N / 4))

/-- Window factor `η = exp(δ) − 1`, `δ = ε(R+2)(2R+2)`. -/
noncomputable def winF (N : ℕ) (R : ℝ) : ℝ := Real.exp (stepErr N (R + 2) * (2 * R + 2)) - 1

/-- Tail factor `exp(−R²/(2N)) (exp(4 + 4 N masterErr N) + 1)`. -/
noncomputable def tailF (N : ℕ) (R : ℝ) : ℝ :=
  Real.exp (-(R ^ 2 / (2 * N))) * (Real.exp (4 + 4 * ((N : ℝ) * masterErr N)) + 1)

end QOU.Knot.WhiteheadInner
