import QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.ShapeAngles

/-!
# The regular shape has three angles `π/3`

Content sibling of `prop:thurston-volume-additivity`, step 4 of its proof.

Archimedean step: T3 `shapeAngles_regularShape`
Ref: [milnor1982] [thurston1978] Ch. 7
-/

namespace QOU.Archimedean.ThurstonVolumeAdditivity

open Complex _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice

/-- The regular shape has all three dihedral angles equal to `π/3`. -/
lemma shapeAngles_regularShape : shapeAngles regularShape = regTetAngles := by
  have hp := Real.pi_pos
  have h0 : 0 < Real.pi / 3 := by positivity
  have h1 : Real.pi / 3 < Real.pi := by linarith
  have h2 : (Real.pi - Real.pi / 3) / 2 = Real.pi / 3 := by ring
  have e1 := QOU.Knot.Kummer.tetAngle₁_exp h0 h1
  have e2 := QOU.Knot.Kummer.tetAngle₂_exp h0 h1
  have e3 := QOU.Knot.Kummer.tetAngle₃_exp h0 h1
  rw [h2] at e2 e3
  funext j
  fin_cases j
  · exact e1
  · exact e2
  · exact e3

end QOU.Archimedean.ThurstonVolumeAdditivity
