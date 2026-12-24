/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.EqOfHasValue

set_option autoImplicit false

/-!
# Biholomorphic maps and the field of meromorphic functions: `MeroFun.pull_pull`

Archimedean step: T3 `MeroFun.pull_pull`
-/

open Filter Topology RiemannRoch

open scoped Manifold

namespace RiemannSurfaceField

section pull

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [TopologicalSpace Y] [ChartedSpace ℂ Y]

theorem MeroFun.pull_pull [IsManifold 𝓘(ℂ) 1 X] [IsManifold 𝓘(ℂ) 1 Y] (φ : X ≃ₜ Y) (h1 : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ)
    (h2 : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ.symm) (g : MeroFun X) : MeroFun.pull φ h1 (MeroFun.pull φ.symm h2 g) = g := by
  obtain ⟨f, hf, rfl⟩ := g.exists_ofMap
  exact Subtype.ext (congrArg (fun k : X → ℂ => (k : Germ (codiscrete X) ℂ))
    (funext fun x => congrArg f (φ.symm_apply_apply x)))

end pull

end RiemannSurfaceField
