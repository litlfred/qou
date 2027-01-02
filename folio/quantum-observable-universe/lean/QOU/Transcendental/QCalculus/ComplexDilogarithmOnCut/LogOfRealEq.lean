import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import Mathlib.Analysis.SpecialFunctions.Integrability.Basic
import Mathlib.Analysis.SpecialFunctions.Integrability.Log
import Mathlib.Analysis.Complex.ValueDistribution.LogCounting.Basic
import QOU.Transcendental.QCalculus.ComplexDilogarithmBoundary
import QOU.Transcendental.MathlibExt.AlternatingZetaTwoReal
import QOU.Transcendental.MathlibExt.ConstantOffOnePoint

/-!
# `ComplexDilogarithmOnCut`, step 1 of 26: `log_ofReal_eq`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T1 log_ofReal_eq
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- **The real-argument decomposition of the principal logarithm.**

For real `r`, `log r = log |r| + arg(r)·I`, with `arg(r) ∈ {0, π}` according to
the sign. Separating the divergent real part from the bounded `arg` is the first
step of every route to integrability on the cut. -/
theorem log_ofReal_eq (r : ℝ) :
    Complex.log ((r : ℝ) : ℂ) = ((Real.log |r| : ℝ) : ℂ)
      + ((Complex.arg ((r : ℝ) : ℂ) : ℝ) : ℂ) * Complex.I := by
  rw [Complex.log]
  congr 2
  rw [Complex.norm_real, Real.norm_eq_abs]

end QOU.MathlibExt
