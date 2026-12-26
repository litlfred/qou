/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.MathlibExt.ProjectiveZeros.Points
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Tactic.ComputeDegree

set_option autoImplicit false

/-!
# Finite sets of points of the projective space

* `finite_of_quotients`: the quotients of the coordinates lie in given finite sets.
* `finite_of_squares`: the squares of the coordinates have given proportions.
-/

open MvPolynomial

namespace ProjectiveZeros

/-- Finitely many points of projective space have a nonzero coordinate `v i` and all quotients `v j / v i` in given finite sets. -/
theorem finite_of_quotients {n : ℕ} {I : Set (MvPolynomial (Fin n) ℂ)} (i : Fin n) {F : Fin n → Set ℂ} (hF : ∀ j, (F j).Finite) :
    {x : zeros I | ∃ v, v ≠ 0 ∧ x.1 = proj v ∧ v i ≠ 0 ∧ ∀ j, v j / v i ∈ F j}.Finite := by
  refine Set.Finite.of_finite_image (f := aff i) ((Set.Finite.pi' hF).subset ?_) ?_
  · rintro _ ⟨x, ⟨v, h0, hx, hi, h⟩, rfl⟩ j
    have : aff i x j = v j / v i := by rw [aff, hx, proj_div h0 hi]
    rw [this]; exact h j
  · rintro x ⟨v, h0, hx, hi, h⟩ y ⟨w, w0, hy, wi, h'⟩ hxy
    have e1 : ∀ j, v j / v i = w j / w i := fun j => by
      have := congrFun hxy j
      rwa [aff, aff, hx, hy, proj_div h0 hi, proj_div w0 wi] at this
    refine Subtype.ext ?_
    have : v = (v i / w i) • w := funext fun j => by
      have := e1 j
      rw [Pi.smul_apply, smul_eq_mul, div_mul_eq_mul_div, eq_div_iff wi, (div_eq_div_iff hi wi).1 this, mul_comm]
    rw [hx, hy, this, proj_smul (div_ne_zero hi wi)]

/-- The numbers with `T ^ 4 + a T ^ 2 + b = 0` are finitely many. -/
theorem finite_quartic {k : Type*} [CommRing k] [IsDomain k] (a b : k) : {T : k | T ^ 4 + a * T ^ 2 + b = 0}.Finite := by
  have h : (Polynomial.X ^ 4 + Polynomial.C a * Polynomial.X ^ 2 + Polynomial.C b : Polynomial k).Monic := by monicity!
  exact (Polynomial.finite_setOf_isRoot h.ne_zero).subset fun T hT => by simpa [Polynomial.IsRoot.def] using hT

/-- Finitely many points of projective space have squares of coordinates in given proportions. -/
theorem finite_of_squares {n : ℕ} {I : Set (MvPolynomial (Fin n) ℂ)} {δ : ℂ} (hδ : δ ≠ 0) (a : Fin n → ℂ) :
    {x : zeros I | ∃ v m, v ≠ 0 ∧ x.1 = proj v ∧ ∀ j, δ * v j ^ 2 = m * a j}.Finite := by
  refine (Set.finite_iUnion fun i : Fin n => finite_of_quotients (I := I) i
    fun j => finite_quartic 0 (-(a j / a i) ^ 2)).subset ?_
  rintro x ⟨v, m, h0, hx, h⟩
  obtain ⟨i, hi⟩ := Function.ne_iff.1 h0
  refine Set.mem_iUnion.2 ⟨i, v, h0, hx, hi, fun j => ?_⟩
  have h1 : a i ≠ 0 := fun h2 => mul_ne_zero hδ (pow_ne_zero 2 hi) (by rw [h i, h2, mul_zero])
  have h2 : (v j / v i) ^ 2 = a j / a i := by
    rw [div_pow, div_eq_div_iff (pow_ne_zero 2 hi) h1]
    exact mul_left_cancel₀ hδ (by linear_combination a i * h j - a j * h i)
  change (v j / v i) ^ 4 + 0 * _ + -(a j / a i) ^ 2 = 0
  rw [← h2]; ring

end ProjectiveZeros
