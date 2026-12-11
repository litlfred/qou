import QOU.Transcendental.MassTheory.BlochWignerSymmetry
import QOU.Core.WhiteheadDeformationCurve

/-!
# `D_z₃`

One link of `QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume`:
Volume along the Whitehead deformation curve: `V = 2D(z) + 2D(z − 1)`.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T3 D_z₃
-/

set_option autoImplicit false

namespace QOU.Transcendental.TwistFillingVolume

open QOU.Archimedean QOU.Core.WhiteheadDeformationCurve BlochWignerLobachevsky

/-- Total Bloch–Wigner volume of the four Whitehead tetrahedra at curve parameter `z`. -/
noncomputable def curveVolume (z : ℂ) : ℝ :=
  BlochWigner_lob z + BlochWigner_lob (z₂ z) + BlochWigner_lob (z₃ z) +
    BlochWigner_lob (z₄ z)

theorem D_z₃ (z : ℂ) (h0 : z ≠ 0) (h1 : z ≠ 1) :
    BlochWigner_lob (z₃ z) = BlochWigner_lob z :=
  BlochWigner_lob_mobius_cycle z h0 h1

end QOU.Transcendental.TwistFillingVolume
