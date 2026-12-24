import QOU.Transcendental.MassTheory.GammaGammaStageLadder.TracePowEqTwoCos

/-!
# `GammaGammaStageLadder`, step 2 of 9: `vertexPow_feasible_iff_cos`

Split from `QOU.Transcendental.MassTheory.GammaGammaStageLadder` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaGammaStageLadder.lean`.

Archimedean step: T3 vertexPow_feasible_iff_cos
-/

namespace QOU.Mass.GammaGammaStageLadder

open QOU.Mass.GammaGammaWordSelection
open QOU.Mass.GammaGammaSelectorH3
open QOU.Mass.GammaGammaVertexOrder
open QOU.Mass.GammaGammaFrobeniusSelection
open QOU.Mass.GammaGammaNucleonThreshold

/-- Reading 3 for `V^k` on the Hoefsmit block is `cos kθ ≥ 0`, for any `θ` with
`2 cos θ = −1 − h²`. -/
theorem vertexPow_feasible_iff_cos {q b θ : ℝ} (hq1 : 1 < q) (hbr : HoefsmitRoot q b)
    (hθ : 2 * Real.cos θ = -1 - hOf q ^ 2) (y : H3Block → ℝ) (hy : 0 < y .std) (k : ℕ) :
    FrobeniusFeasible (hoefsmitH3 q b) y (vertexPow k) ↔ 0 ≤ Real.cos (k * θ) := by
  rw [vertexPow_feasible_iff_chebyshev hq1 hbr y hy k, ← hθ,
    Polynomial.Chebyshev.C_two_mul_real_cos]
  push_cast
  constructor <;> intro h <;> linarith

/-! ### 2. Onset of a length-`k` knot, `k ≡ 2 (mod 3)` -/

end QOU.Mass.GammaGammaStageLadder
