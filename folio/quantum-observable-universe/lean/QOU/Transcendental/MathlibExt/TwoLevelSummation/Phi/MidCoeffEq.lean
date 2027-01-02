import QOU.Transcendental.MathlibExt.TwoLevelSummation.Phi.HasSumPhi

/-!
# The `q`-Borel transform of the square of the `q`-Euler series: `midCoeff_eq`

A step of `Phi`.

Archimedean step: T2 midCoeff_eq
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology LaplaceKernel

/-- The coefficients of the two transforms. -/
theorem midCoeff_eq {p : ℂ} (hp : p ≠ 0) (m : ℕ) : midCoeff p m * p ^ (m * (m - 1) / 2) =
    PowerSeries.coeff m (eulerSeries (p ^ 2) ^ 2) := by
  induction m using Nat.twoStepInduction with
  | zero => simp [midCoeff, coeff_sq_zero]
  | one => simp [midCoeff, coeff_sq_one]
  | more m ih _ =>
    have e := triangle_step m
    rw [coeff_sq_add_two, ← ih, midCoeff, show (m + 2) * (m + 1) / 2 = m + (m + 1) + m *
        (m - 1) / 2 from e, e]
    field_simp
    ring

end MathlibExt.TwoLevel
