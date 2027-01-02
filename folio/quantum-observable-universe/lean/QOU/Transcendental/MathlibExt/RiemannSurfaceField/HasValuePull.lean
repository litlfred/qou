/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroFunPullPull

set_option autoImplicit false

/-!
# Biholomorphic maps and the field of meromorphic functions: `hasValue_pull`

Archimedean step: T3 `hasValue_pull`
-/

open Filter Topology RiemannRoch

open scoped Manifold

namespace RiemannSurfaceField

section pull

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [TopologicalSpace Y] [ChartedSpace ℂ Y]

/-- A biholomorphic map gives an isomorphism of the fields of meromorphic functions. -/
noncomputable def MeroFun.pullEquiv [IsManifold 𝓘(ℂ) 1 X] [IsManifold 𝓘(ℂ) 1 Y] (φ : X ≃ₜ Y) (h1 : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ)
    (h2 : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ.symm) : MeroFun Y ≃ₐ[ℂ] MeroFun X :=
  AlgEquiv.ofAlgHom (MeroFun.pull φ h1) (MeroFun.pull φ.symm h2) (AlgHom.ext (MeroFun.pull_pull φ h1 h2))
    (AlgHom.ext (MeroFun.pull_pull φ.symm h2 h1))

theorem hasValue_pull [T1Space X] [ConnectedSpace X] [T1Space Y] [ConnectedSpace Y] [IsManifold 𝓘(ℂ) 1 X] [IsManifold 𝓘(ℂ) 1 Y] (φ : X ≃ₜ Y)
    (hφ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ) {p : X} {g : MeroFun Y} {c : ℂ} :
    HasValue p (MeroFun.pull φ hφ g) c ↔ HasValue (φ p) g c := by
  obtain ⟨f, hf, rfl⟩ := g.exists_ofMap
  rw [MeroFun.pull_ofMap, hasValue_ofMap, hasValue_ofMap]
  have h1 := homeo_punctured φ.symm (φ p)
  rw [φ.symm_apply_apply] at h1
  refine ⟨fun h => (h.comp h1).congr fun x => ?_, fun h => h.comp (homeo_punctured φ p)⟩
  exact congrArg f (φ.apply_symm_apply x)

end pull

end RiemannSurfaceField
