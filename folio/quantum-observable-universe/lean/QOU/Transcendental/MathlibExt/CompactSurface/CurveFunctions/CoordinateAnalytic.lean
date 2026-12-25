import QOU.Transcendental.MathlibExt.CompactSurface.CurveFunctions.CoordinateMdifferentiable

/-!
# Ratios of the coordinates of a projective curve: `coordinate_analytic`

One step towards `aeval_merFun`; see `CurveFunctions.lean`.

Archimedean step: T3 coordinate_analytic
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface} {n : ℕ}

section curve

variable {F : X.X → X.X → Fin (n + 1) → ℂ}
  (h1 : ∀ x₀, ∀ᶠ x in 𝓝 x₀, MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ, Fin (n + 1) → ℂ) (F x₀) x ∧
    ∃ c : ℂ, c ≠ 0 ∧ F x₀ x = c • F x x)
include h1

theorem coordinate_analytic (x₀ : X.X) (i : Fin (n + 1)) :
    AnalyticAt ℂ (fun w => F x₀ ((chartAt ℂ x₀).symm w) i) (chartAt ℂ x₀ x₀) :=
  merAt_of_holomorphic (coordinate_mdifferentiable h1 x₀ i)

end curve

end CompactSurface
