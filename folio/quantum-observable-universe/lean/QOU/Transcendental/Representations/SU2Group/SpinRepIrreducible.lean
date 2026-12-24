import QOU.Transcendental.Representations.SU2Group

/-!
# `SU(2)` itself: its irreducible representations, Clebsch–Gordan, and `Sym²` of the adjoint

`spinRep_irreducible`

Part of `QOU.Transcendental.Representations.SU2Group`.

Archimedean step: T3 `spinRep_irreducible`

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V
-/

set_option autoImplicit false

open TensorProduct Sl2Mod

namespace QOU.SU2

/-- `V_{n/2}` is irreducible. -/
theorem spinRep_irreducible {n : ℕ} (p : Submodule ℂ (Fin (n + 1) → ℂ))
    (hp : ∀ u, ∀ v ∈ p, spinRep n u v ∈ p) : p = ⊥ ∨ p = ⊤ := isSU2.eq_bot_or_top p hp

end QOU.SU2
