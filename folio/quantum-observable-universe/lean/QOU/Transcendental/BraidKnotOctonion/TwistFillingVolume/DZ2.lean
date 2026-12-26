import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume.DZ4
import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume
import QOU.Transcendental.MassTheory.BlochWignerSymmetry
import QOU.Transcendental.MassTheory.BlochWignerSymmetry.BlochWignerLobConjInv
import QOU.Core.WhiteheadDeformationCurve

/-!
# `TwistFillingVolume`, step 3 of 5: `D_z₂`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `TwistFillingVolume.lean`, which holds step 1.

Archimedean step: T3 D_z₂
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingVolume
open QOU.Archimedean QOU.Core.WhiteheadDeformationCurve BlochWignerLobachevsky

theorem D_z₂ (z : ℂ) (h1 : z - 1 ≠ 0) (h2 : 2 - z ≠ 0) :
    BlochWigner_lob (z₂ z) = BlochWigner_lob (z - 1) := by
  have hz : z₂ z = 1 / (2 - z) := by rw [z₂, Ring.inverse_eq_inv', one_div]
  have hz2 : z₂ z ≠ 0 := by rw [hz]; exact one_div_ne_zero h2
  have hz21 : z₂ z ≠ 1 := by
    rw [hz]; intro h
    rw [div_eq_one_iff_eq h2] at h
    apply h1; linear_combination h
  have e : 1 - 1 / z₂ z = z - 1 := by rw [hz, one_div_one_div]; ring
  rw [← BlochWigner_lob_mobius_cycle (z₂ z) hz2 hz21, e]

end QOU.Transcendental.TwistFillingVolume
