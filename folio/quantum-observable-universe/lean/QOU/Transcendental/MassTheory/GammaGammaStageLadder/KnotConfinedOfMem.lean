import QOU.Transcendental.MassTheory.GammaGammaStageLadder.KnotBoundaryAtOnset

/-!
# `GammaGammaStageLadder`, step 6 of 9: `knot_confined_of_mem`

Split from `QOU.Transcendental.MassTheory.GammaGammaStageLadder` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaGammaStageLadder.lean`.

Archimedean step: T3 knot_confined_of_mem
-/

namespace QOU.Mass.GammaGammaStageLadder

open QOU.Mass.GammaGammaWordSelection
open QOU.Mass.GammaGammaSelectorH3
open QOU.Mass.GammaGammaVertexOrder
open QOU.Mass.GammaGammaFrobeniusSelection
open QOU.Mass.GammaGammaNucleonThreshold

/-- Confined (`cos ≥ 0`) whenever `π/6 ≤ kδ ≤ 7π/6`. -/
theorem knot_confined_of_mem {m : ℕ} {δ : ℝ}
    (h0 : Real.pi / 6 ≤ ((3 * m + 2 : ℕ) : ℝ) * δ)
    (h1 : ((3 * m + 2 : ℕ) : ℝ) * δ ≤ 7 * Real.pi / 6) :
    0 ≤ Real.cos (((3 * m + 2 : ℕ) : ℝ) * (2 * Real.pi / 3 + δ)) := by
  rw [cos_angle_mod_two]
  have : Real.cos (Real.pi / 3 + ((3 * m + 2 : ℕ) : ℝ) * δ) ≤ 0 := by
    apply Real.cos_nonpos_of_pi_div_two_le_of_le <;> linarith
  linarith

/-! ### 3. No clean period-3 band for any `δ > 0` -/

end QOU.Mass.GammaGammaStageLadder
