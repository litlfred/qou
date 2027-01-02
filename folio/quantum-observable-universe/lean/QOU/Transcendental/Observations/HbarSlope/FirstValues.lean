import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume.KashaevEqSum

/-!
# Kashaev's invariant of the figure-eight knot at `N = 1, 2, 3`

The cosines at the second and third roots of unity are rational, so the three sums are integers.

Archimedean step: T3 kashaev_first_values

LaTeX label: `prop:hbar-slope-limit`
-/

set_option autoImplicit false

open Real

namespace QOU.Observations.HbarSlope

/-- **The first three values** of Kashaev's invariant of the figure-eight knot are `1, 5, 13`. -/
theorem kashaev_first_values : QOU.Knot.FigureEightVolume.kashaev 1 = 1 ∧
    QOU.Knot.FigureEightVolume.kashaev 2 = 5 ∧ QOU.Knot.FigureEightVolume.kashaev 3 = 13 := by
  have c1 : Real.cos (2 * π / 3) = -(1 / 2) := by
    rw [show 2 * π / 3 = π - π / 3 by ring, Real.cos_pi_sub, Real.cos_pi_div_three]
  have c2 : Real.cos (2 * π * 2 / 3) = -(1 / 2) := by
    rw [show 2 * π * 2 / 3 = π / 3 + π by ring, Real.cos_add_pi, Real.cos_pi_div_three]
  refine ⟨?_, ?_, ?_⟩ <;>
    simp [QOU.Knot.FigureEightVolume.kashaev_eq_sum, QOU.Knot.FigureEightVolume.kashaevProd,
      Finset.sum_range_succ, Finset.prod_Icc_succ_top, c1, c2] <;> norm_num

end QOU.Observations.HbarSlope
