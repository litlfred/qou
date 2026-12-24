import QOU.Transcendental.CyclotomicLValueAnalytic.SumCharMulImOfOdd

/-!
# Cyclotomic L-value decomposition, analytic step: `zetaNat_convergesTo`

One archimedean statement per module (transcendental per-theorem strangler).
The overview of the analytic step is in `QOU.Transcendental.CyclotomicLValueAnalytic`.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

open Polylogarithm

section Analytic

open AddChar MulChar

variable {K : ℕ} [Fact K.Prime]

/-- `ζ(n) = Σ_{m ≥ 1} 1/m^n`, written over all of `ℕ` (the `m = 0` term is `1/0 = 0`). -/
noncomputable def zetaNat (n : ℕ) : ℂ := ∑' m : ℕ, 1 / (m : ℂ) ^ n

/-- `ζ(n)` is a located cut (route (a), rate `2/(N+1)`). -/
theorem zetaNat_convergesTo {n : ℕ} (hn : 2 ≤ n) :
    QOU.Core.CutLimit.ConvergesTo
        (fun N => ∑ k ∈ Finset.range N, ((1 : ℂ) / ((k + 1 : ℕ) : ℂ) ^ n).re) (zetaNat n).re :=
  (convergesTo_re_im_of_bounded (fun _ => (1 : ℂ)) (fun _ => by simp) hn).1

end Analytic

end QOU.BraidKnot.CyclotomicLValueDecomposition
