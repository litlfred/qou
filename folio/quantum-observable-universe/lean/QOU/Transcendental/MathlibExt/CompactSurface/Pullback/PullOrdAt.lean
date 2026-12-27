import QOU.Transcendental.MathlibExt.CompactSurface.Values

/-!
# Pullback of meromorphic functions: `pull_ordAt`

One step towards `ord_pull`; see `Pullback.lean`.

Archimedean step: T3 pull_ordAt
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

end pull

end CompactSurface
