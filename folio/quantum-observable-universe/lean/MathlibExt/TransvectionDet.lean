import MathlibExt.CoordinateTransvections
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.StdBasis

/-!
# The determinant of a coordinate transvection is `1`

Computed with the determinant of the standard basis, an alternating map: replacing `e j` by
`e j + w` adds `det(e with w in place j) = ∑ w i det(e with e i in place j) = 0`.
-/

open CoordTransvection in
/-- The coordinate transvection `x ↦ x + x j • w` has determinant `1`. -/
theorem CoordTransvection.det_τ {A : Type*} [CommRing A] {n : ℕ} (j : Fin n) (w : Fin n → A)
    (hw : w j = 0) : LinearMap.det ((τ j w hw : (Fin n → A) ≃ₗ[A] (Fin n → A)) :
      (Fin n → A) →ₗ[A] (Fin n → A)) = 1 := by
  set e := Pi.basisFun A (Fin n)
  have h1 : ((τ j w hw : (Fin n → A) ≃ₗ[A] (Fin n → A)) : (Fin n → A) →ₗ[A] (Fin n → A)) ∘ e =
      Function.update e j (e j + w) := by
    funext i
    by_cases hi : i = j
    · subst hi
      rw [Function.update_self, Function.comp_apply]
      change τ i w hw (e i) = _
      rw [τ_apply, Pi.basisFun_apply, Pi.single_eq_same, one_smul]
    · rw [Function.update_of_ne hi, Function.comp_apply]
      change τ j w hw (e i) = _
      rw [τ_apply, Pi.basisFun_apply, Pi.single_eq_of_ne' hi, zero_smul, add_zero]
  have hw' : w = ∑ i, w i • e i := (e.sum_repr w).symm
  have h2 : e.det (Function.update e j w) = 0 := by
    rw [hw', AlternatingMap.map_update_sum]
    refine Finset.sum_eq_zero fun i _ => ?_
    rw [AlternatingMap.map_update_smul]
    by_cases hi : i = j
    · subst hi; rw [hw, zero_smul]
    · rw [show (e i) = (⇑e) i from rfl, AlternatingMap.map_update_self (f := e.det) (v := ⇑e)
        (Ne.symm hi), smul_zero]
  have := e.det_comp ((τ j w hw : (Fin n → A) ≃ₗ[A] (Fin n → A)) : (Fin n → A) →ₗ[A] (Fin n → A)) e
  rw [e.det_self, mul_one, h1, AlternatingMap.map_update_add, Function.update_eq_self, e.det_self,
    h2, add_zero] at this
  exact this.symm
