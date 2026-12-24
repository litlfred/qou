import QOU.Transcendental.MathlibExt.DilogPartARiemannSum.TendstoOneSubDivPowSubOne
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit.PartialProductLogEqMseries

/-!
# `DilogPartARiemannSum`, step 4 of 4: `tendsto_pow_mul_nhds_zero`

Split from `QOU.Transcendental.MathlibExt.DilogPartARiemannSum` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tendsto_pow_mul_nhds_zero
-/


namespace QPochhammer

open scoped BigOperators
open Filter Topology


/-- **m-series termwise-limit ingredient (2) — the tail factor vanishes.**  For `0 < q < 1` the numerator
    tail `q^{(m+1)n} → 0` as `n → ∞` (`= (q^{m+1})ⁿ` with `0 < q^{m+1} < 1`).  This
    is the `n → ∞` half of the `q^{(m+1)n} → 0` behaviour that, jointly with
    `n(1-q) → ∞`, sends the numerator `(q^{(m+1)n} − 1) → −1`; combined with
    Brick 3 the `m`-th term tends to the Riemann weight `x^{m+1}/(m+1)²`. -/
theorem tendsto_pow_mul_nhds_zero {q : ℝ} (hq0 : 0 < q) (hq1 : q < 1) (m : ℕ) :
    Tendsto (fun n : ℕ => q ^ ((m + 1) * n)) atTop (𝓝 0) := by
  have hbase0 : (0 : ℝ) ≤ q ^ (m + 1) := (pow_pos hq0 _).le
  have hbase1 : q ^ (m + 1) < 1 := pow_lt_one₀ hq0.le hq1 (Nat.succ_ne_zero m)
  have h := tendsto_pow_atTop_nhds_zero_of_lt_one hbase0 hbase1
  simpa [pow_mul] using h


end QPochhammer
