/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Data.Set.Countable

/-!
# Nonnegative square roots of a countable family

The counting step of `QOU.Transcendental.MathlibExt.Rado.Generic` that uses no analysis: in an
ordered ring, squaring is injective on the nonnegative elements, so the nonnegative `ρ` whose
square is one of countably many values `g i` form a countable set. `Generic` uses it with the
ring `ℝ`, the index type `ℚ` and `g = h ∘ (↑)` for the exceptional radii of an analytic curve.

TODO upstream: `Mathlib.Data.Set.Countable`.
-/

set_option autoImplicit false

namespace MathlibExt.Rado

open Set

/-- The nonnegative elements whose square lies in a countable family form a countable set. -/
theorem countable_setOf_nonneg_sq_eq {R ι : Type*} [Semiring R] [LinearOrder R]
    [IsStrictOrderedRing R] [Countable ι] (P : ι → Prop) (g : ι → R) :
    {ρ : R | 0 ≤ ρ ∧ ∃ i, P i ∧ g i = ρ ^ 2}.Countable := by
  have hmaps : MapsTo (fun ρ : R => ρ ^ 2) {ρ : R | 0 ≤ ρ ∧ ∃ i, P i ∧ g i = ρ ^ 2} (range g) :=
    fun ρ ⟨_, i, _, hi⟩ => ⟨i, hi⟩
  have hinj : InjOn (fun ρ : R => ρ ^ 2) {ρ : R | 0 ≤ ρ ∧ ∃ i, P i ∧ g i = ρ ^ 2} :=
    fun a ha b hb h => (pow_left_inj₀ ha.1 hb.1 two_ne_zero).1 h
  exact hmaps.countable_of_injOn hinj (countable_range g)

end MathlibExt.Rado
