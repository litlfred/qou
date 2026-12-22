import QOU.Transcendental.CyclotomicLValueAnalytic.ConvergesToReImOfBounded

/-!
# Cyclotomic L-value decomposition, analytic step: `charPolylog_convergesTo`

One archimedean statement per module (transcendental per-theorem strangler).
The overview of the analytic step is in `QOU.Transcendental.CyclotomicLValueAnalytic`.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

open Polylogarithm

section Analytic

open AddChar MulChar

variable {K : ℕ} [Fact K.Prime]

/-- The twisted polylogarithm `Li_n(ψ(a)) = Σ_{m ≥ 1} ψ(a m) / m^n`. The `m = 0` term is
`ψ(0)/0 = 0` in Lean, so the sum may run over all of `ℕ`. -/
noncomputable def charPolylog (ψ : AddChar (ZMod K) ℂ) (n : ℕ) (a : ZMod K) : ℂ :=
  ∑' m : ℕ, ψ (a * m) / (m : ℂ) ^ n

/-- `Li_n(ψ(a))` is a located cut in each real coordinate (route (a), rate `2/(N+1)`). -/
theorem charPolylog_convergesTo (ψ : AddChar (ZMod K) ℂ) {n : ℕ} (hn : 2 ≤ n) (a : ZMod K) :
    QOU.Core.CutLimit.ConvergesTo
        (fun N => ∑ k ∈ Finset.range N, (ψ (a * (k + 1 : ℕ)) / ((k + 1 : ℕ) : ℂ) ^ n).re)
        (charPolylog ψ n a).re ∧
      QOU.Core.CutLimit.ConvergesTo
        (fun N => ∑ k ∈ Finset.range N, (ψ (a * (k + 1 : ℕ)) / ((k + 1 : ℕ) : ℂ) ^ n).im)
        (charPolylog ψ n a).im :=
  convergesTo_re_im_of_bounded (fun m : ℕ => ψ (a * m))
    (fun _ => (AddChar.norm_apply ψ _).le) hn

end Analytic

end QOU.BraidKnot.CyclotomicLValueDecomposition
