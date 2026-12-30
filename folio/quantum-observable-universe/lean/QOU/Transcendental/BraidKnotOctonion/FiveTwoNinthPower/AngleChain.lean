import QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower.AllAnglesGtTwoPiDivNine

/-!
# The order of the three angles of the `5₂` tetrahedron

All the bounds of the chain `2π/9 < θ₃ < π/4 < θ₁ < π/2`, `π/4 < θ₂`, in one statement.

Archimedean step: T3 `angle_chain_every_item`.
-/

namespace QOU.Knot.FiveTwoNinthPower

open QOU.Knot.FiveTwoVolume QOU.Knot.FiveTwoShapeBounds

/-- **Every item of the page on the angles of the `5₂` tetrahedron.** Let `y = y₁` be the shape,
`θ₁ = arg y`, `θ₂ = arg (1 / (1 − y))` and `θ₃ = arg (1 − 1 / y)`. Then `θ₁ + θ₂ + θ₃ = π`,
`2π/9 < θ₃ < π/4 < θ₁ < π/2` and `π/4 < θ₂`, so all three angles are greater than `2π/9`. -/
theorem angle_chain_every_item :
    let θ₁ := fiveTwoShape.arg
    let θ₂ := (1 / (1 - fiveTwoShape)).arg
    let θ₃ := (1 - 1 / fiveTwoShape).arg
    θ₁ + θ₂ + θ₃ = Real.pi ∧
      (2 * Real.pi / 9 < θ₃ ∧ θ₃ < Real.pi / 4 ∧ Real.pi / 4 < θ₁ ∧ θ₁ < Real.pi / 2) ∧
      Real.pi / 4 < θ₂ ∧
      2 * Real.pi / 9 < θ₁ ∧ 2 * Real.pi / 9 < θ₂ := by
  have h3 : fiveTwoTet.angle₃ < Real.pi / 4 := by
    rw [← zz_arg_eq_angle₃]; exact zz_arg_lt_pi_div_four
  exact ⟨fiveTwoTet.angle_sum, ⟨two_pi_div_nine_lt_angle₃, h3, pi_div_four_lt_angle₁,
    angle₁_lt_pi_div_two⟩, pi_div_four_lt_angle₂, all_angles_gt_two_pi_div_nine.1,
    all_angles_gt_two_pi_div_nine.2.1⟩

end QOU.Knot.FiveTwoNinthPower
