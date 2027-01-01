import QOU.Core.AlternatingSquare
import MathlibExt.AlternatingFiveTerm

/-!
# The alternating square and Mathlib's exterior power

`AltSq E` is given by generators and relations of abelian groups. Mathlib's second exterior power over the
integers maps to it by `a ∧ b ↦ a ∧ b` (`toAltSq`, `toAltSq_wedge`). So an element that is zero in the
exterior power is zero in `AltSq E`.
-/

set_option autoImplicit false

namespace QOU.Core.AlternatingSquare

/-- The homomorphism from Mathlib's second exterior power over the integers to the alternating square. -/
noncomputable def toAltSq (E : Type*) [AddCommGroup E] : ⋀[ℤ]^2 E →+ AltSq E :=
  (exteriorPower.alternatingMapLinearEquiv
    { toFun := fun m : Fin 2 → E => wedge (m 0) (m 1)
      map_update_add' := fun m i x y => by fin_cases i <;> simp
      map_update_smul' := fun m i c x => by fin_cases i <;> simp
      map_eq_zero_of_eq' := fun m i j h hij => by
        have h01 : m 0 = m 1 := by
          fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | exact h | exact h.symm
        rw [h01]
        exact wedge_self _ }).toAddMonoidHom

theorem toAltSq_wedge {E : Type*} [AddCommGroup E] (a b : E) :
    toAltSq E (exteriorPower.wedge a b) = wedge a b :=
  exteriorPower.alternatingMapLinearEquiv_apply_ιMulti _ ![a, b]

end QOU.Core.AlternatingSquare
