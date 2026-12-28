import BraidKnotOctonion.TrefoilOperatorAlgebra
import Mathlib.Algebra.Star.BigOperators
import Mathlib.Tactic.LinearCombination

/-!
# Unitarity and eigenvalues of the diagonal and antidiagonal endomorphisms

Over a commutative ring with involution, `dg a b` and `ad a b` preserve the form `∑ v̄ᵢ wᵢ` when `ā a = b̄ b = 1`. Over a
domain the eigenvalues of `dg a b` are `a` and `b`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.TrefoilOperators

/-- `f` preserves the hermitian product. -/
def IsUnitary {R : Type*} [CommRing R] [StarRing R] (f : Module.End R (Fin 2 → R)) : Prop := ∀ v w, ∑ i, star (f v i) * f w i = ∑ i, star (v i) * w i

theorem dg_unitary {R : Type*} [CommRing R] [StarRing R] {a b : R} (ha : star a * a = 1) (hb : star b * b = 1) : IsUnitary (dg a b) := fun v w => by
  simp only [Fin.sum_univ_two, dg_apply, Matrix.cons_val_zero, Matrix.cons_val_one, star_mul']
  linear_combination (star (v 0) * w 0) * ha + (star (v 1) * w 1) * hb

theorem ad_unitary {R : Type*} [CommRing R] [StarRing R] {a b : R} (ha : star a * a = 1) (hb : star b * b = 1) : IsUnitary (ad a b) := fun v w => by
  simp only [Fin.sum_univ_two, ad_apply, Matrix.cons_val_zero, Matrix.cons_val_one, star_mul']
  linear_combination (star (v 1) * w 1) * ha + (star (v 0) * w 0) * hb

/-- Over a domain the eigenvalues of a diagonal endomorphism are its entries. -/
theorem eigen_dg {R : Type*} [CommRing R] [IsDomain R] (a b x : R) : (∃ v : Fin 2 → R, v ≠ 0 ∧ dg a b v = x • v) ↔ x = a ∨ x = b := by
  simp only [dg_apply]
  constructor
  · rintro ⟨v, hv, h⟩
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    simp at h0 h1
    by_cases v0 : v 0 = 0
    · refine Or.inr (h1.resolve_right fun v1 => hv (funext fun i => ?_)).symm
      fin_cases i <;> simp [v0, v1]
    · exact Or.inl (h0.resolve_right v0).symm
  · rintro (rfl | rfl)
    · exact ⟨![1, 0], fun h => by simpa using congrFun h 0, by ext i; fin_cases i <;> simp⟩
    · exact ⟨![0, 1], fun h => by simpa using congrFun h 1, by ext i; fin_cases i <;> simp⟩

end QOU.BraidKnot.TrefoilOperators
