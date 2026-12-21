import QOU.Transcendental.CyclotomicLValueAnalytic.SumCharMulCharPolylog

/-!
# Cyclotomic L-value decomposition, analytic step: `charPolylog_neg`

One archimedean statement per module (transcendental per-theorem strangler).
The overview of the analytic step is in `QOU.Transcendental.CyclotomicLValueAnalytic`.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

open Polylogarithm

section Analytic

open AddChar MulChar

variable {K : ℕ} [Fact K.Prime]

/-- `Li_n(ψ(−a))` is the complex conjugate of `Li_n(ψ(a))`: `ψ` takes unit-norm values, so
`ψ(−x) = ψ(x)⁻¹ = conj ψ(x)`. -/
theorem charPolylog_neg (ψ : AddChar (ZMod K) ℂ) (n : ℕ) (a : ZMod K) :
    charPolylog ψ n (-a) = (starRingEnd ℂ) (charPolylog ψ n a) := by
  simp only [charPolylog, Complex.conj_tsum, map_div₀, map_pow, Complex.conj_natCast]
  congr 1; funext m
  rw [neg_mul, AddChar.map_neg_eq_inv, Complex.inv_eq_conj (AddChar.norm_apply ψ _)]

end Analytic

end QOU.BraidKnot.CyclotomicLValueDecomposition
