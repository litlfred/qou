import QOU.Transcendental.Observations.QCltEsseenSharp.C0EqFmn

/-! Chain step of `QOU.Transcendental.Observations.QCltEsseenSharp`: `fmn_sharp`. Statement and proof unchanged. -/

namespace QOU.Observations.QCltEsseenSharp
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltEsseenSharpKernel QOU.Observations.QCltEsseenSharpFourier
variable {T : ℝ}
section Esseen
open QOU.Observations.QCltEsseenSmoothing QOU.Observations.QCltEsseenCharFun
open QOU.Observations.QCltBerryEsseenCited
variable {ν : Measure ℝ}

/-- **`FMNCorollary30` with the constant `120e³` in place of `76.36`**, for laws with all
exponential moments (proved; `120e³ ≈ 2410`). -/
theorem fmn_sharp {μ : Measure ℝ} [IsProbabilityMeasure μ] {N D A : ℝ} (hN : 0 < N)
    (hD : 0 < D) (hA : 0 < A) (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ)
    (hcent : ∫ x, x ∂μ = 0) (hvar : 0 < variance id μ) (hcum : UniformCumulantBound μ N D A)
    (a : ℝ) :
    |μ.real (Iic (a * √(variance id μ))) - (gaussianReal 0 1).real (Iic a)|
      ≤ 120 * Real.exp 1 ^ 3 * A ^ 3 / (√(variance id μ / (N * D))) ^ 3 * √(D / N) := by
  refine (kolmogorov_sharp hexp hcent hvar hN hD hA hcum a).trans (le_of_eq ?_)
  rw [C0_eq_fmn hN hD hvar]; ring

end Esseen
end QOU.Observations.QCltEsseenSharp
