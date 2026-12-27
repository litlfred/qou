import QOU.Transcendental.MathlibExt.CompactSurface.CurveFunctions.RatioSelf

/-!
# Ratios of the coordinates of a projective curve: `ratio_div`

One step towards `aeval_merFun`; see `CurveFunctions.lean`.

Archimedean step: T3 ratio_div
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

theorem ratio_div {x x' : X.X} {l m : Fin (n + 1)} (hl : F x x l ≠ 0) (hm : F x' x' m ≠ 0)
    (i : Fin (n + 1)) : ratio h1 i l / ratio h1 m l = ratio h1 i m := by
  have h3 : ratio h1 m l ≠ 0 := left_ne_zero_of_mul
    (b := ratio h1 l m) (by rw [ratio_mul h1 hl, ratio_self h1 hm]; exact one_ne_zero)
  rw [div_eq_iff h3, ratio_mul h1 hm]

end curve

end CompactSurface
