import QOU.Transcendental.MathlibExt.CompactSurface.CurveFunctions.CoordinateNeZero

/-!
# Ratios of the coordinates of a projective curve: `val_ratio`

One step towards `aeval_merFun`; see `CurveFunctions.lean`.

Archimedean step: T3 val_ratio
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

/-- The value of a ratio. -/
theorem val_ratio {x : X.X} {l : Fin (n + 1)} (hl : F x x l ≠ 0) (i : Fin (n + 1)) :
    Val x (ratio h1 i l) (F x x i / F x x l) := by
  refine val_of_tendsto ?_
  have h2 : ContinuousAt (fun y => F x y i / F x y l) x :=
    (coordinate_mdifferentiable h1 x i).self_of_nhds.continuousAt.div
      (coordinate_mdifferentiable h1 x l).self_of_nhds.continuousAt hl
  exact (h2.tendsto.mono_left nhdsWithin_le_nhds).congr'
    (((ratio_eq h1 x i l).filter_mono nhdsWithin_le_nhds).mono fun y hy => hy.symm)

end curve

end CompactSurface
