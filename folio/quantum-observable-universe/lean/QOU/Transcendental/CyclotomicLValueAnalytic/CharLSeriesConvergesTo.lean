import QOU.Transcendental.CyclotomicLValueAnalytic.NormCharLeOne

/-!
# Cyclotomic L-value decomposition, analytic step: `charLSeries_convergesTo`

One archimedean statement per module (transcendental per-theorem strangler).
The overview of the analytic step is in `QOU.Transcendental.CyclotomicLValueAnalytic`.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

open Polylogarithm

section Analytic

open AddChar MulChar

variable {K : ℕ} [Fact K.Prime]

/-- The Dirichlet series `L(χ, n) = Σ_{m ≥ 1} χ(m) / m^n` of a character mod `K`. -/
noncomputable def charLSeries (χ : MulChar (ZMod K) ℂ) (n : ℕ) : ℂ :=
  ∑' m : ℕ, χ (m : ZMod K) / (m : ℂ) ^ n

/-- `L(χ, n)` is a located cut in each real coordinate (route (a), rate `2/(N+1)`). -/
theorem charLSeries_convergesTo (χ : MulChar (ZMod K) ℂ) {n : ℕ} (hn : 2 ≤ n) :
    QOU.Core.CutLimit.ConvergesTo
        (fun N => ∑ k ∈ Finset.range N, (χ ((k + 1 : ℕ) : ZMod K) / ((k + 1 : ℕ) : ℂ) ^ n).re)
        (charLSeries χ n).re ∧
      QOU.Core.CutLimit.ConvergesTo
        (fun N => ∑ k ∈ Finset.range N, (χ ((k + 1 : ℕ) : ZMod K) / ((k + 1 : ℕ) : ℂ) ^ n).im)
        (charLSeries χ n).im :=
  convergesTo_re_im_of_bounded (fun m : ℕ => χ (m : ZMod K))
    (fun _ => norm_char_le_one χ _) hn

end Analytic

end QOU.BraidKnot.CyclotomicLValueDecomposition
