import QOU.Transcendental.MathlibExt.CompactSurface.EmbeddedCurve.MfderivVector

/-!
# Coordinates that separate points and tangents give a projective curve: `mdifferentiableAt_vector`

One step towards `isCurve_of_embeds`; see `EmbeddedCurve.lean`.

Archimedean step: T3 mdifferentiableAt_vector
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface} {n : ℕ}

/-- Differentiability of vector-valued maps in the chart. -/
theorem mdifferentiableAt_vector {f : X.X → Fin (n + 1) → ℂ} {x : X.X}
    (h : ∀ i, DifferentiableAt ℂ (fun w => f ((chartAt ℂ x).symm w) i) (chartAt ℂ x x)) :
    MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ, Fin (n + 1) → ℂ) f x := by
  have hx := mem_chart_source ℂ x
  have h0 : DifferentiableAt ℂ (fun w => f ((chartAt ℂ x).symm w)) (chartAt ℂ x x) :=
    differentiableAt_pi.2 h
  have h1 : MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ, Fin (n + 1) → ℂ)
      (fun y => f ((chartAt ℂ x).symm (chartAt ℂ x y))) x :=
    (mdifferentiableAt_iff_differentiableAt.2 h0).comp x
      ((mdifferentiable_chart x).mdifferentiableAt hx)
  refine h1.congr_of_eventuallyEq ?_
  filter_upwards [(chartAt ℂ x).open_source.eventually_mem hx] with y hy
  rw [(chartAt ℂ x).left_inv hy]

end CompactSurface
