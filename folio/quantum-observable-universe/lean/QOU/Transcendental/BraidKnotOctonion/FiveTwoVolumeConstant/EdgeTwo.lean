import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.EdgeOne

/-!
# `FiveTwoVolumeConstant`, step 18 of 18: `edge_two`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 edge_two

The file closes with `five_two_volume_constant`, the conjunction of the chain's results that
`prop:five-two-volume-constant` states (items 1–4); it adds no new step.
-/

namespace QOU.Knot.FiveTwoVolume

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.QBeta.FiveTwoComplexPentagon

/-- **Edge 2** reduces to the saddle cubic: `y²·(z′)³ = 1` iff `y² = (1−y)³`. -/
theorem edge_two :
    fiveTwoShape ^ 2 * (1 / (1 - fiveTwoShape)) ^ 3 = 1 := by
  have h1y := one_sub_fiveTwoShape_ne_zero
  field_simp
  linear_combination (norm := ring_nf) fiveTwoShape_cubic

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
