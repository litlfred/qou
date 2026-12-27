import Mathlib.GroupTheory.GroupAction.Quotient

/-!
# Equivariant maps to a free action
-/

set_option autoImplicit false

namespace MathlibExt.EquivariantFreeMap

/-- **An equivariant map to a free action gives elements of the group.** -/
theorem exists_elements_of_free {Γ Y F : Type*} [Group Γ] [MulAction Γ Y] (D : F → Y) (hfree : ∀ (γ : Γ) (x : F), γ • D x = D x → γ = 1) :
    ∃ g : F → Γ, ∀ x y γ, D y = γ • D x → g y = γ * g x := by
  choose r hr using fun q : MulAction.orbitRel.Quotient Γ Y => q.exists_rep
  have h1 : ∀ x, ∃ g : Γ, D x = g • r (Quotient.mk _ (D x)) := fun x => by
    have := Quotient.exact (hr (Quotient.mk _ (D x)))
    obtain ⟨g, hg⟩ := MulAction.orbitRel_apply.1 this
    exact ⟨g⁻¹, by rw [← hg, inv_smul_smul]⟩
  choose g hg using h1
  refine ⟨g, fun x y γ e => ?_⟩
  have h2 : (Quotient.mk _ (D y) : MulAction.orbitRel.Quotient Γ Y) = Quotient.mk _ (D x) := Quotient.sound (MulAction.orbitRel_apply.2 ⟨γ, e.symm⟩)
  have h3 := hg y
  rw [h2] at h3
  have h4 : r (Quotient.mk _ (D x)) = (g x)⁻¹ • D x := by rw [eq_inv_smul_iff, ← hg]
  have h5 : (γ⁻¹ * (g y * (g x)⁻¹)) • D x = D x := by
    rw [mul_smul, mul_smul, ← h4, ← h3, e, inv_smul_smul]
  have h6 := hfree _ x h5
  rw [inv_mul_eq_one] at h6
  rw [h6, inv_mul_cancel_right]

end MathlibExt.EquivariantFreeMap
