import QOU.Transcendental.CyclotomicLValueAnalytic.ZetaNatConvergesTo

/-!
# Cyclotomic L-value decomposition, analytic step: `charPolylog_zero`

One archimedean statement per module (transcendental per-theorem strangler).
The overview of the analytic step is in `QOU.Transcendental.CyclotomicLValueAnalytic`.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

open Polylogarithm

section Analytic

open AddChar MulChar

variable {K : ℕ} [Fact K.Prime]

/-- At `a = 0` the twisted polylogarithm is `ζ(n)`. -/
theorem charPolylog_zero (ψ : AddChar (ZMod K) ℂ) (n : ℕ) :
    charPolylog ψ n 0 = zetaNat n := by
  simp [charPolylog, zetaNat]

end Analytic

end QOU.BraidKnot.CyclotomicLValueDecomposition
