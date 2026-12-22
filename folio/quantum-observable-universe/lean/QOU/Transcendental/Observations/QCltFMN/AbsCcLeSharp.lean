import QOU.Transcendental.Observations.QCltFMN.PowLeFactorialMulExp
import QOU.Transcendental.Observations.QCltEsseenCharFun.NormCharFunSubLe

/-!
# `QCltFMN`, step 7 of 12: `abs_cc_le_sharp`

Part of the proof of Féray–Méliot–Nikeghbali, Corollary 30; overview in
`QOU.Transcendental.Observations.QCltFMN`.

Archimedean step: T3 `abs_cc_le_sharp`
-/

namespace QOU.Observations.QCltFMN

open MeasureTheory ProbabilityTheory Filter Topology Set
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltEsseenCharFun

variable {μ : Measure ℝ} {N D A : ℝ}

/-- The uniform cumulant bound for the Taylor coefficients of order at least three. -/
theorem abs_cc_le_sharp (hN : 0 < N) (hD : 0 < D) (hA : 0 < A)
    (hcum : UniformCumulantBound μ N D A) (m : ℕ) :
    |cc μ (m + 3)| ≤ N / (4 * D) * (2 * D * A) ^ 3 * (Real.exp 1 * (2 * D * A)) ^ m := by
  have hfac : (0 : ℝ) < (m + 3).factorial := by exact_mod_cast (m + 3).factorial_pos
  rw [cc, abs_div, abs_of_pos hfac, div_le_iff₀ hfac]
  have h := hcum (m + 3) (by omega)
  rw [show m + 3 - 2 = m + 1 by omega, show m + 3 - 1 = m + 2 by omega] at h
  push_cast at h
  calc |cumulant μ (m + 3)| ≤ N * ((m : ℝ) + 3) ^ (m + 1) * (2 * D) ^ (m + 2) * A ^ (m + 3) := h
    _ ≤ N * ((m + 3).factorial * (Real.exp 1 ^ m / 2)) * (2 * D) ^ (m + 2) * A ^ (m + 3) := by
        have := pow_le_factorial_mul_exp m
        gcongr
    _ = _ := by rw [mul_pow]; field_simp; ring

end QOU.Observations.QCltFMN
