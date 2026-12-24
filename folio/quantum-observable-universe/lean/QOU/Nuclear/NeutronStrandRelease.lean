import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Ring

/-!
# Strand release for the pair-production step (pass 5, scope a)

Pure algebra and finite combinatorics, no measured value.

* `v_perm_moves_all`: the permutation of `V = σ₀σ₁⁻¹` in `S₃` (the 3-cycle `s₀s₁`)
  moves every strand, so three strands are raised.
* `v_perm_cube`: that 3-cycle cubed is the identity, so `V³` returns every strand.
* `release_cube`: with `[2] = 2 + P`, `(2 + P)³ = 8 + 12P + 6P² + P³`, i.e.
  `([2]/2)³ = 1 + (3/2)P + (3/4)P² + (1/8)P³`: the first-order coefficient is `κ = 3/2`.

-- Ref: [leitner2026] docs/audits/2026-12-07-neutron-static-reading.md §pass 5
-/

namespace QOU.Nuclear.NeutronStrandRelease

/-- The image of `V = σ₀σ₁⁻¹` in `S₃`. -/
def vPerm : Equiv.Perm (Fin 3) := Equiv.swap 0 1 * Equiv.swap 1 2

theorem v_perm_moves_all : ∀ i : Fin 3, vPerm i ≠ i := by decide

theorem v_perm_cube : vPerm ^ 3 = 1 := by decide

theorem release_cube {R : Type*} [CommRing R] (P : R) :
    (2 + P) ^ 3 = 8 + 12 * P + 6 * P ^ 2 + P ^ 3 := by ring

end QOU.Nuclear.NeutronStrandRelease
