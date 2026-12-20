import QOU.Transcendental.Observations.QCltEsseenCharFun.CcTwo
import QOU.Transcendental.Observations.QCltEsseenCharFun
import Mathlib.Probability.Moments.MGFAnalytic
import Mathlib.Probability.Moments.ComplexMGF
import Mathlib.Analysis.Analytic.OfScalars
import QOU.Transcendental.Observations.QCltBerryEsseenCited

/-!
# `QCltEsseenCharFun`, step 5 of 14: `abs_cc_le`

Split from `QOU.Transcendental.Observations.QCltEsseenCharFun` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_cc_le
-/


namespace QOU.Observations.QCltEsseenCharFun

open MeasureTheory ProbabilityTheory Filter Topology
open QOU.Observations.QCltBerryEsseenCited
variable {μ : Measure ℝ}


section Bound

variable {N D A : ℝ}

/-- `|κ_n/n!| ≤ N/(2D) · (2eDA)ⁿ` for `n ≥ 2`, from `|κ_n| ≤ N nⁿ⁻² (2D)ⁿ⁻¹ Aⁿ`. -/
theorem abs_cc_le (hD : 0 < D) (hA : 0 < A) (hcum : UniformCumulantBound μ N D A) {n : ℕ}
    (hn : 2 ≤ n) : |cc μ n| ≤ N / (2 * D) * (2 * Real.exp 1 * D * A) ^ n := by
  have hfac : (0 : ℝ) < n.factorial := by exact_mod_cast n.factorial_pos
  have hn0 : (1 : ℝ) ≤ n := by exact_mod_cast (by omega : 1 ≤ n)
  have hpow : (n : ℝ) ^ (n - 2) ≤ (n : ℝ) ^ n := pow_le_pow_right₀ hn0 (by omega)
  have hexpn : (n : ℝ) ^ n / n.factorial ≤ Real.exp 1 ^ n := by
    rw [← Real.exp_nat_mul, mul_one]; exact Real.pow_div_factorial_le_exp _ (by positivity) n
  have h2D : (2 * D) ^ (n - 1) = (2 * D) ^ n / (2 * D) := by
    rw [eq_div_iff (by positivity), ← pow_succ, Nat.sub_add_cancel (by omega)]
  have hN : 0 ≤ N := by
    have := (abs_nonneg _).trans (hcum n hn)
    have hp : 0 < (n : ℝ) ^ (n - 2) * (2 * D) ^ (n - 1) * A ^ n := by positivity
    nlinarith
  rw [cc, abs_div, abs_of_pos hfac, div_le_iff₀ hfac]
  calc |cumulant μ n| ≤ N * (n : ℝ) ^ (n - 2) * (2 * D) ^ (n - 1) * A ^ n := hcum n hn
    _ ≤ N * (n : ℝ) ^ n * (2 * D) ^ (n - 1) * A ^ n := by gcongr
    _ = N / (2 * D) * (2 * D * A) ^ n * ((n : ℝ) ^ n / n.factorial) * n.factorial := by
        rw [h2D]; field_simp; ring
    _ ≤ N / (2 * D) * (2 * D * A) ^ n * Real.exp 1 ^ n * n.factorial := by gcongr
    _ = N / (2 * D) * (2 * Real.exp 1 * D * A) ^ n * n.factorial := by ring

/-- The radius `1/(2eDA)` of the cumulant series. -/
noncomputable def rad (D A : ℝ) : ℝ := 1 / (2 * Real.exp 1 * D * A)


end Bound
end QOU.Observations.QCltEsseenCharFun
