import QOU.Transcendental.Observations.QCltEsseenKolmogorov.C0Le
import QOU.Transcendental.Observations.QCltEsseenCharFun
import QOU.Transcendental.Observations.QCltEsseenCharFun.NormCharFunSubLe
import QOU.Transcendental.Observations.QCltEsseenSmoothing
import QOU.Transcendental.Observations.QCltEsseenSmoothing.AbsFdSubPhiLeOfCharFun
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LevelOneLawIffJones

/-!
# `QCltEsseenKolmogorov`, step 7 of 8: `kolmogorov_rate_atomic`

Split from `QOU.Transcendental.Observations.QCltEsseenKolmogorov` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 kolmogorov_rate_atomic
-/

namespace QOU.Observations.QCltEsseenKolmogorov
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltEsseenCharFun QOU.Observations.QCltEsseenSmoothing
variable {Λ : Finset ℝ} {w : ℝ → ℝ}

/-- **A proved Kolmogorov rate for finitely supported laws** (replaces
`QCltBerryEsseenCited.kolmogorov_rate_of_FMN`, weaker rate, no cited hypothesis). If
`μ_n = Σ_λ w_{n,λ} δ_λ` are centred probability laws with uniform cumulant bounds
`(D, N_n = n, A)` and `Var(μ_n) ≥ n D s²`, then for `n ≥ 1`,
`|ℙ[Y_n ≤ a] − Φ(a)| ≤ 59·(8e³A³√D/(s³√n))^{1/3} = 118e·(A/s)·(D/n)^{1/6}`. -/
theorem kolmogorov_rate_atomic (Λ : ℕ → Finset ℝ) (w : ℕ → ℝ → ℝ)
    (hw : ∀ n, ∀ l ∈ Λ n, 0 ≤ w n l) (h1 : ∀ n, ∑ l ∈ Λ n, w n l = 1) {D A s : ℝ}
    (hD : 0 < D) (hA : 0 < A) (hs : 0 < s) (hcent : ∀ n, ∫ x, x ∂(atomic (Λ n) (w n)) = 0)
    (hcum : ∀ n : ℕ, 1 ≤ n → UniformCumulantBound (atomic (Λ n) (w n)) n D A)
    (hvar : ∀ n : ℕ, 1 ≤ n → (n : ℝ) * D * s ^ 2 ≤ variance id (atomic (Λ n) (w n)))
    (n : ℕ) (hn : 1 ≤ n) (a : ℝ) :
    |(atomic (Λ n) (w n)).real (Iic (a * √(variance id (atomic (Λ n) (w n)))))
        - (gaussianReal 0 1).real (Iic a)|
      ≤ 59 * (8 * Real.exp 1 ^ 3 * A ^ 3 * √D / (s ^ 3 * √(n : ℝ))) ^ (1 / 3 : ℝ) := by
  have hN : (0 : ℝ) < n := by exact_mod_cast hn
  have hV : 0 < variance id (atomic (Λ n) (w n)) :=
    lt_of_lt_of_le (by positivity) (hvar n hn)
  refine (kolmogorov_atomic (hw n) (h1 n) hN hD hA (hcent n) hV (hcum n hn) a).trans ?_
  have hC0 : 0 ≤ C0 (atomic (Λ n) (w n)) n D A := by
    unfold C0; have := Real.exp_pos 1; positivity
  gcongr
  exact C0_le hN hD hA hs (hvar n hn)

end QOU.Observations.QCltEsseenKolmogorov
