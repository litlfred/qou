import QOU.Core.HyperbolicVolume.TruncatedChain
import Mathlib.Tactic.Ring

/-!
# Additive relations pass to the boundary sum

If an additive relation holds for the terms of all triangles of the boundary of a truncated
tetrahedron, it holds for the sums over the boundary. Integrals and derivatives are such relations.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedChain

variable {M N : Type*} [CommRing M] [CommRing N]

theorem surface_rel {R : M → N → Prop} (hadd : ∀ {a b c d}, R a b → R c d → R (a + c) (b + d))
    (hneg : ∀ {a b}, R a b → R (-a) (-b)) {T : Fin 4 × Fin 4 → Fin 4 × Fin 4 → Fin 4 × Fin 4 → M}
    {t : Fin 4 × Fin 4 → Fin 4 × Fin 4 → Fin 4 × Fin 4 → N}
    (h : ∀ a b c, a.1 ≠ a.2 ∧ b.1 ≠ b.2 ∧ c.1 ≠ c.2 ∧ a ≠ b ∧ b ≠ c ∧ c ≠ a →
      R (T a b c) (t a b c)) : R (surface T) (surface t) := by
  have hsub : ∀ {a b c d}, R a b → R c d → R (a - c) (b - d) := fun h h' => by
    rw [sub_eq_add_neg, sub_eq_add_neg]; exact hadd h (hneg h')
  have htwo : ∀ {a b}, R a b → R (2 * a) (2 * b) := fun h => by
    rw [two_mul, two_mul]; exact hadd h h
  unfold surface hexagon quad
  refine hadd (hadd (hsub (hneg ?_) ?_) (htwo ?_)) ?_
  all_goals repeat' first | apply hadd | apply hsub
  all_goals exact h _ _ _ (by decide)

theorem outer_rel {R : M → N → Prop} (hadd : ∀ {a b c d}, R a b → R c d → R (a + c) (b + d))
    (hneg : ∀ {a b}, R a b → R (-a) (-b)) {T : Fin 4 × Fin 4 → Fin 4 × Fin 4 → Fin 4 × Fin 4 → M}
    {t : Fin 4 × Fin 4 → Fin 4 × Fin 4 → Fin 4 × Fin 4 → N}
    (h : ∀ a b c, a.1 ≠ a.2 ∧ b.1 ≠ b.2 ∧ c.1 ≠ c.2 ∧ a ≠ b ∧ b ≠ c ∧ c ≠ a →
      R (T a b c) (t a b c)) : R (outer T) (outer t) := by
  have hsub : ∀ {a b c d}, R a b → R c d → R (a - c) (b - d) := fun h h' => by
    rw [sub_eq_add_neg, sub_eq_add_neg]; exact hadd h (hneg h')
  unfold outer hexagon
  refine hadd (hneg ?_) ?_
  all_goals repeat' first | apply hadd | apply hsub
  all_goals exact h _ _ _ (by decide)

end QOU.HyperbolicVolume.TruncatedChain
