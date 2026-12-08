import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.IsCompactClosedSimplex

/-!
# `LobachevskyMaximum`, step 8 of 17: `continuous_volChart`

Split from `QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobachevskyMaximum.lean`.

Archimedean step: T1 continuous_volChart
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set

theorem continuous_volChart : Continuous volChart := by
  unfold volChart
  exact ((continuous_Lob.comp continuous_fst).add
    (continuous_Lob.comp continuous_snd)).add
    (continuous_Lob.comp ((continuous_const.sub continuous_fst).sub continuous_snd))

end IdealTetrahedronConcavity
