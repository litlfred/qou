import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume.DZ3

/-!
# `D_z₄`

One link of `QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume`:
Volume along the Whitehead deformation curve: `V = 2D(z) + 2D(z − 1)`.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T3 D_z₄
-/

set_option autoImplicit false

namespace QOU.Transcendental.TwistFillingVolume

open QOU.Archimedean QOU.Core.WhiteheadDeformationCurve BlochWignerLobachevsky

theorem D_z₄ (z : ℂ) (h1 : z - 1 ≠ 0) (h2 : z - 1 ≠ 1) :
    BlochWigner_lob (z₄ z) = BlochWigner_lob (z - 1) := by
  have e : z₄ z = 1 - 1 / (z - 1) := by
    unfold z₄; field_simp; ring
  rw [e]
  exact BlochWigner_lob_mobius_cycle (z - 1) h1 h2

end QOU.Transcendental.TwistFillingVolume
