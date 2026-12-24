import QOU.Transcendental.BringsSurface.OhtsukiKappaDependence.Kappa141EqSym
import QOU.Transcendental.BringsSurface.OhtsukiKappaDependence.KappaTailAnnihilated
import QOU.BringsSurface.DominationTowers
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.ImpliesBorelZagier
import QOU.BringsSurface.OhtsukiKappaFormal
import QOU.Core.OhtsukiKappaDependence

/-!
# `OhtsukiKappaDependence`, step 5 of 8: `kappa1_4_1_pos`

Split from `QOU.Transcendental.BringsSurface.OhtsukiKappaDependence` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 kappa1_4_1_pos
-/

namespace QOU.AlgebraicSubstrate
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky

/-- Both tail coefficients are non-zero, so the dependence is not the trivial
one — `288x² − 121y` genuinely relates two non-degenerate quantities. -/
theorem kappa1_4_1_pos : 0 < kappa1_4_1 :=
  kappa1Sym_pos (Real.sqrt_pos.mpr (by norm_num)) Real.pi_pos
end QOU.AlgebraicSubstrate
