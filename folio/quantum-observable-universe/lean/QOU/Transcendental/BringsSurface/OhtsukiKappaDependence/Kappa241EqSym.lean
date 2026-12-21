import QOU.Transcendental.BringsSurface.OhtsukiKappaDependence.Kappa141EqSym
import QOU.BringsSurface.DominationTowers
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.ImpliesBorelZagier
import QOU.BringsSurface.OhtsukiKappaFormal
import QOU.Core.OhtsukiKappaDependence

/-!
# `OhtsukiKappaDependence`, step 2 of 8: `kappa2_4_1_eq_sym`

Split from `QOU.Transcendental.BringsSurface.OhtsukiKappaDependence` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 kappa2_4_1_eq_sym
-/

namespace QOU.AlgebraicSubstrate
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky
theorem kappa2_4_1_eq_sym : kappa2_4_1 = kappa2Sym Real.pi := rfl
end QOU.AlgebraicSubstrate
