import QOU.Transcendental.MathlibExt.DilogPartARiemannSum
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit.PartialProductLogEqMseries

/-!
# `DilogPartARiemannSum`, step 2 of 4: `riemann_sum_form`

Split from `QOU.Transcendental.MathlibExt.DilogPartARiemannSum` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 riemann_sum_form
-/


namespace QPochhammer

open scoped BigOperators
open Filter Topology


/-- **Brick 2 — the Riemann-sum structure.**  The rescaled sum
    `(1-q)·Σ_{k<n} −log(1 - x qᵏ)` is *exactly* the left-endpoint Riemann sum of
    the integrand `h(u) = −log(1 - x u)/u` over the geometric partition
    `1 = q⁰ > q¹ > ⋯ > qⁿ`, whose `k`-th cell has width `qᵏ − qᵏ⁺¹ = qᵏ(1-q)`:

    `(1-q)·Σ_{k<n} −log(1 - x qᵏ) = Σ_{k<n} h(qᵏ)·(qᵏ − qᵏ⁺¹)`.

    As `q → 1⁻` (mesh → 0) with `qⁿ → 0` (the partition fills `(0,1]`), this
    Riemann sum converges to `∫₀¹ −log(1 - x u)/u du = Li₂(x)` — the remaining
    analytic core of Part A. -/
theorem riemann_sum_form {q x : ℝ} (hq0 : 0 < q) (n : ℕ) :
    (1 - q) * ∑ k ∈ Finset.range n, -Real.log (1 - x * q ^ k)
      = ∑ k ∈ Finset.range n,
          -Real.log (1 - x * q ^ k) / q ^ k * (q ^ k - q ^ (k + 1)) := by
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl (fun k _ => ?_)
  have hqk : q ^ k ≠ 0 := ne_of_gt (pow_pos hq0 k)
  rw [pow_succ]
  field_simp


end QPochhammer
