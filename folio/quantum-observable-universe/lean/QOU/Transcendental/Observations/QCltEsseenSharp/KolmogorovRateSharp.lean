import QOU.Transcendental.Observations.QCltEsseenSharp.KolmogorovAtomicSharp

/-! Chain step of `QOU.Transcendental.Observations.QCltEsseenSharp`: `kolmogorov_rate_sharp`. Statement and proof unchanged. -/

namespace QOU.Observations.QCltEsseenSharp
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltEsseenSharpKernel QOU.Observations.QCltEsseenSharpFourier
variable {T : ℝ}
section Esseen
open QOU.Observations.QCltEsseenSmoothing QOU.Observations.QCltEsseenCharFun
open QOU.Observations.QCltBerryEsseenCited
variable {ν : Measure ℝ}

/-- **A proved `n^{−1/2}` Kolmogorov rate** (replaces
`QCltEsseenKolmogorov.kolmogorov_rate_atomic`). Under `Var(μ_n) ≥ nDs²`,
`|ℙ[Y_n ≤ a] − Φ(a)| ≤ 120e³A³√D/(s³√n)`. -/
theorem kolmogorov_rate_sharp (Λ : ℕ → Finset ℝ) (w : ℕ → ℝ → ℝ)
    (hw : ∀ n, ∀ l ∈ Λ n, 0 ≤ w n l) (h1 : ∀ n, ∑ l ∈ Λ n, w n l = 1) {D A s : ℝ}
    (hD : 0 < D) (hA : 0 < A) (hs : 0 < s)
    (hcent : ∀ n, ∫ x, x ∂(QCltMarkovSpectralMeasure.atomic (Λ n) (w n)) = 0)
    (hcum : ∀ n : ℕ, 1 ≤ n →
      UniformCumulantBound (QCltMarkovSpectralMeasure.atomic (Λ n) (w n)) n D A)
    (hvar : ∀ n : ℕ, 1 ≤ n →
      (n : ℝ) * D * s ^ 2 ≤ variance id (QCltMarkovSpectralMeasure.atomic (Λ n) (w n)))
    (n : ℕ) (hn : 1 ≤ n) (a : ℝ) :
    |(QCltMarkovSpectralMeasure.atomic (Λ n) (w n)).real
        (Iic (a * √(variance id (QCltMarkovSpectralMeasure.atomic (Λ n) (w n)))))
        - (gaussianReal 0 1).real (Iic a)|
      ≤ 15 * (8 * Real.exp 1 ^ 3 * A ^ 3 * √D / (s ^ 3 * √(n : ℝ))) := by
  have hN : (0 : ℝ) < n := by exact_mod_cast hn
  have hV : 0 < variance id (QCltMarkovSpectralMeasure.atomic (Λ n) (w n)) :=
    lt_of_lt_of_le (by positivity) (hvar n hn)
  refine (kolmogorov_atomic_sharp (hw n) (h1 n) hN hD hA (hcent n) hV (hcum n hn) a).trans ?_
  gcongr
  exact QCltEsseenKolmogorov.C0_le hN hD hA hs (hvar n hn)

end Esseen
end QOU.Observations.QCltEsseenSharp
