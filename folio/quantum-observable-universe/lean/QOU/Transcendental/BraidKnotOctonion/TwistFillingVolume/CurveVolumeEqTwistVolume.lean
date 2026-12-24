import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume.CurveVolumeEq
import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume
import QOU.Transcendental.MassTheory.BlochWignerSymmetry
import QOU.Transcendental.MassTheory.BlochWignerSymmetry.BlochWignerLobConjInv
import QOU.Core.WhiteheadDeformationCurve

/-!
# `TwistFillingVolume`, step 5 of 5: `curveVolume_eq_twistVolume`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `TwistFillingVolume.lean`, which holds step 1.

Archimedean step: T3 curveVolume_eq_twistVolume
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingVolume
open QOU.Archimedean QOU.Core.WhiteheadDeformationCurve BlochWignerLobachevsky

theorem curveVolume_eq_twistVolume (w : ℂ) (h0 : w ≠ -1) (h1 : w ≠ 0) (h2 : w ≠ 1) :
    curveVolume (1 + w) = twistVolume w := by
  rw [curveVolume_eq (1 + w) (by intro h; apply h0; linear_combination h)
    (by intro h; apply h1; linear_combination h)
    (by intro h; apply h2; linear_combination h)]
  unfold twistVolume
  congr 2
  ring_nf

end QOU.Transcendental.TwistFillingVolume
