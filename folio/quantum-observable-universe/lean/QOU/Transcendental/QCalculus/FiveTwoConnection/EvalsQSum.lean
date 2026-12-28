import QOU.Transcendental.MathlibExt.ConvergentSeries.EvalsTsum
import MathlibExt.QDifferenceDuality

/-!
# The value of a formal sum of admissible terms

One step of the chain in `FiveTwoConnection.lean`.

Archimedean step: T3 evals_qSum
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex Set Filter Topology
open ConvergentSeries

/-- **The value of a formal sum** whose `n`-th term is divisible by `q^{n-1}`. -/
theorem evals_qSum {ρ : ℝ} {κ : ℂ} (hρ : 0 ≤ ρ) (hκ : ‖κ‖ ≤ ρ) {t : ℕ → PowerSeries ℂ}
    (ht : QDifferenceDuality.Admissible t) {M : ℕ → ℝ} {v : ℕ → ℂ} (h : ∀ n, Evals ρ κ (t n) (M n) (v n))
    (hM : Summable M) : Evals ρ κ (QDifferenceDuality.qSum t) (∑' n, M n) (∑' n, v n) := by
  refine evals_tsum hρ hκ h hM fun i => ?_
  have z := hasSum_sum_of_ne_finset_zero (L := SummationFilter.unconditional ℕ)
    (f := fun n => PowerSeries.coeff i (t n)) (s := Finset.range (i + 2)) fun n hn => by
      have : i + 2 ≤ n := by simpa using hn
      exact PowerSeries.X_pow_dvd_iff.1 (ht n) i (by omega)
  convert z using 1
  rw [QDifferenceDuality.qSum, PowerSeries.coeff_mk, map_sum]

end QOU.QCalculus.FiveTwoConnection
