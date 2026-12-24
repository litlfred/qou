import QOU.Transcendental.MathlibExt.CompactSurface.Values

/-!
# Pullback of meromorphic functions

`pullEquiv φ` is the automorphism `F ↦ F ∘ φ` of the field of meromorphic functions for `φ`
holomorphic in both directions. `ord_pull`: `ord x (F ∘ φ) = ord (φ x) F`.

Archimedean step: T3 ord_pull
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

universe u

open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

section pull

variable (φ : X ≃ₜ X) (h1 : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ) (h2 : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ.symm)

include h1 h2 in
theorem pull_ordAt (f : merFun X) (x : X) :
    MerAt (chartAt ℂ x) (fun y => (f : X → ℂ) (φ y)) x ∧
      ordAt (chartAt ℂ x) (fun y => (f : X → ℂ) (φ y)) x = ordAt (chartAt ℂ (φ x)) f (φ x) :=
  ordAt_comp (mdifferentiable_chart x) (mdifferentiable_chart (φ x)) (φ' := φ.symm) h1 h2
    φ.symm_apply_apply (mem_chart_source ℂ x) (mem_chart_source ℂ _) (f.2 (φ x))

/-- Composition with `φ`. -/
def pullFun : merFun X →ₐ[ℂ] merFun X where
  toFun f := ⟨fun y => (f : X → ℂ) (φ y), fun x => (pull_ordAt φ h1 h2 f x).1⟩
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl
  commutes' _ := rfl

theorem pullFun_null (f : merFun X) (hf : f ∈ nullIdeal X) : mk (pullFun φ h1 h2 f) = 0 := by
  refine mk_eq_zero.2 fun x => ?_
  have h3 : Tendsto φ (𝓝[≠] x) (𝓝[≠] (φ x)) :=
    tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _
      (φ.continuous.continuousAt.tendsto.mono_left nhdsWithin_le_nhds) (by
        filter_upwards [self_mem_nhdsWithin] with y hy h
        exact hy (φ.injective h))
  exact h3.eventually (hf (φ x))

/-- **The pullback on the function field.** -/
noncomputable def pull : Mero X →ₐ[ℂ] Mero X :=
  Ideal.Quotient.liftₐ (nullIdeal X) (mk.comp (pullFun φ h1 h2)) (pullFun_null φ h1 h2)

theorem pull_mk (f : merFun X) : pull φ h1 h2 (mk f) = mk (pullFun φ h1 h2 f) := rfl

/-- The pullback as an automorphism. -/
noncomputable def pullEquiv : Mero X ≃ₐ[ℂ] Mero X :=
  AlgEquiv.ofAlgHom (pull φ h1 h2) (pull φ.symm h2 h1)
    (AlgHom.ext fun F => by
      obtain ⟨f, rfl⟩ := mk_surjective F
      rw [AlgHom.comp_apply, pull_mk, pull_mk]
      refine congrArg mk (Subtype.ext (funext fun x => ?_))
      change (f : X → ℂ) (φ.symm (φ x)) = (f : X → ℂ) x
      rw [φ.symm_apply_apply])
    (AlgHom.ext fun F => by
      obtain ⟨f, rfl⟩ := mk_surjective F
      rw [AlgHom.comp_apply, pull_mk, pull_mk]
      refine congrArg mk (Subtype.ext (funext fun x => ?_))
      change (f : X → ℂ) (φ (φ.symm x)) = (f : X → ℂ) x
      rw [φ.apply_symm_apply])

theorem ord_pull (F : Mero X) (x : X) : ord x (pullEquiv φ h1 h2 F) = ord (φ x) F := by
  obtain ⟨f, rfl⟩ := mk_surjective F
  change ord x (mk (pullFun φ h1 h2 f)) = _
  rw [ord_mk, ord_mk]
  exact congrArg _ (pull_ordAt φ h1 h2 f x).2

end pull

end CompactSurface
