import QOU.Transcendental.MathlibExt.CompactSurface.Lift

/-!
# Coordinates that separate points and tangents give a projective curve: `mfderiv_vector`

One step towards `isCurve_of_embeds`; see `EmbeddedCurve.lean`.

Archimedean step: T3 mfderiv_vector
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface} {n : ℕ}

/-- Derivatives of vector-valued maps in the chart. -/
theorem mfderiv_vector {f : X.X → Fin (n + 1) → ℂ} {x : X.X}
    (h : MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ, Fin (n + 1) → ℂ) f x) :
    (mfderiv 𝓘(ℂ) 𝓘(ℂ, Fin (n + 1) → ℂ) f x : ℂ →L[ℂ] Fin (n + 1) → ℂ) (1 : ℂ) =
      deriv (fun w => f ((chartAt ℂ x).symm w)) (chartAt ℂ x x) := by
  refine (congrArg (fun L : ℂ →L[ℂ] Fin (n + 1) → ℂ => L (1 : ℂ))
    (MDifferentiableAt.mfderiv h)).trans ?_
  simp only [writtenInExtChartAt, extChartAt, mfld_simps, fderivWithin_univ]
  rfl

end CompactSurface
