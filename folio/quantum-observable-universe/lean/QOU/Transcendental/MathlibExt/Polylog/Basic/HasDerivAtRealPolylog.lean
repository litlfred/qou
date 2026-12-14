import QOU.Transcendental.MathlibExt.Polylog.Basic.NormPolylogLeZeta
import QOU.Transcendental.MathlibExt.Polylog.Basic
import QOU.Core.PolylogTermAlgebra
import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.PSeries
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# `Basic`, step 32 of 36: `hasDerivAt_realPolylog`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T1 hasDerivAt_realPolylog
-/

namespace Polylog
open Complex

/-- **Real derivative law.** For `s ≥ 1`, `|x| < 1`, `x ≠ 0`:
`d/dx realPolylog s x = realPolylog (s-1) x / x`. -/
theorem hasDerivAt_realPolylog {s : ℕ} (hs : 1 ≤ s) {x : ℝ} (hx : |x| < 1) (hx0 : x ≠ 0) :
    HasDerivAt (realPolylog s) (realPolylog (s - 1) x / x) x := by
  have h := (hasDerivAt_polylog hs (z := (x : ℂ)) (by rwa [Complex.norm_real, Real.norm_eq_abs])
    (by exact_mod_cast hx0)).real_of_complex
  have hf : (fun t : ℝ => (polylog s (t : ℂ)).re) = realPolylog s := by
    funext t; exact re_polylog_ofReal s t
  rw [hf, polylog_ofReal, ← Complex.ofReal_div, Complex.ofReal_re] at h
  exact h

end Polylog
