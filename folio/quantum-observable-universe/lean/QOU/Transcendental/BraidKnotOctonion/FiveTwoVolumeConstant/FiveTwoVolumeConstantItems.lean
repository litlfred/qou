import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.EdgeTwo

/-!
# `FiveTwoVolumeConstant`, the statement of `prop:five-two-volume-constant`

The conjunction of the results of the 18-step chain that
[`prop:five-two-volume-constant`](../../../../../q-geometry/five-two-volume-constant.md) states
(items 1–4), so that the block's `lean.ref` names one declaration that says everything the
statement says. No new mathematics: each conjunct is an earlier step of the chain. The overview
is in the root file `QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant`.

Archimedean step: T3 five_two_volume_constant
-/

namespace QOU.Knot.FiveTwoVolume

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.QBeta.FiveTwoComplexPentagon

/-- **`prop:five-two-volume-constant`, items 1–4.** With `y₁ = fiveTwoShape` the root of
`X³ − 2X² + 3X − 1` with positive imaginary part and `VOL_5_2 = 3 D(y₁)`:

1. the angle form and the dilogarithm form of `VOL_5_2` (`VOL_5_2_two_forms`);
2. the three dihedral angles sum to `π` and satisfy the law of sines `|y₁| = sin θ₂ / sin θ₃`;
3. the triangulation has shapes `y₁`, `1/(1 − y₁)`, `y₁` and volume `VOL_5_2`;
4. the three edge equations hold at `z = y₁`, `z′ = 1/(1 − z)`, `z″ = 1 − 1/z`. -/
theorem five_two_volume_constant :
    (fiveTwoShape ^ 3 - 2 * fiveTwoShape ^ 2 + 3 * fiveTwoShape - 1 = 0 ∧ 0 < fiveTwoShape.im) ∧
    (VOL_5_2 = 3 * (Lob (tetAngle₁ fiveTwoShape) + Lob (tetAngle₂ fiveTwoShape)
        + Lob (tetAngle₃ fiveTwoShape))
      ∧ VOL_5_2 = 3 * ((QOU.MathlibExt.cLiTwoExt fiveTwoShape).im
        + Real.log ‖fiveTwoShape‖ * Complex.arg (1 - fiveTwoShape))) ∧
    (tetAngle₁ fiveTwoShape + tetAngle₂ fiveTwoShape + tetAngle₃ fiveTwoShape = π ∧
      ‖fiveTwoShape‖ = Real.sin (tetAngle₂ fiveTwoShape) / Real.sin (tetAngle₃ fiveTwoShape)) ∧
    (((fiveTwoTriangulation.tet 0).shape : ℂ) = fiveTwoShape ∧
      ((fiveTwoTriangulation.tet 1).shape : ℂ) = 1 / (1 - fiveTwoShape) ∧
      ((fiveTwoTriangulation.tet 2).shape : ℂ) = fiveTwoShape ∧
      fiveTwoTriangulation.volume = VOL_5_2) ∧
    (fiveTwoShape ^ 2 * (1 / (1 - fiveTwoShape)) * (1 - 1 / fiveTwoShape) ^ 4 = 1 ∧
      fiveTwoShape ^ 2 * (1 / (1 - fiveTwoShape)) ^ 2 * (1 - 1 / fiveTwoShape) ^ 2 = 1 ∧
      fiveTwoShape ^ 2 * (1 / (1 - fiveTwoShape)) ^ 3 = 1) :=
  ⟨⟨fiveTwoShape_cubic, fiveTwoShape_im_pos⟩, VOL_5_2_two_forms,
    ⟨fiveTwoShape_angles_sum, fiveTwoShape_law_of_sines⟩,
    ⟨rfl, fiveTwoTriangulation_middle_shape, rfl, fiveTwoTriangulation_volume⟩,
    ⟨edge_zero, edge_one, edge_two⟩⟩

end QOU.Knot.FiveTwoVolume
