import HeckeTemperleyLieb.HeckeNoScalarCommutation
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots

/-!
# Blitvić's commutation relation for Hecke generators: every item

Serves `prop:hecke-no-scalar-commutation`. The adjacent case is `no_scalar_commutation`, proved with
the Markov trace as witness; this file adds the distant generators in either order and the meaning of
the condition `q⁴ + q² + 1 ≠ 0`.
-/

namespace HeckeTemperleyLieb.HeckeNoScalarCommutation

open QOU.SchurWeyl

/-- **Every item.** Over a commutative ring with `q`, `1 + q²` units and `q⁴ + q² + 1 ≠ 0`, no scalar
`μ` gives `σ₁σ₂ = μ σ₂σ₁` in `H_3(q)`. Distant generators of `H_n(q)` commute. The condition says that
`q²` is not a root of `x² + x + 1`; in a domain in which `3 ≠ 0` the roots of `x² + x + 1` are the
primitive cube roots of unity. It holds for every `q > 0` in a linearly ordered ring, and for every
`q` that is not a root of unity. -/
theorem no_scalar_commutation_every_item {R : Type*} [CommRing R] :
    (∀ q qi wi : R, q * qi = 1 → (1 + q ^ 2) * wi = 1 → q ^ 4 + q ^ 2 + 1 ≠ 0 →
      ¬ ∃ μ : R, Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 1 =
        μ • (Hecke.σ R q qi 2 1 * Hecke.σ R q qi 2 0)) ∧
    (∀ (q qi : R) (n : ℕ) (i j : Fin n), (i : ℕ) + 2 ≤ j ∨ (j : ℕ) + 2 ≤ i →
      Hecke.σ R q qi n i * Hecke.σ R q qi n j = Hecke.σ R q qi n j * Hecke.σ R q qi n i) ∧
    (∀ q : R, q ^ 4 + q ^ 2 + 1 = (q ^ 2) ^ 2 + q ^ 2 + 1) ∧
    (∀ [IsDomain R], (3 : R) ≠ 0 → ∀ x : R, x ^ 2 + x + 1 = 0 ↔ IsPrimitiveRoot x 3) ∧
    (∀ [LinearOrder R] [IsStrictOrderedRing R] (q : R), 0 < q → q ^ 4 + q ^ 2 + 1 ≠ 0) ∧
    ∀ q : R, (∀ k : ℕ, 0 < k → q ^ k ≠ 1) → q ^ 4 + q ^ 2 + 1 ≠ 0 := by
  refine ⟨fun q qi wi h1 h2 h3 ⟨μ, h⟩ => no_scalar_commutation h1 h2 h3 μ h, ?_,
    fun q => by ring, ?_, ?_, ?_⟩
  · rintro q qi n i j (h | h)
    · exact (Hecke.σ_commute R q qi n j i h).symm
    · exact Hecke.σ_commute R q qi n i j h
  · intro _ h3 x
    constructor
    · intro h
      have hx3 : x ^ 3 = 1 := by linear_combination (x - 1) * h
      have hx1 : x ≠ 1 := by
        rintro rfl
        exact h3 (by linear_combination h)
      have := orderOf_eq_prime (p := 3) hx3 hx1
      exact this ▸ IsPrimitiveRoot.orderOf x
    · intro h
      have h1 : x - 1 ≠ 0 := sub_ne_zero.2 (h.ne_one (by norm_num))
      refine (mul_eq_zero.1 ?_).resolve_left h1
      linear_combination h.pow_eq_one
  · intro _ _ q hq
    positivity
  · intro q hq h
    exact hq 6 (by norm_num) (by linear_combination (q ^ 2 - 1) * h)

end HeckeTemperleyLieb.HeckeNoScalarCommutation
