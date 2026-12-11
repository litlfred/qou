import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume.AevalKashaevRootCyclotomic

/-!
# `FigureEightVolume`, step 2 of 12: `kashaev_factor_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FigureEightVolume.lean`.

Archimedean step: T1 kashaev_factor_eq
-/

namespace QOU.Knot.FigureEightVolume
open Real
section HabiroReading
open Polynomial Complex QCalculus.HabiroSeries

/-- One factor: `(1 - ζ^{-j})(1 - ζ^j) = 2 - 2 cos(2πj/N)`. -/
theorem kashaev_factor_eq (N j : ℕ) :
    (1 - (kashaevRoot N)⁻¹ ^ j) * (1 - kashaevRoot N ^ j) =
      ((2 - 2 * Real.cos (2 * Real.pi * j / N) : ℝ) : ℂ) := by
  have hj : kashaevRoot N ^ j = Complex.exp ((2 * Real.pi * j / N : ℝ) * I) := by
    rw [kashaevRoot, ← Complex.exp_nat_mul]; congr 1; push_cast; ring
  have hji : (kashaevRoot N)⁻¹ ^ j = Complex.exp (-(2 * Real.pi * j / N : ℝ) * I) := by
    rw [inv_pow, hj, ← Complex.exp_neg]; congr 1; ring
  have hprod : kashaevRoot N ^ j * (kashaevRoot N)⁻¹ ^ j = 1 := by
    rw [hj, hji, ← Complex.exp_add]; simp
  push_cast at hj hji ⊢
  rw [Complex.two_cos, ← hj, ← hji]
  linear_combination hprod

end HabiroReading
end QOU.Knot.FigureEightVolume
