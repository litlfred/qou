import QOU.Transcendental.MathlibExt.CompactSurface.CurveFunctions.RatioMul

/-!
# Ratios of the coordinates of a projective curve: `ratio_self`

One step towards `aeval_merFun`; see `CurveFunctions.lean`.

Archimedean step: T3 ratio_self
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

theorem ratio_self {x : X.X} {m : Fin (n + 1)} (hm : F x x m ≠ 0) : ratio h1 m m = 1 := by
  rw [ratio, ← map_one mk, ← sub_eq_zero, ← map_sub, mk_eq_zero]
  refine mem_nullIdeal (x₀ := x) ?_
  filter_upwards [(coordinate_ne_zero h1 hm).filter_mono nhdsWithin_le_nhds] with y hy
  change F y y m / F y y m - 1 = 0
  rw [div_self hy, sub_self]

end curve

end CompactSurface
