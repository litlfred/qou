import QOU.Transcendental.MassTheory.MassVolDensity.So3AdjointEqChebyshev

/-!
# QOU.Mass.MassVolDensity — Mass = Vol × Density (algebraic core): the archimedean step

The algebraic part of this module lives in `QOU.Core.MassVolDensity` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `h_crossing_eq_two_sinh_log` (kept with it, because their statements or proofs are analytic or use it: `density_borromean_eq_linking_weight`, `delta_leading_eq_closed`, `bracket_2_q`, `bracket_2_q_eq_two_cosh_log`, `mass_proton`, `mass_neutron`, `mass_avg_eq_cosh`, `mass_split_eq_sinh`, `mass_avg_even`, `mass_split_odd`, `binding_mirror_low`, `binding_mirror_high`, …). Every declaration whose statement and proof are algebraic lives in Core.

The earlier steps of this file are a chain of modules under `MassVolDensity/`, one
archimedean step each (issue #12834).

Archimedean step: T1 so3_adjoint_eq_one_plus_two_cosh_two
-/

namespace QOU.Mass

/-- The SO(3)_q adjoint in the U(1) hyperbolic shadow: `[3]_q = 1 + 2 cosh(2η)`. -/
theorem so3_adjoint_eq_one_plus_two_cosh_two (η : ℝ) (hη : Real.sinh η ≠ 0) :
    so3_adjoint_character η = 1 + 2 * Real.cosh (2 * η) := by
  rw [so3_adjoint_eq_four_cosh_sq_sub_one η hη, Real.cosh_two_mul, Real.sinh_sq]
  ring

end QOU.Mass

namespace QOU.Mass

/-- **P2′ — density agrees with the `5/2 + 3h²/4` linking-weight form.**

    `(3 q² + 4 + 3 q⁻²) / 4 = 5/2 + 3·(q − q⁻¹)² / 4`.

    Hand-check: `(q − q⁻¹)² = q² − 2 + q⁻²`, so `3(q−q⁻¹)²/4 =
    (3q² − 6 + 3q⁻²)/4`, and `5/2 + that = (10 + 3q² − 6 + 3q⁻²)/4 =
    (3q² + 4 + 3q⁻²)/4`. Pure algebra; `field_simp; ring` after `q ≠ 0`.
    This is the bridge between the `q`-power density and the `lwA` form
    (`QOU/BraidKnot/TwoRoutesProtonMass.lean`). -/
theorem density_borromean_eq_linking_weight (q : ℝ) (hq : q ≠ 0) :
    density_borromean q = 5 / 2 + 3 * h_crossing q ^ 2 / 4 := by
  unfold density_borromean h_crossing
  field_simp
  ring

end QOU.Mass

namespace QOU.Mass

/-- **δ leading agrees with the existing closed polynomial form.**

    `(q − 1)²·(1 − q⁻⁴)/3 = (q − 1)²·(q⁴ − 1)/(3 q⁴)`.

    Pins `delta_leading` to `HadronicMass.delta_m_over_M_N_substrate`
    without importing it. Pure algebra (`field_simp; ring`, `q ≠ 0`). -/
theorem delta_leading_eq_closed (q : ℝ) (hq : q ≠ 0) :
    delta_leading q = (q - 1) ^ 2 * (q ^ 4 - 1) / (3 * q ^ 4) := by
  unfold delta_leading
  field_simp

end QOU.Mass
