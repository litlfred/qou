import QOU.Transcendental.Representations.SU2Irreducibles.Defs
import MathlibExt.SL2UnitaryIrreducible

/-!
# The irreducible representations of `SU(2)` are the `V(n)`: `eq_bot_or_top`

Part of `QOU.Transcendental.Representations.SU2Irreducibles`.

Archimedean step: T3 `eq_bot_or_top`

The statement reads `IsSU2 q`, whose continuity fields are the only analytic part. The proof uses
only that `q` reaches every unitary element: `SL2.eq_bot_or_top_of_unitary_surj`, with the unitary
primitive root of unity of `Complex.exists_primitiveRoot_mul_star_eq_one` (no `exp`, no `π`).

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V
-/

set_option autoImplicit false

namespace QOU.SU2

variable {G : Type*} [Group G] [TopologicalSpace G] {q : G →* SL2 ℂ}

/-- **`V(n)` is irreducible under `SU(2)`**: a subspace stable under `G` is `0` or everything. -/
theorem IsSU2.eq_bot_or_top (h : IsSU2 q) {n : ℕ} (p : Submodule ℂ (Fin (n + 1) → ℂ))
    (hp : ∀ x, ∀ v ∈ p, SL2.repV n (q x) v ∈ p) : p = ⊥ ∨ p = ⊤ :=
  SL2.eq_bot_or_top_of_unitary_surj q h.surj p hp

end QOU.SU2
