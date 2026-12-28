import QOU.Transcendental.MathlibExt.Polylog.SingleValued.CorrectedPolylogEqSum

/-!
# `SingleValued`, `reflectedPolylog_eq_sum`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 reflectedPolylog_eq_sum
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- The same on the whole plane. -/
theorem reflectedPolylog_eq_sum {n : ℕ} {c b : ℕ → ℝ}
    (hc : ∀ r < n, c r = ∑ i ∈ (Finset.range (r + 1)).filter Even, b i * ((-1) ^ (r - i) / ((r - i).factorial : ℝ)))
    (hcn : ¬Even n → c n = ∑ i ∈ (Finset.range n).filter Even, b i * (1 / (2 * ((n - i).factorial : ℝ)))) (z : ℂ) :
    reflectedPolylog n c z = ∑ i ∈ (Finset.range n).filter Even, b i * Real.log ‖z‖ ^ i * singleValued (n - i) z := by
  simp only [reflectedPolylog, singleValued]
  split_ifs with h
  · exact correctedPolylog_eq_sum hc hcn z
  · rw [correctedPolylog_eq_sum hc hcn, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i hi => ?_
    obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hi
    have h3 : (-1 : ℝ) ^ (n + 1) = (-1) ^ (n - i + 1) := by
      conv_lhs => rw [show n + 1 = i + (n - i + 1) by have := Finset.mem_range.1 h1; omega, pow_add, h2.neg_one_pow, one_mul]
    rw [norm_inv, Real.log_inv, h2.neg_pow, h3]; ring

end Polylog
