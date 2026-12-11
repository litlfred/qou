import QOU.Transcendental.MassTheory.GammaGammaStageLadder.ExistsConfinedKnot

/-!
# `GammaGammaStageLadder`, step 8 of 9: `onset_closed_form`

Split from `QOU.Transcendental.MassTheory.GammaGammaStageLadder` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaGammaStageLadder.lean`.

Archimedean step: T3 onset_closed_form
-/

namespace QOU.Mass.GammaGammaStageLadder

open QOU.Mass.GammaGammaWordSelection
open QOU.Mass.GammaGammaSelectorH3
open QOU.Mass.GammaGammaVertexOrder
open QOU.Mass.GammaGammaFrobeniusSelection
open QOU.Mass.GammaGammaNucleonThreshold

/-- The general onset: for `k = 3m + 2`, at `θ = 2π/3 + π/(6k)` the power `V^k` sits on the
boundary of reading 3, so its onset is `h² = −1 − 2 cos(2π/3 + π/(6k))`. -/
theorem onset_closed_form {q b : ℝ} (hq1 : 1 < q) (hbr : HoefsmitRoot q b) (m : ℕ)
    (hx : hOf q ^ 2 = -1 - 2 * Real.cos (2 * Real.pi / 3 + Real.pi / (6 * (3 * m + 2 : ℕ))))
    (y : H3Block → ℝ) (hy : 0 < y .std) :
    FrobeniusFeasible (hoefsmitH3 q b) y (vertexPow (3 * m + 2)) := by
  set δ : ℝ := Real.pi / (6 * (3 * m + 2 : ℕ))
  have hθ : 2 * Real.cos (2 * Real.pi / 3 + δ) = -1 - hOf q ^ 2 := by rw [hx]; ring
  rw [vertexPow_feasible_iff_cos hq1 hbr hθ y hy]
  have hk : ((3 * m + 2 : ℕ) : ℝ) * δ = Real.pi / 6 := by
    have : ((3 * m + 2 : ℕ) : ℝ) ≠ 0 := by positivity
    simp only [δ]; field_simp
  rw [knot_boundary_at_onset hk]

end QOU.Mass.GammaGammaStageLadder
