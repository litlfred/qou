import QOU.Transcendental.Observations.QCltEsseenSharp.KolmogorovSharp

/-! Chain step of `QOU.Transcendental.Observations.QCltEsseenSharp`: `C0_eq_fmn`. Statement and proof unchanged. -/

namespace QOU.Observations.QCltEsseenSharp
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltEsseenSharpKernel QOU.Observations.QCltEsseenSharpFourier
variable {T : ℝ}
section Esseen
open QOU.Observations.QCltEsseenSmoothing QOU.Observations.QCltEsseenCharFun
open QOU.Observations.QCltBerryEsseenCited
variable {ν : Measure ℝ}

/-- **FMN form of `kolmogorov_sharp`**: `C₀ = 8e³·(A/σ̃)³·√(D/N)`, `σ̃² = Var/(ND)`, so the
bound reads `d_Kol ≤ 120e³·A³/σ̃³·√(D/N)` (`120e³ ≈ 2410`, against `76.36` in
`FMNCorollary30`). -/
theorem C0_eq_fmn {μ : Measure ℝ} {N D A : ℝ} (hN : 0 < N) (hD : 0 < D)
    (hvar : 0 < variance id μ) :
    C0 μ N D A = 8 * Real.exp 1 ^ 3 * A ^ 3 / (√(variance id μ / (N * D))) ^ 3 * √(D / N) := by
  have hsN := Real.sq_sqrt hN.le
  have hsD := Real.sq_sqrt hD.le
  have hsN0 := Real.sqrt_pos.2 hN
  have hsD0 := Real.sqrt_pos.2 hD
  have hsV0 := Real.sqrt_pos.2 hvar
  rw [C0, Real.sqrt_div hvar.le, Real.sqrt_mul hN.le, Real.sqrt_div hD.le]
  field_simp
  rw [show √D ^ 4 = (√D ^ 2) ^ 2 by ring, hsD, hsN]
  ring

end Esseen
end QOU.Observations.QCltEsseenSharp
