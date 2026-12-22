import QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.EqRegularShapeOfAngles

/-!
# `D(z)` is Milnor's volume function at the dihedral angles

Content sibling of `prop:thurston-volume-additivity`, step 4 of its proof.

Archimedean step: T3 `blochWigner_lob_eq_idealSimplexVolume`
Ref: [milnor1982] [thurston1978] Ch. 7
-/

namespace QOU.Archimedean.ThurstonVolumeAdditivity

open Complex _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice

/-- The three dihedral angles of the ideal tetrahedron of shape `z`. -/
noncomputable def shapeAngles (z : ℂ) : Fin 3 → ℝ := ![tetAngle₁ z, tetAngle₂ z, tetAngle₃ z]

/-- `D(z)` is Milnor's volume function at the dihedral angles of `z`. -/
lemma blochWigner_lob_eq_idealSimplexVolume (z : ℂ) :
    BlochWigner_lob z = idealSimplexVolume (shapeAngles z) := by
  simp only [BlochWigner_lob, idealSimplexVolume, shapeAngles, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val]

end QOU.Archimedean.ThurstonVolumeAdditivity
