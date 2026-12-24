import QOU.Transcendental.BringsSurface.OhtsukiKappaDependence.Kappa141EqSym
import QOU.Transcendental.BringsSurface.OhtsukiKappaDependence.Kappa241EqSym
import QOU.BringsSurface.DominationTowers
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.ImpliesBorelZagier
import QOU.BringsSurface.OhtsukiKappaFormal
import QOU.Core.OhtsukiKappaDependence

/-!
# `OhtsukiKappaDependence`, step 3 of 8: `kappa_4_1_relation`

Split from `QOU.Transcendental.BringsSurface.OhtsukiKappaDependence` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 kappa_4_1_relation
-/

namespace QOU.AlgebraicSubstrate
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky

/-- **`288·κ₁² = 121·κ₂`** — an exact rational relation among the 4₁ Ohtsuki
tail coefficients. Verified symbolically against the witness closed forms. -/
theorem kappa_4_1_relation : 288 * kappa1_4_1 ^ 2 = 121 * kappa2_4_1 :=
  kappaSym_relation (Real.sqrt 3) Real.pi (Real.sq_sqrt (by norm_num))
end QOU.AlgebraicSubstrate
