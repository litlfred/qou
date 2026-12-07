import QOU.Transcendental.MassTheory.GammaGammaStageLadder.VertexPowFeasibleIffCos

/-!
# `GammaGammaStageLadder`, step 3 of 9: `cos_angle_mod_two`

Split from `QOU.Transcendental.MassTheory.GammaGammaStageLadder` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaGammaStageLadder.lean`.

Archimedean step: T1 cos_angle_mod_two
-/

namespace QOU.Mass.GammaGammaStageLadder

open QOU.Mass.GammaGammaWordSelection
open QOU.Mass.GammaGammaSelectorH3
open QOU.Mass.GammaGammaVertexOrder
open QOU.Mass.GammaGammaFrobeniusSelection
open QOU.Mass.GammaGammaNucleonThreshold

theorem cos_angle_mod_two {m : ℕ} (δ : ℝ) :
    Real.cos (((3 * m + 2 : ℕ) : ℝ) * (2 * Real.pi / 3 + δ)) =
      -Real.cos (Real.pi / 3 + ((3 * m + 2 : ℕ) : ℝ) * δ) := by
  have e : ((3 * m + 2 : ℕ) : ℝ) * (2 * Real.pi / 3 + δ) =
      (Real.pi / 3 + ((3 * m + 2 : ℕ) : ℝ) * δ) + Real.pi + (m : ℝ) * (2 * Real.pi) := by
    push_cast; ring
  rw [e, Real.cos_add_nat_mul_two_pi, Real.cos_add_pi]

end QOU.Mass.GammaGammaStageLadder
