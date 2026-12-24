import QOU.Transcendental.MassTheory.GammaGammaStageLadder.KnotUnconfinedBeforeOnset

/-!
# `GammaGammaStageLadder`, step 5 of 9: `knot_boundary_at_onset`

Split from `QOU.Transcendental.MassTheory.GammaGammaStageLadder` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaGammaStageLadder.lean`.

Archimedean step: T1 knot_boundary_at_onset
-/

namespace QOU.Mass.GammaGammaStageLadder

open QOU.Mass.GammaGammaWordSelection
open QOU.Mass.GammaGammaSelectorH3
open QOU.Mass.GammaGammaVertexOrder
open QOU.Mass.GammaGammaFrobeniusSelection
open QOU.Mass.GammaGammaNucleonThreshold

theorem knot_boundary_at_onset {m : ℕ} {δ : ℝ}
    (h : ((3 * m + 2 : ℕ) : ℝ) * δ = Real.pi / 6) :
    Real.cos (((3 * m + 2 : ℕ) : ℝ) * (2 * Real.pi / 3 + δ)) = 0 := by
  rw [cos_angle_mod_two, h]
  have : Real.pi / 3 + Real.pi / 6 = Real.pi / 2 := by ring
  rw [this, Real.cos_pi_div_two, neg_zero]

end QOU.Mass.GammaGammaStageLadder
