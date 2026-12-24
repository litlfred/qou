import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume.DZ2
import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume
import QOU.Transcendental.MassTheory.BlochWignerSymmetry
import QOU.Transcendental.MassTheory.BlochWignerSymmetry.BlochWignerLobConjInv
import QOU.Core.WhiteheadDeformationCurve

/-!
# `TwistFillingVolume`, step 4 of 5: `curveVolume_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `TwistFillingVolume.lean`, which holds step 1.

Archimedean step: T3 curveVolume_eq
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingVolume
open QOU.Archimedean QOU.Core.WhiteheadDeformationCurve BlochWignerLobachevsky

/-- **`ΣD = 2D(z) + 2D(z − 1)`** on the Whitehead deformation curve. -/
theorem curveVolume_eq (z : ℂ) (h0 : z ≠ 0) (h1 : z ≠ 1) (h2 : z ≠ 2) :
    curveVolume z = 2 * BlochWigner_lob z + 2 * BlochWigner_lob (z - 1) := by
  have h1' : z - 1 ≠ 0 := sub_ne_zero.mpr h1
  have h2' : 2 - z ≠ 0 := by intro h; apply h2; linear_combination -h
  have h3 : z - 1 ≠ 1 := by intro h; apply h2; linear_combination h
  unfold curveVolume
  rw [D_z₃ z h0 h1, D_z₄ z h1' h3, D_z₂ z h1' h2']
  ring

end QOU.Transcendental.TwistFillingVolume
