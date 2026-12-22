import QOU.Transcendental.BraidKnotOctonion.FigureEightQuarticCoefficient.A₄Re
import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.ImV41LeadingUnreachableOfLt

/-!
# `FigureEightQuarticCoefficient`, step 3 of 9: `a₄_im`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightQuarticCoefficient` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 a₄_im
-/

set_option autoImplicit false


namespace QOU.Knot.FigureEightQuarticCoefficient

open QOU.Knot.FigureEightComplexVolume
open QOU.Knot.FigureEightVolume


@[simp] theorem a₄_im : a₄.im = quarticModulus := rfl

/-- The NZ longitude's linear coefficient (cusp modulus): `τ = −i·√3`.
CCGLS A-polynomial recognition — probe-certified input, see the module
docstring's provenance tier. -/
noncomputable def tau : ℂ := ⟨0, -Real.sqrt 3⟩

/-- The NZ longitude's cubic coefficient: `v₃ = −i·√3/3`. CCGLS
recognition `(0, ∓1, 3)` — probe-certified input. -/
noncomputable def v₃ : ℂ := ⟨0, -(Real.sqrt 3 / 3)⟩


end QOU.Knot.FigureEightQuarticCoefficient
