import QOU.Transcendental.BringsSurface.OhtsukiKappaDependence.Kappa141EqSym
import QOU.Transcendental.BringsSurface.OhtsukiKappaDependence.Kappa41Relation
import QOU.BringsSurface.DominationTowers
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.ImpliesBorelZagier
import QOU.BringsSurface.OhtsukiKappaFormal
import QOU.Core.OhtsukiKappaDependence

/-!
# `OhtsukiKappaDependence`, step 4 of 8: `kappa_tail_annihilated`

Split from `QOU.Transcendental.BringsSurface.OhtsukiKappaDependence` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 kappa_tail_annihilated
-/

namespace QOU.AlgebraicSubstrate
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky

/-- The same statement as an annihilator: `288x² − 121y` kills `(κ₁, κ₂)`, so
the tail coefficients are **algebraically dependent over `ℚ`**. -/
theorem kappa_tail_annihilated : 288 * kappa1_4_1 ^ 2 - 121 * kappa2_4_1 = 0 :=
  sub_eq_zero_of_eq kappa_4_1_relation
end QOU.AlgebraicSubstrate
