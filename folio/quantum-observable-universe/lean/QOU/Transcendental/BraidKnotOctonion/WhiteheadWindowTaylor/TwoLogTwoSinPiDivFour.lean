import QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor.LogWhiteheadTermGs

/-!
# `WhiteheadWindowTaylor`, step 5 of 16: `two_log_two_sin_pi_div_four`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadWindowTaylor.lean`.

Archimedean step: T1 two_log_two_sin_pi_div_four
-/

namespace QOU.Knot.WhiteheadInner
open Real
open QOU.Knot.FigureEightVolume

/-- The signed quadratic form `Q(x,y) = x² + 2xy + 2y²`. -/
def Qf (x y : ℝ) : ℝ := x ^ 2 + 2 * x * y + 2 * y ^ 2

/-- The window deviation `D(n,k) = log S_{n,k} + (π/N) Q(n − N/2, k − N/4)`. -/
noncomputable def Dw (N n k : ℕ) : ℝ :=
  Real.log (whiteheadTerm N n k) + (π / N) * Qf ((n : ℝ) - N / 2) ((k : ℝ) - N / 4)

/-- The per-step error `ε = 2π/N + 40π²ρ²/N²`. -/
noncomputable def stepErr (N : ℕ) (ρ : ℝ) : ℝ := 2 * π / N + 40 * π ^ 2 * ρ ^ 2 / (N : ℝ) ^ 2

theorem two_log_two_sin_pi_div_four :
    2 * Real.log (2 * Real.sin (π / 4)) = Real.log (2 * Real.sin (π / 2)) := by
  rw [Real.sin_pi_div_four, Real.sin_pi_div_two, ← Real.log_rpow (by positivity)]
  congr 1
  rw [show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]
  push_cast
  ring_nf
  rw [Real.sq_sqrt (by norm_num)]

end QOU.Knot.WhiteheadInner
