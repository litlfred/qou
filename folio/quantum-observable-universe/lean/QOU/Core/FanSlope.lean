import QOU.Core.Fan
import QOU.Core.StrandRelation

/-!
# QOU.Core.FanSlope — moving the curves of a surface cut into strips

* `AgreeOff.transport`: let the collapse of the strips agree off the corners with a relation `D`. A bijection that keeps the corners moves the strips, and
  the collapse of the moved strips agrees off the corners with the moved relation.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {A A' I : Type*} {C : A → Prop} {C' : A' → Prop}
  {E : I → R → R → A} {b : I → I} {dead : I → R → Prop}

/-- **The agreement of the collapse with a relation moves with the strips.** -/
theorem AgreeOff.transport {h : IsFan C E b dead} {D : Setoid A} (hD : AgreeOff C h.collapse D) {T : A ≃ A'} (hT : ∀ z, C' (T z) ↔ C z)
    {D' : Setoid A'} (hk : ∀ z z', D' (T z) (T z') ↔ D z z') : AgreeOff C' (h.transport T hT).collapse D' := by
  have tr : ∀ z z', (h.transport T hT).collapse z z' ↔ h.collapse (T.symm z) (T.symm z') := fun z z' => by
    have := (h.transport_iff T hT (T.symm z) (T.symm z')).2
    rwa [T.apply_symm_apply, T.apply_symm_apply] at this
  have tk : ∀ z z', D' z z' ↔ D (T.symm z) (T.symm z') := fun z z' => by
    have := hk (T.symm z) (T.symm z')
    rwa [T.apply_symm_apply, T.apply_symm_apply] at this
  have cor : ∀ z, (∃ k, C k ∧ D k (T.symm z)) → ∃ k, C' k ∧ D' k z := by
    rintro z ⟨k, c, e⟩
    exact ⟨T k, (hT k).2 c, (tk _ _).2 (by rwa [T.symm_apply_apply])⟩
  exact ⟨fun z z' h => (tr _ _).2 (hD.1 _ _ ((tk _ _).1 h)), fun z z' h =>
    (hD.2 _ _ ((tr _ _).1 h)).imp (tk _ _).2 (And.imp (cor z) (cor z'))⟩

end QOU.Core.SimplexGluing
