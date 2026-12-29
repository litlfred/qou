import QOU.Transcendental.MathlibExt.CompactSurface.Pullback.PullMk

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

/-- The pullback as an automorphism. -/
noncomputable def pullEquiv : Mero X ≃ₐ[ℂ] Mero X :=
  AlgEquiv.ofAlgHom (pull φ h1 h2) (pull φ.symm h2 h1)
    (AlgHom.ext fun F => by
      obtain ⟨f, rfl⟩ := mk_surjective F
      change mk (pullFun φ h1 h2 (pullFun φ.symm h2 h1 f)) = mk f
      refine congrArg mk (Subtype.ext (funext fun x => ?_))
      change (f : X → ℂ) (φ.symm (φ x)) = (f : X → ℂ) x
      rw [φ.symm_apply_apply])
    (AlgHom.ext fun F => by
      obtain ⟨f, rfl⟩ := mk_surjective F
      change mk (pullFun φ.symm h2 h1 (pullFun φ h1 h2 f)) = mk f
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
