import QOU.Transcendental.BraidKnotOctonion.LobNearZero

/-!
# `LobNearZero`, step 2 of 7: `continuous_Lob`

Split from `QOU.Transcendental.BraidKnotOctonion.LobNearZero` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 continuous_Lob
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **`Λ` is continuous.**  `Λ(t) = Cl₂(2t)/2`. -/
theorem continuous_Lob : Continuous Lob :=
  (continuous_Cl_2.comp (continuous_const.mul continuous_id)).div_const _

end QOU.Knot.FigureEightVolume
