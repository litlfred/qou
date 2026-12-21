import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoExtEqCLiTwo
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Analytic.Basic
import Mathlib.Analysis.Analytic.ChangeOrigin
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds

/-!
# `ComplexDilogarithm`, step 18 of 23: `cLiTwoExt_zero`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cLiTwoExt_zero
-/

set_option autoImplicit false


namespace QOU.MathlibExt

open Complex

@[simp] theorem cLiTwoExt_zero : cLiTwoExt 0 = 0 := by
  rw [cLiTwoExt_eq_cLiTwo (by norm_num), cLiTwo_zero]

/-! ### Integrability of the `cLiTwoExt` integrand

`log(1 − yz)/z` looks singular at `z = 0` and is not: `log(1 − yz) ∼ −yz`, so
the quotient extends continuously with value `−y`. Formally that value is the
*slope* of `z ↦ log(1 − yz)` at `0`, whose derivative there is `−y`.

The hypothesis `Re(1 − yz) > 0` on `[0,1]` is not cosmetic: it keeps `1 − yz`
inside `slitPlane`, without which `Complex.log` is discontinuous and the
integral representation is simply wrong. It holds for the 5₂ saddle roots —
`Re(1 − y₁z) = 1 − 0.785z` and `Re(1 − y₃z) = 1 − 0.430z`, both positive on
`[0,1]`. -/


end QOU.MathlibExt
