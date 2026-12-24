import QOU.BringsSurface.DominationTowers
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.ImpliesBorelZagier
import QOU.BringsSurface.OhtsukiKappaFormal
import QOU.Core.OhtsukiKappaDependence

/-!
# `OhtsukiKappaDependence`, step 1 of 8: `kappa1_4_1_eq_sym`

Split from `QOU.Transcendental.BringsSurface.OhtsukiKappaDependence` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 kappa1_4_1_eq_sym
-/

namespace QOU.AlgebraicSubstrate

open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky

/-- `κ₁(4₁) = 11√3·π/108 ≈ 0.554216472404899`. -/
noncomputable def kappa1_4_1 : ℝ := 11 * Real.sqrt 3 * Real.pi / 108

/-- `κ₂(4₁) = 2π²/27 ≈ 0.731081807488100`. -/
noncomputable def kappa2_4_1 : ℝ := 2 * Real.pi ^ 2 / 27

theorem kappa1_4_1_eq_sym : kappa1_4_1 = kappa1Sym (Real.sqrt 3) Real.pi := rfl
end QOU.AlgebraicSubstrate
