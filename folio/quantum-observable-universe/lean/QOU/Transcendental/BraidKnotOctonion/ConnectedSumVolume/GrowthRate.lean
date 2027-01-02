import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.BraidsAndKnots.ColouredJonesConnectedSum

/-!
# The growth rates of the coloured Jones polynomials add under connected sum

Let `L` be a connected sum of the links `L₁` and `L₂` in `ℝ³`, and let `r N` be any units of `ℂ`. If `J_N(L₁)` and `J_N(L₂)` are not
zero for all large `N`, and `(2π/N) log |J_N(Lᵢ; r N)|` tends to `vᵢ`, then `(2π/N) log |J_N(L; r N)|` tends to `v₁ + v₂`. With
`r N = e^{πi/2N}` this is the growth rate in the volume conjecture.

Archimedean step: T3 `growthRate_connectedSum`
-/

set_option autoImplicit false

namespace QOU.LinkCarrier.KashaevJones

open QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid PolygonalLink Filter

/-- **The growth rate of the coloured Jones polynomials is additive under connected sum.** -/
theorem growthRate_connectedSum {L L₁ L₂ : PolygonalLink ℝ (Fin 3 → ℝ)} (h : IsConnectedSum L L₁ L₂) (h0 : 0 < L.k)
    (h1 : 0 < L₁.k) (h2 : 0 < L₂.k) (r : ℕ → ℂˣ) {v₁ v₂ : ℝ}
    (n1 : ∀ᶠ N in atTop, colouredJonesR3 (N + 1) (r (N + 1)) ⟨⟦L₁⟧, h1⟩ ≠ 0)
    (n2 : ∀ᶠ N in atTop, colouredJonesR3 (N + 1) (r (N + 1)) ⟨⟦L₂⟧, h2⟩ ≠ 0)
    (t1 : Tendsto (fun N : ℕ => (2 * Real.pi / ((N + 1 : ℕ) : ℝ)) *
      Real.log ‖colouredJonesR3 (N + 1) (r (N + 1)) ⟨⟦L₁⟧, h1⟩‖) atTop (nhds v₁))
    (t2 : Tendsto (fun N : ℕ => (2 * Real.pi / ((N + 1 : ℕ) : ℝ)) *
      Real.log ‖colouredJonesR3 (N + 1) (r (N + 1)) ⟨⟦L₂⟧, h2⟩‖) atTop (nhds v₂)) :
    Tendsto (fun N : ℕ => (2 * Real.pi / ((N + 1 : ℕ) : ℝ)) *
      Real.log ‖colouredJonesR3 (N + 1) (r (N + 1)) ⟨⟦L⟧, h0⟩‖) atTop (nhds (v₁ + v₂)) := by
  refine (t1.add t2).congr' ?_
  filter_upwards [n1, n2] with N a b
  rw [colouredJonesR3_connectedSum (N + 1) (r (N + 1)) h h0 h1 h2, norm_mul,
    Real.log_mul (norm_ne_zero_iff.2 a) (norm_ne_zero_iff.2 b), mul_add]

end QOU.LinkCarrier.KashaevJones
