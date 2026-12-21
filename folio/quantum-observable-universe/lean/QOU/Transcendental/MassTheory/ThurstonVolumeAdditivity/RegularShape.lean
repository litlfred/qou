import QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.ShapeAnglesMem

/-!
# The regular ideal tetrahedron has the largest volume

Content sibling of `prop:thurston-volume-additivity`, step 4 of its proof. On the upper half
plane the Bloch–Wigner function `D` has the strict maximum `D(e^{iπ/3}) = Cl₂(π/3)`, reached
only at the regular shape.

Archimedean step: T3 `blochWigner_lob_lt_regular`
Ref: [milnor1982] [thurston1978] Ch. 7
-/

namespace QOU.Archimedean.ThurstonVolumeAdditivity

open Complex _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice

/-- **The regular shape is the strict maximum of `D`** on the upper half plane. -/
theorem blochWigner_lob_lt_regular {z : ℂ} (hz : 0 < z.im) (hne : z ≠ regularShape) :
    BlochWigner_lob z < BlochWigner_lob regularShape := by
  rw [blochWigner_lob_eq_idealSimplexVolume, blochWigner_lob_eq_idealSimplexVolume,
    shapeAngles_regularShape]
  exact regular_strict_max_idealSimplexVolume (shapeAngles_mem hz) fun h => hne
    (eq_regularShape_of_angles hz (congrFun h 0) (congrFun h 1))

end QOU.Archimedean.ThurstonVolumeAdditivity
