import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume
import QOU.Transcendental.MassTheory.BlochWignerSymmetry
import QOU.Transcendental.MassTheory.BlochWignerSymmetry.BlochWignerLobConjInv
import QOU.Core.WhiteheadDeformationCurve

/-!
# `TwistFillingVolume`, step 2 of 5: `D_z₄`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `TwistFillingVolume.lean`, which holds step 1.

Archimedean step: T3 D_z₄
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingVolume
open QOU.Archimedean QOU.Core.WhiteheadDeformationCurve BlochWignerLobachevsky

theorem D_z₄ (z : ℂ) (h1 : z - 1 ≠ 0) (h2 : z - 1 ≠ 1) :
    BlochWigner_lob (z₄ z) = BlochWigner_lob (z - 1) := by
  have e : z₄ z = 1 - 1 / (z - 1) := by
    rw [z₄, Ring.inverse_eq_inv']; field_simp; ring
  rw [e]
  exact BlochWigner_lob_mobius_cycle (z - 1) h1 h2

end QOU.Transcendental.TwistFillingVolume
