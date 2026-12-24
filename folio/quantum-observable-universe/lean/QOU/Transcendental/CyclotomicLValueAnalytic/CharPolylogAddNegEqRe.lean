import QOU.Transcendental.CyclotomicLValueAnalytic.CharPolylogSubNegEqOdd

/-!
# Cyclotomic L-value decomposition, analytic step: `charPolylog_add_neg_eq_re`

One archimedean statement per module (transcendental per-theorem strangler).
The overview of the analytic step is in `QOU.Transcendental.CyclotomicLValueAnalytic`.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

open Polylogarithm

section Analytic

open AddChar MulChar

variable {K : ℕ} [Fact K.Prime]

/-- `Li_n(ψ(b)) + Li_n(ψ(-b)) = 2 Re Li_n(ψ(b))` and `Li_n(ψ(b)) - Li_n(ψ(-b)) = 2i Im Li_n(ψ(b))`:
the left sides of the two parity-restricted inversions are the real (cosine) and imaginary
(sine) parts. -/
theorem charPolylog_add_neg_eq_re (ψ : AddChar (ZMod K) ℂ) (n : ℕ) (b : ZMod K) :
    charPolylog ψ n b + charPolylog ψ n (-b) = 2 * ((charPolylog ψ n b).re : ℂ) ∧
      charPolylog ψ n b - charPolylog ψ n (-b) =
        2 * Complex.I * ((charPolylog ψ n b).im : ℂ) := by
  rw [charPolylog_neg]
  constructor
  · rw [Complex.add_conj]; push_cast; ring
  · rw [Complex.sub_conj]; push_cast; ring

end Analytic

end QOU.BraidKnot.CyclotomicLValueDecomposition
