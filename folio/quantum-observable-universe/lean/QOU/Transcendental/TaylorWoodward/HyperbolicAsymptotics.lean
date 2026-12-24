/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatCase
import QOU.Transcendental.TaylorWoodward.SingleTermCases

set_option autoImplicit false

/-!
# Taylor and Woodward, Theorem 9.0.6

The asymptotics of the quantum `6j` symbols for real `q` and hyperbolic tetrahedra, all cases that the paper states:
(a), (b), (d), (e), (f), (g). The published theorem has no case (c).

Three places of the printed statement are corrected:

* (a) the phase is `r / (2π) (∑ θ l - 2 Vol)`, not `+ 2 Vol`, because with exterior angles `2 dVol = ∑ l dθ`;
* (b) the constant is `3^(-2/3)`, as in `Ai(0)`, not `3^(-1/3)`;
* (f) needs three vertices that coincide. For two opposite edges of length zero the symbol is of order `r⁻¹`, and this
  configuration is part of (d).

The paper leaves the proof out. Here it starts from the three term recurrence of the `6j` symbols.

Cited result: arxiv-math-0305113v3#theorem:9.0.6
-- Ref: [arxiv-math-0305113v3] Taylor, Woodward, Theorem 9.0.6
-/

namespace QOU.TaylorWoodward

open MathlibExt.QuantumSixJ QOU.FluidDynamics

/-- **Taylor and Woodward, Theorem 9.0.6**, corrected. `τ` is a hyperbolic tetrahedron with the edge lengths
`2π j_ab / (r - 2)`. -/
theorem hyperbolic_asymptotics {r : ℝ} (hr : 2 < r) {n : Fin 4 → Fin 4 → ℕ} (h : Labels n) {τ : Fin 4 → H3} (hτ : HasEdges (edge r n) τ) :
    CaseA r n ∧ CaseB r n ∧ CaseD r n ∧ CaseE r n ∧ CaseF r n ∧ CaseG r n :=
  ⟨oscillating_case hr h hτ, flat_case hr h, single_term_cases hr h⟩

end QOU.TaylorWoodward
