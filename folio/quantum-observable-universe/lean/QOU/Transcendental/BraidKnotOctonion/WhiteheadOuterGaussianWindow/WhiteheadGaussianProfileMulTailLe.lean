import QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow.SumAbsMulWhiteheadGaussianProfileLe

/-!
# `WhiteheadOuterGaussianWindow`, step 15 of 17: `whiteheadGaussianProfile_mul_tail_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadOuterGaussianWindow.lean`.

Archimedean step: T3 whiteheadGaussianProfile_mul_tail_le
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.MathlibExt _root_.MathlibExt

theorem whiteheadGaussianProfile_mul_tail_le {N n : ℕ} (hN : 1 ≤ N) (hn : n ≤ N) :
    whiteheadGaussianProfile N n * Real.exp (-(π * ((N - n : ℕ) : ℝ) ^ 2 / (4 * N)))
      ≤ Real.exp (-(π * N / 24)) := by
  have hNpos : (0 : ℝ) < N := by exact_mod_cast hN
  unfold whiteheadGaussianProfile
  rw [← Real.exp_add, Nat.cast_sub hn]
  apply Real.exp_le_exp.mpr
  have key : π * ((n : ℝ) - N / 2) ^ 2 / (2 * N) + π * ((N : ℝ) - n) ^ 2 / (4 * N)
      - π * N / 24 = π * (3 / 4) * ((n : ℝ) - 2 * N / 3) ^ 2 / N := by
    field_simp; ring
  have : 0 ≤ π * (3 / 4) * ((n : ℝ) - 2 * N / 3) ^ 2 / N := by
    have := Real.pi_pos; positivity
  linarith

end QOU.Knot.FigureEightVolume
