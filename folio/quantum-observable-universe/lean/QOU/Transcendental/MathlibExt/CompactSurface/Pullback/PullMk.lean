import QOU.Transcendental.MathlibExt.CompactSurface.Pullback.PullFunNull

/-!
# Pullback of meromorphic functions: `pull_mk`

One step towards `ord_pull`; see `Pullback.lean`.

Archimedean step: T3 pull_mk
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

/-- **The pullback on the function field.** -/
noncomputable def pull : Mero X →ₐ[ℂ] Mero X :=
  Ideal.Quotient.liftₐ (nullIdeal X) (mk.comp (pullFun φ h1 h2)) (pullFun_null φ h1 h2)

theorem pull_mk (f : merFun X) : pull φ h1 h2 (mk f) = mk (pullFun φ h1 h2 f) := rfl

end pull

end CompactSurface
