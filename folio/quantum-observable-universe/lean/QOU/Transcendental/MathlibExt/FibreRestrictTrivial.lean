import Mathlib.Topology.Homotopy.Equiv
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# A trivialised bundle over a contractible set has the homotopy type of the fibre

Let `p : E → B` be continuous, and let `e : p⁻¹(U) ≅ U × F` be a homeomorphism over `U`
(its first coordinate is `p`). For `W ⊆ U` the trivialisation restricts to `p⁻¹(W) ≅ W × F`,
so when `W` is contractible, `p⁻¹(W)` is homotopy equivalent to `F` (`preimage_hequiv`). This is
the hypothesis on the members of a good cover in `MathlibExt.FibreEuler.euler_mul`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.FibreRestrictTrivial

open Set

universe u

variable {E B F : Type u} [TopologicalSpace E] [TopologicalSpace B] [TopologicalSpace F]

/-- The restriction of a trivialisation over `U` to `W ⊆ U`. -/
def restrict (p : C(E, B)) {U W : Set B} (hWU : W ⊆ U) (e : p ⁻¹' U ≃ₜ U × F)
    (he : ∀ z, ((e z).1 : B) = p z) : p ⁻¹' W ≃ₜ W × F where
  toFun z := (⟨p z, z.2⟩, (e ⟨z, hWU z.2⟩).2)
  invFun wf := ⟨(e.symm (⟨wf.1, hWU wf.1.2⟩, wf.2)).1, by
    have h := he (e.symm (⟨wf.1, hWU wf.1.2⟩, wf.2))
    rw [Homeomorph.apply_symm_apply] at h
    show p _ ∈ W
    rw [← h]
    exact wf.1.2⟩
  left_inv z := by
    have h : e ⟨z, hWU z.2⟩ = (⟨p z, hWU z.2⟩, (e ⟨z, hWU z.2⟩).2) :=
      Prod.ext (Subtype.ext (he _)) rfl
    apply Subtype.ext
    change (e.symm (⟨p z, hWU z.2⟩, (e ⟨z, hWU z.2⟩).2)).1 = z.1
    rw [← h, Homeomorph.symm_apply_apply]
  right_inv wf := by
    have h := he (e.symm (⟨wf.1, hWU wf.1.2⟩, wf.2))
    rw [Homeomorph.apply_symm_apply] at h
    refine Prod.ext (Subtype.ext h.symm) ?_
    change (e ⟨(e.symm (⟨wf.1, hWU wf.1.2⟩, wf.2)).1, _⟩).2 = wf.2
    rw [show (⟨(e.symm (⟨wf.1, hWU wf.1.2⟩, wf.2)).1, _⟩ : p ⁻¹' U) =
      e.symm (⟨wf.1, hWU wf.1.2⟩, wf.2) from rfl, Homeomorph.apply_symm_apply]
  continuous_toFun := by
    refine Continuous.prodMk ((p.continuous.comp continuous_subtype_val).subtype_mk _) ?_
    exact continuous_snd.comp (e.continuous.comp
      ((continuous_subtype_val).subtype_mk _))
  continuous_invFun := by
    refine Continuous.subtype_mk (continuous_subtype_val.comp (e.symm.continuous.comp ?_)) _
    exact Continuous.prodMk ((continuous_subtype_val.comp continuous_fst).subtype_mk _)
      continuous_snd

/-- **Over a contractible `W ⊆ U`, the preimage of a bundle trivialised over `U` is homotopy
equivalent to the fibre.** -/
theorem preimage_hequiv (p : C(E, B)) {U W : Set B} (hWU : W ⊆ U) (e : p ⁻¹' U ≃ₜ U × F)
    (he : ∀ z, ((e z).1 : B) = p z) (hW : Nonempty (ContinuousMap.HomotopyEquiv W PUnit.{u + 1})) :
    Nonempty (ContinuousMap.HomotopyEquiv (p ⁻¹' W) F) := by
  obtain ⟨c⟩ := hW
  exact ⟨((restrict p hWU e he).toHomotopyEquiv.trans
    (c.prodCongr (ContinuousMap.HomotopyEquiv.refl F))).trans
    (Homeomorph.punitProd F).toHomotopyEquiv⟩

end MathlibExt.FibreRestrictTrivial

end
