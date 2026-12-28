import QOU.Core.AetherParameterAlgebra
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith

/-!
# The deformation parameter of a universe, over any ordered commutative ring

`parameter_exists_every_item`: let the braiding `T` be a unit of an `R`-algebra with `T² ≠ 1` and
`(T - λ₊)(T - λ₋) = 0`, `λ₊ λ₋ = -1`, and let `q = λ₊` be a unit. Then `T` satisfies the Hecke relation at `q`, `T⁻¹`
satisfies it at `q⁻¹`, and `q² ≠ 1`, so `q ≠ ±1`. If `R` embeds in an ordered commutative ring and `q` is positive
there, then `q` is not a root of unity and exactly one of `q`, `q⁻¹` exceeds `1`. No division in the ordered ring is
used: the image of `q⁻¹` is its inverse there.
-/

set_option autoImplicit false

namespace QOU.Core.ParameterOrdered

open QOU.AetherParameterAlgebra

/-- Of two positive elements with product one, different from one, exactly one exceeds one. -/
theorem one_exceeds {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {x y : K} (hx : 0 < x)
    (hxy : x * y = 1) (h1 : x ≠ 1) : 0 < y ∧ ((1 < x ∧ ¬ 1 < y) ∨ (1 < y ∧ ¬ 1 < x)) := by
  have hy : 0 < y := (mul_pos_iff_of_pos_left hx).1 (hxy ▸ one_pos)
  refine ⟨hy, ?_⟩
  rcases lt_or_gt_of_ne h1 with h | h
  · exact .inr ⟨by nlinarith, h.le.not_gt⟩
  · exact .inl ⟨h, fun h' => by nlinarith⟩

theorem parameter_exists_every_item {R E : Type*} [CommRing R] [Ring E] [Algebra R E] (T : Eˣ) (lp lm : R) (q : Rˣ)
    (hq : lp = q) (hprod : lp * lm = -1) (h : ((T : E) - algebraMap R E lp) * ((T : E) - algebraMap R E lm) = 0)
    (hT : (T : E) * T ≠ 1) :
    ((T : E) - algebraMap R E q) * (T + algebraMap R E ↑q⁻¹) = 0 ∧ (q : R) ^ 2 ≠ 1 ∧ (q : R) ≠ 1 ∧ (q : R) ≠ -1 ∧
      ((↑T⁻¹ : E) - algebraMap R E ↑q⁻¹) * (↑T⁻¹ + algebraMap R E ↑q⁻¹⁻¹) = 0 ∧
    ∀ {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (φ : R →+* K), Function.Injective φ → 0 < φ q →
      (∀ k : ℕ, k ≠ 0 → (q : R) ^ k ≠ 1) ∧
      ((1 < φ q ∧ ¬ 1 < φ ↑q⁻¹) ∨ (1 < φ ↑q⁻¹ ∧ ¬ 1 < φ q)) := by
  have hh := hecke_of_eigenvalues (T : E) lp lm q hq hprod h
  have h2 : (q : R) ^ 2 ≠ 1 := sq_ne_one_of_braid_sq_ne_one (T : E) q hh hT
  refine ⟨hh, h2, fun e => h2 (by rw [e, one_pow]), fun e => h2 (by rw [e, neg_one_sq]), hecke_inv T q hh, ?_⟩
  intro K _ _ _ φ hφ hpos
  have hne : φ q ≠ 1 := fun h1 => h2 (hφ (by rw [map_pow, h1, one_pow, map_one]))
  refine ⟨fun k hk hqk => hne ((pow_eq_one_iff_of_nonneg hpos.le hk).1 (by rw [← map_pow, hqk, map_one])), ?_⟩
  exact (one_exceeds hpos (by rw [← map_mul, Units.mul_inv, map_one]) hne).2

end QOU.Core.ParameterOrdered
