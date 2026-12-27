import QOU.Transcendental.MathlibExt.CompactSurface.CurveFunctions.ValRatio

/-!
# Ratios of the coordinates of a projective curve: `ratio_mul`

One step towards `aeval_merFun`; see `CurveFunctions.lean`.

Archimedean step: T3 ratio_mul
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

/-- `(i / m) (m / l) = i / l`, when the coordinate `m` is not zero at some point. -/
theorem ratio_mul {x : X.X} {m : Fin (n + 1)} (hm : F x x m ≠ 0) (i l : Fin (n + 1)) :
    ratio h1 i m * ratio h1 m l = ratio h1 i l := by
  rw [ratio, ratio, ratio, ← map_mul, ← sub_eq_zero, ← map_sub, mk_eq_zero]
  refine mem_nullIdeal (x₀ := x) ?_
  filter_upwards [(coordinate_ne_zero h1 hm).filter_mono nhdsWithin_le_nhds] with y hy
  change F y y i / F y y m * (F y y m / F y y l) - F y y i / F y y l = 0
  rw [div_mul_div_cancel₀ hy, sub_self]

end curve

end CompactSurface
