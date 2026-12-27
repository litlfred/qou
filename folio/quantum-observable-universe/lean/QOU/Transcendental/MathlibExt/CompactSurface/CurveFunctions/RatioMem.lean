import QOU.Transcendental.MathlibExt.CompactSurface.CurveFunctions.RatioEq

/-!
# Ratios of the coordinates of a projective curve: `ratio_mem`

One step towards `aeval_merFun`; see `CurveFunctions.lean`.

Archimedean step: T3 ratio_mem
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

theorem ratio_mem (i l : Fin (n + 1)) : (fun y => F y y i / F y y l) ∈ merFun X.X := fun x => by
  have h2 := ((coordinate_analytic h1 x i).meromorphicAt.div
    (coordinate_analytic h1 x l).meromorphicAt)
  exact h2.congr ((eventually_coordinate (mem_chart_source ℂ x)
    (p := fun y => F x y i / F x y l = F y y i / F y y l)).2
      (((ratio_eq h1 x i l).filter_mono nhdsWithin_le_nhds).mono fun y hy => hy.symm))

end curve

end CompactSurface
