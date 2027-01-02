import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic

/-!
# Algebra of the transform `τ ↦ -1/τ`

The transform keeps the upper half-plane and is an involution.  A product over a point and its
transform is invariant for every function.  A Laurent polynomial over a domain which takes one
value at infinitely many units is constant.

-- Ref: [garoufalidis-kashaev2017] the figure-eight state integral, a pairing that uses both nomes
-/

namespace MathlibExt.ModularLaw

theorem S_im_pos {τ : ℂ} (h : 0 < τ.im) : 0 < (-1 / τ).im := by
  have h0 : τ ≠ 0 := by rintro rfl; simp at h
  rw [neg_div, one_div, Complex.neg_im, Complex.inv_im, neg_div, neg_neg]
  exact div_pos h (Complex.normSq_pos.mpr h0)

theorem S_S (τ : ℂ) : -1 / (-1 / τ) = τ := by
  rw [neg_div, neg_div, div_neg, neg_neg, one_div_one_div]

/-- A product over `τ` and `-1/τ` is unchanged by the transform, for every function. -/
theorem pairing_S {R : Type*} [CommSemiring R] (g : ℂ → R) (τ : ℂ) :
    g (-1 / τ) * g (-1 / (-1 / τ)) = g τ * g (-1 / τ) := by
  rw [S_S, mul_comm]

open LaurentPolynomial in
/-- A Laurent polynomial over a domain which takes the value `a` at infinitely many units is the
constant `a`. -/
theorem eq_C_of_infinite {R : Type*} [CommRing R] [IsDomain R] {P : R[T;T⁻¹]} {a : R}
    {s : Set Rˣ} (hs : s.Infinite) (h : ∀ x ∈ s, eval₂ (RingHom.id R) x P = a) : P = C a := by
  obtain ⟨n, p, hp⟩ := exists_T_pow (P - C a)
  suffices p = 0 by
    rw [this, map_zero] at hp
    have h1 : (P - C a) * T n * T (-n) = 0 := by rw [← hp, zero_mul]
    rw [mul_assoc, ← T_add, add_neg_cancel, T_zero, mul_one] at h1
    exact sub_eq_zero.mp h1
  refine Polynomial.eq_zero_of_infinite_isRoot p
    ((hs.image Units.val_injective.injOn).mono ?_)
  rintro _ ⟨x, hx, rfl⟩
  have h3 := congrArg (eval₂ (RingHom.id R) x) hp
  rw [eval₂_toLaurent, map_mul, map_sub, h x hx, eval₂_C] at h3
  simpa [Polynomial.IsRoot, Polynomial.eval₂_id] using h3

end MathlibExt.ModularLaw
