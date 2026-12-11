import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume.DZ4

/-!
# `D_z₂`

One link of `QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume`:
Volume along the Whitehead deformation curve: `V = 2D(z) + 2D(z − 1)`.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T3 D_z₂
-/

set_option autoImplicit false

namespace QOU.Transcendental.TwistFillingVolume

open QOU.Archimedean QOU.Core.WhiteheadDeformationCurve BlochWignerLobachevsky

theorem D_z₂ (z : ℂ) (h1 : z - 1 ≠ 0) (h2 : 2 - z ≠ 0) :
    BlochWigner_lob (z₂ z) = BlochWigner_lob (z - 1) := by
  have hz2 : z₂ z ≠ 0 := by unfold z₂; exact one_div_ne_zero h2
  have hz21 : z₂ z ≠ 1 := by
    unfold z₂; intro h
    rw [div_eq_one_iff_eq h2] at h
    apply h1; linear_combination h
  have e : 1 - 1 / z₂ z = z - 1 := by unfold z₂; rw [one_div_one_div]; ring
  rw [← BlochWigner_lob_mobius_cycle (z₂ z) hz2 hz21, e]

end QOU.Transcendental.TwistFillingVolume
