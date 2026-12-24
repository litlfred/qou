import QOU.Transcendental.Observations.ConnectorVol41ChainReal.M004MaxValue
import QOU.Observations.ConnectorVol41Chain
import QOU.Transcendental.Observations.LayeredRLSliceMax
import QOU.Transcendental.Observations.LayeredRLComplete
import QOU.Transcendental.Observations.MappingTorusHomeomorph
import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity.CassonRivinVolumeM004RegAngles
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume

/-!
# `ConnectorVol41ChainReal`, step 5 of 5: `m004_max_eq_VOL_4_1`

Split from `QOU.Transcendental.Observations.ConnectorVol41ChainReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 m004_max_eq_VOL_4_1
-/


namespace QOU.Observations.ConnectorVol41Chain

open QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice QOU.MathlibExt
open QOU.Observations.LayeredTriangulation (LR RL_isConj_LR)


theorem m004_max_eq_VOL_4_1 :
    cassonRivinVolume m004RegAngles = QOU.Knot.FigureEightVolume.VOL_4_1 := by
  rw [cassonRivinVolume_m004RegAngles, six_Lob_pi_div_three]; rfl


end QOU.Observations.ConnectorVol41Chain
