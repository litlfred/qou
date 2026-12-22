import QOU.Transcendental.MathlibExt.DilogPartARiemannSum.RiemannSumForm
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit.PartialProductLogEqMseries

/-!
# `DilogPartARiemannSum`, step 3 of 4: `tendsto_one_sub_div_pow_sub_one`

Split from `QOU.Transcendental.MathlibExt.DilogPartARiemannSum` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tendsto_one_sub_div_pow_sub_one
-/


namespace QPochhammer

open scoped BigOperators
open Filter Topology


/-- **m-series termwise-limit ingredient (1) — the per-term coefficient limit.**
    (Independent of the leading Riemann-sum route in `DilogPartAConvergence.lean`
    / PR #4106; this is the parallel `m`-series route.)  In the `m`-series form
    of `(1-q)·log Φ_n` (`partialProduct_log_eq_mseries`), the `q`-dependent
    rescaling of the `m`-th term is `(1-q)/(q^{m+1}-1)`, and it tends to the
    Riemann weight `-1/(m+1)` as `q → 1`.  Proof: for `q ≠ 1`,
    `q^{m+1}-1 = (q-1)·Σ_{j≤m} qʲ` (`geom_sum_eq`), so the ratio equals
    `-1/Σ_{j≤m} qʲ`, which is continuous at `q = 1` with value `-1/(m+1)`.
    Combined with `qⁿ⁽ᵐ⁺¹⁾ → 0` (when `n(1-q) → ∞`) this gives the termwise limit
    `x^{m+1}/(m+1)²`; the dominated-convergence exchange with the `m`-sum is the
    remaining core (still open). -/
theorem tendsto_one_sub_div_pow_sub_one (m : ℕ) :
    Tendsto (fun q : ℝ => (1 - q) / (q ^ (m + 1) - 1)) (𝓝[≠] 1)
      (𝓝 (-1 / ((m : ℝ) + 1))) := by
  have hcong : (fun q : ℝ => (1 - q) / (q ^ (m + 1) - 1))
      =ᶠ[𝓝[≠] 1] fun q : ℝ => -1 / (∑ j ∈ Finset.range (m + 1), q ^ j) := by
    filter_upwards [self_mem_nhdsWithin] with q hq
    have hsub : q - 1 ≠ 0 := sub_ne_zero.mpr hq
    have hgm : q ^ (m + 1) - 1 = (q - 1) * (∑ j ∈ Finset.range (m + 1), q ^ j) := by
      rw [← geom_sum_mul]; ring
    rw [hgm, show (1 : ℝ) - q = (q - 1) * (-1 : ℝ) by ring, mul_div_mul_left _ _ hsub]
  rw [tendsto_congr' hcong]
  have hcont : Tendsto (fun q : ℝ => ∑ j ∈ Finset.range (m + 1), q ^ j) (𝓝 1)
      (𝓝 ((m : ℝ) + 1)) := by
    have h := tendsto_finset_sum (Finset.range (m + 1))
      (fun j _ => (continuous_pow j).tendsto (1 : ℝ))
    simpa using h
  have hne : ((m : ℝ) + 1) ≠ 0 := by positivity
  exact (tendsto_const_nhds.div hcont hne).mono_left nhdsWithin_le_nhds


end QPochhammer
