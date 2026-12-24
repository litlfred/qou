import Mathlib.RingTheory.IsTensorProduct
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Quotient.Basic

/-!
# Quotients commute with extension of scalars

If `V' = K ⊗ V` and `W ≤ V`, then `V' / (K · W) = K ⊗ (V / W)`.
-/

set_option autoImplicit false

open TensorProduct

namespace ConstExt

variable {k K : Type*} [CommRing k] [CommRing K] [Algebra k K]
  {V V' : Type*} [AddCommGroup V] [Module k V] [AddCommGroup V'] [Module k V'] [Module K V']
  [IsScalarTower k K V'] {f : V →ₗ[k] V'}

/-- `V' / (K · W) = K ⊗ (V / W)` when `V' = K ⊗ V`. -/
noncomputable def quotEquiv (h : IsBaseChange K f) (W : Submodule k V) :
    (V' ⧸ Submodule.span K (f '' (W : Set V))) ≃ₗ[K] K ⊗[k] (V ⧸ W) := by
  let W' := Submodule.span K (f '' (W : Set V))
  let g : V' →ₗ[K] K ⊗[k] (V ⧸ W) := h.lift ((TensorProduct.mk k K (V ⧸ W) 1).comp W.mkQ)
  have hg : ∀ v, g (f v) = 1 ⊗ₜ W.mkQ v := fun v => h.lift_eq _ v
  have hW : W' ≤ LinearMap.ker g := by
    rw [Submodule.span_le]
    rintro _ ⟨w, hw, rfl⟩
    rw [SetLike.mem_coe, LinearMap.mem_ker, hg, Submodule.mkQ_apply,
      (Submodule.Quotient.mk_eq_zero W).2 hw, tmul_zero]
  let u : (V ⧸ W) →ₗ[k] V' ⧸ W' := W.liftQ ((W'.mkQ.restrictScalars k).comp f) (by
    intro w hw
    rw [LinearMap.mem_ker]
    change W'.mkQ (f w) = 0
    rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
    exact Submodule.subset_span ⟨w, hw, rfl⟩)
  let hb := TensorProduct.isBaseChange k (V ⧸ W) K
  refine LinearEquiv.ofLinear (W'.liftQ g hW) (hb.lift u) ?_ ?_
  · refine hb.algHom_ext _ _ fun q => ?_
    obtain ⟨v, rfl⟩ := W.mkQ_surjective q
    rw [LinearMap.comp_apply, hb.lift_eq]
    exact hg v
  · refine Submodule.linearMap_qext _ (h.algHom_ext _ _ fun v => ?_)
    change hb.lift u (g (f v)) = W'.mkQ (f v)
    rw [hg]
    exact hb.lift_eq u (W.mkQ v)

theorem quotEquiv_mk (h : IsBaseChange K f) (W : Submodule k V) (v : V) :
    quotEquiv h W (Submodule.Quotient.mk (f v)) = 1 ⊗ₜ Submodule.Quotient.mk v :=
  h.lift_eq _ v

theorem finrank_quot [StrongRankCondition k] [StrongRankCondition K] (h : IsBaseChange K f)
    (W : Submodule k V) [Module.Free k (V ⧸ W)] :
    Module.finrank K (V' ⧸ Submodule.span K (f '' (W : Set V))) = Module.finrank k (V ⧸ W) := by
  rw [(quotEquiv h W).finrank_eq, Module.finrank_baseChange]

end ConstExt
