import QOU.Transcendental.MathlibExt.CompactSurface.CurveFunctions.RatioMem

/-!
# Ratios of the coordinates of a projective curve: `coordinate_ne_zero`

One step towards `aeval_merFun`; see `CurveFunctions.lean`.

Archimedean step: T3 coordinate_ne_zero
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

/-- The ratio of two coordinates, as a meromorphic function. -/
noncomputable def ratio (i l : Fin (n + 1)) : Mero X.X := mk ⟨_, ratio_mem h1 i l⟩

theorem coordinate_ne_zero {x : X.X} {l : Fin (n + 1)} (hl : F x x l ≠ 0) :
    ∀ᶠ y in nhds x, F y y l ≠ 0 := by
  have hc : ContinuousAt (fun y => F x y l) x :=
    (coordinate_mdifferentiable h1 x l).self_of_nhds.continuousAt
  filter_upwards [hc.eventually_ne hl, h1 x] with y hy hy' h0
  obtain ⟨-, c, -, hy'⟩ := hy'
  rw [hy', Pi.smul_apply, h0, smul_zero] at hy
  exact hy rfl

end curve

end CompactSurface
