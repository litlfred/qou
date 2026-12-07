import QOU.Transcendental.MassTheory.GammaGammaStageLadder.CosAngleModTwo

/-!
# `GammaGammaStageLadder`, step 4 of 9: `knot_unconfined_before_onset`

Split from `QOU.Transcendental.MassTheory.GammaGammaStageLadder` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaGammaStageLadder.lean`.

Archimedean step: T3 knot_unconfined_before_onset
-/

namespace QOU.Mass.GammaGammaStageLadder

open QOU.Mass.GammaGammaWordSelection
open QOU.Mass.GammaGammaSelectorH3
open QOU.Mass.GammaGammaVertexOrder
open QOU.Mass.GammaGammaFrobeniusSelection
open QOU.Mass.GammaGammaNucleonThreshold

theorem knot_unconfined_before_onset {m : ℕ} {δ : ℝ}
    (h0 : 0 ≤ ((3 * m + 2 : ℕ) : ℝ) * δ) (h1 : ((3 * m + 2 : ℕ) : ℝ) * δ < Real.pi / 6) :
    Real.cos (((3 * m + 2 : ℕ) : ℝ) * (2 * Real.pi / 3 + δ)) < 0 := by
  rw [cos_angle_mod_two]
  have : 0 < Real.cos (Real.pi / 3 + ((3 * m + 2 : ℕ) : ℝ) * δ) := by
    apply Real.cos_pos_of_mem_Ioo
    constructor <;> nlinarith [Real.pi_pos]
  linarith

end QOU.Mass.GammaGammaStageLadder
