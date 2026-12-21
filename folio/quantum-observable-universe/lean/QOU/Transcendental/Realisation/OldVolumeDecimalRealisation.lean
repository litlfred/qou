import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct

/-!
# Rational decimal-literal check for `QOU.Archimedean.vol_5_2`

Realisation helper for `QOU.Transcendental.Audit.OldVolumeCarriersRefuted` (bean `qou-tnz0`):
records that the legacy decimal carrier `vol_5_2 = 2.82812208833078` equals
`282812208833078 / 10 ^ 14`.
-/

set_option autoImplicit false

namespace QOU.Audit.ChunkC

theorem vol_5_2_eq_rat :
    QOU.Archimedean.vol_5_2 = ((282812208833078 / 10 ^ 14 : ℚ) : ℝ) := by
  unfold QOU.Archimedean.vol_5_2
  push_cast
  norm_num

end QOU.Audit.ChunkC
