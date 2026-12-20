import QOU.Transcendental.BringsSurface.OhtsukiKappaDependence.Kappa241Pos
import QOU.BringsSurface.DominationTowers
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.ImpliesBorelZagier
import QOU.BringsSurface.OhtsukiKappaFormal
import QOU.Core.OhtsukiKappaDependence

/-!
# `OhtsukiKappaDependence`, step 7 of 8: `ohtsuki_4_1_grade_zero`

Split from `QOU.Transcendental.BringsSurface.OhtsukiKappaDependence` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 ohtsuki_4_1_grade_zero
-/

namespace QOU.AlgebraicSubstrate
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky

/-- **The 4₁ tower has grade `0`.** Its leading coefficient is `Vol(4₁) ≠ 0`, so
by `grade_pos_iff_leading_vanishes` the grade cannot be positive — and grade `0`
is exactly the "no relation" reading.

This is the machinery of `DominationTowers` running on real data: the head is
read by the grade, the (dependent, arithmetic) tail is not. -/
theorem ohtsuki_4_1_grade_zero {κ : ℕ → ℝ} (h : κ 0 = vol_4_1) :
    ohtsukiVal κ = 0 := by
  have hne : κ 0 ≠ 0 := by rw [h]; exact vol_4_1_ne_zero
  by_contra hcon
  exact hne ((grade_pos_iff_leading_vanishes κ).mp
    (lt_of_le_of_ne (by simp) (Ne.symm hcon)))

end QOU.AlgebraicSubstrate
