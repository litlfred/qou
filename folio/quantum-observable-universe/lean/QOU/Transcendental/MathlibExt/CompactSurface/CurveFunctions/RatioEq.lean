import QOU.Transcendental.MathlibExt.CompactSurface.CurveFunctions.CoordinateAnalytic

/-!
# Ratios of the coordinates of a projective curve: `ratio_eq`

One step towards `aeval_merFun`; see `CurveFunctions.lean`.

Archimedean step: T3 ratio_eq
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

/-- The ratio of two coordinates near `x₀`. -/
theorem ratio_eq (x₀ : X.X) (i l : Fin (n + 1)) :
    ∀ᶠ y in nhds x₀, F y y i / F y y l = F x₀ y i / F x₀ y l := by
  filter_upwards [h1 x₀] with y hy
  obtain ⟨-, c, hc, hy⟩ := hy
  rw [hy, Pi.smul_apply, Pi.smul_apply, smul_eq_mul, smul_eq_mul, mul_div_mul_left _ _ hc]

end curve

end CompactSurface
