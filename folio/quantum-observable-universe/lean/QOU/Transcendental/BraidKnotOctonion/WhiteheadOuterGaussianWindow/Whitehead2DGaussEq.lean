import QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow.AbsMulExpNegSqLe

/-!
# `WhiteheadOuterGaussianWindow`, step 8 of 17: `whitehead2DGauss_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadOuterGaussianWindow.lean`.

Archimedean step: T3 whitehead2DGauss_eq
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.MathlibExt _root_.MathlibExt

/-- The inner (`k`-direction) Gaussian factor, centred at the midpoint `(N−n)/2`
of the `k`-range `[0, N−n)`. -/
noncomputable def whiteheadInnerGauss (N n k : ℕ) : ℝ :=
  Real.exp (-(2 * π / N) * ((k : ℝ) - ((N - n : ℕ) : ℝ) / 2) ^ 2)

/-- The two-dimensional Gaussian model of `S_{n,k}` (vdV Lemma 2a, SIGNED form). -/
noncomputable def whitehead2DGauss (N n k : ℕ) : ℝ :=
  whiteheadGaussianProfile N n * whiteheadInnerGauss N n k

/-- The model is exactly van der Veen's signed quadratic form
`exp(−(π/N)(x² + 2xy + 2y²))`, `x = n − N/2`, `y = k − N/4` (signed offsets). -/
theorem whitehead2DGauss_eq {N n : ℕ} (hN : 0 < N) (hn : n ≤ N) (k : ℕ) :
    whitehead2DGauss N n k
      = Real.exp (-(π / N) * (((n : ℝ) - N / 2) ^ 2
          + 2 * ((n : ℝ) - N / 2) * ((k : ℝ) - N / 4) + 2 * ((k : ℝ) - N / 4) ^ 2)) := by
  have hN' : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  unfold whitehead2DGauss whiteheadGaussianProfile whiteheadInnerGauss
  rw [← Real.exp_add, Nat.cast_sub hn]
  congr 1
  field_simp
  ring

end QOU.Knot.FigureEightVolume
