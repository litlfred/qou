import QOU.Transcendental.Observations.QCltEsseenKolmogorov.KolmogorovAtomic
import QOU.Transcendental.Observations.QCltEsseenCharFun
import QOU.Transcendental.Observations.QCltEsseenCharFun.NormCharFunSubLe
import QOU.Transcendental.Observations.QCltEsseenSmoothing
import QOU.Transcendental.Observations.QCltEsseenSmoothing.AbsFdSubPhiLeOfCharFun
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LevelOneLawIffJones

/-!
# `QCltEsseenKolmogorov`, step 6 of 8: `C0_le`

Split from `QOU.Transcendental.Observations.QCltEsseenKolmogorov` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 C0_le
-/

namespace QOU.Observations.QCltEsseenKolmogorov
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltEsseenCharFun QOU.Observations.QCltEsseenSmoothing
variable {Λ : Finset ℝ} {w : ℝ → ℝ}

/-- `C₀ ≤ 8e³A³√D/(s³√N)` once `Var ≥ N·D·s²`. -/
theorem C0_le {μ : Measure ℝ} {N D A s : ℝ} (hN : 0 < N) (hD : 0 < D) (hA : 0 < A)
    (hs : 0 < s) (hvar : N * D * s ^ 2 ≤ variance id μ) :
    C0 μ N D A ≤ 8 * Real.exp 1 ^ 3 * A ^ 3 * √D / (s ^ 3 * √N) := by
  have hND : 0 < N * D := mul_pos hN hD
  have hσ : s * √(N * D) ≤ √(variance id μ) := by
    rw [← Real.sqrt_sq hs.le, ← Real.sqrt_mul (by positivity)]
    exact Real.sqrt_le_sqrt (by linarith)
  have hσ0 : 0 < s * √(N * D) := by positivity
  have hk : 0 < 2 * Real.exp 1 * D * A := by positivity
  have hsN := Real.sq_sqrt hN.le
  have hsD := Real.sq_sqrt hD.le
  have hsN0 := Real.sqrt_pos.2 hN
  have hsD0 := Real.sqrt_pos.2 hD
  calc C0 μ N D A = N / D * (2 * Real.exp 1 * D * A / √(variance id μ)) ^ 3 := rfl
    _ ≤ N / D * (2 * Real.exp 1 * D * A / (s * √(N * D))) ^ 3 := by
        gcongr
    _ = 8 * Real.exp 1 ^ 3 * A ^ 3 * √D / (s ^ 3 * √N) := by
        rw [Real.sqrt_mul hN.le]
        field_simp
        rw [show √D ^ 4 = (√D ^ 2) ^ 2 by ring, hsN, hsD]
        ring
end QOU.Observations.QCltEsseenKolmogorov
