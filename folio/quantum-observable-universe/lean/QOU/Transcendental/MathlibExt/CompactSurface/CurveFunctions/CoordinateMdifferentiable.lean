import QOU.Transcendental.MathlibExt.CompactSurface.CurveFunctions.OrderEqOne

/-!
# Ratios of the coordinates of a projective curve: `coordinate_mdifferentiable`

One step towards `aeval_merFun`; see `CurveFunctions.lean`.

Archimedean step: T3 coordinate_mdifferentiable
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

theorem coordinate_mdifferentiable (x₀ : X.X) (i : Fin (n + 1)) :
    ∀ᶠ x in 𝓝 x₀, MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) (fun y => F x₀ y i) x := by
  filter_upwards [h1 x₀] with x hx
  exact ((ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin (n + 1) => ℂ) i).mdifferentiableAt
    (x := F x₀ x)).comp x hx.1

end curve

end CompactSurface
