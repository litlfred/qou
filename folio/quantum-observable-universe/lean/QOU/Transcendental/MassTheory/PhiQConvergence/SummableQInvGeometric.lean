import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Ring
import Mathlib.Algebra.Order.AbsoluteValue.Basic
import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import Mathlib.Tactic
import QOU.Core.PhiQConvergenceAlgebra

/-!
# `PhiQConvergence`, step 1 of 5: `summable_q_inv_geometric`

Split from `QOU.Transcendental.MassTheory.PhiQConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiQConvergence.lean`.

Archimedean step: T2 summable_q_inv_geometric
-/

namespace QOU.MassEndomorphism.PhiQConvergence

/-! ## Key analytic lemma: geometric summability -/

-- Ref: [habiro2004cyclotomic] §2 q-Pochhammer convergence; std analysis
/-- For `1 < q : ℝ`, the geometric series `Σ_{k≥0} q^(-(k+1))`
    converges absolutely. This is the foundation for Φ_q
    convergence — every term in the q-Pochhammer / quantum
    dilogarithm is bounded by a multiple of `q^{-k}`. -/
theorem summable_q_inv_geometric {q : ℝ} (hq : 1 < q) :
    Summable (fun k : ℕ => q ^ (-((k : ℤ) + 1))) := by
  -- Use Mathlib's geometric-series summability:
  --   |1/q| < 1 since q > 1
  -- Then Σ q^(-(k+1)) = q^(-1) · Σ q^(-k) converges.
  have hq_pos : 0 < q := lt_trans zero_lt_one hq
  have hq_inv_lt_one : (1 / q : ℝ) < 1 := by
    rw [div_lt_one hq_pos]; exact hq
  have hq_inv_nonneg : (0 : ℝ) ≤ 1 / q := by positivity
  -- Σ (1/q)^k converges absolutely (geometric ratio < 1)
  have h_geom : Summable (fun k : ℕ => (1 / q) ^ k) :=
    summable_geometric_of_lt_one hq_inv_nonneg hq_inv_lt_one
  -- Rewrite q^(-(k+1)) = (1/q)^(k+1) = (1/q) · (1/q)^k
  -- and multiply by the constant 1/q
  have hq_ne : q ≠ 0 := hq_pos.ne'
  have heq : (fun k : ℕ => q ^ (-((k : ℤ) + 1))) =
      (fun k : ℕ => (1 / q) * (1 / q) ^ k) := by
    funext k
    -- Step 1: normalize (k : ℤ) + 1 = ((k+1 : ℕ) : ℤ) for zpow_natCast.
    have key_cast : (((k : ℤ) + 1)) = ((k + 1 : ℕ) : ℤ) := by push_cast; ring
    -- Step 2: rewrite q^(-(k+1)) = (q^(k+1))⁻¹ = (q^k * q)⁻¹.
    rw [key_cast, zpow_neg, zpow_natCast, pow_succ]
    -- Goal becomes: (q^k * q)⁻¹ = (1/q) * (1/q)^k — pure field arithmetic.
    rw [mul_inv, ← inv_pow]
    ring
  rw [heq]
  exact h_geom.mul_left (1 / q)

/-! ## Φ_q absolute-convergence statement

The full convergence of the infinite PRODUCT `Φ_q(z) = ∏_{k≥1} (1 - q^{-k} z)^{-1}`
follows from the summability of the LOGARITHM:

    log Φ_q(z) = -Σ_{k≥1} log(1 - q^{-k} z)

For |z| < q, |q^{-k} z| < 1, so |log(1 - q^{-k} z)| ≤ 2|q^{-k} z|
(using |log(1-x)| ≤ 2|x| for |x| ≤ 1/2). Therefore:

    Σ |log(1 - q^{-k} z)| ≤ 2|z| · Σ q^{-k}

which converges by `summable_q_inv_geometric`. The infinite product
then `Multipliable`s to a positive real number.

The full Multipliable statement requires Mathlib's
`Multipliable.tprod_eq` machinery applied to the log-summability.
We state the corollary directly:
-/

/-! ## Φ_q multipliability (the convergence half of Gap 4)

We now upgrade the two facts above (geometric summability + non-vanishing
of factors) to the statement that the infinite product actually
`Multipliable`s.  The mechanism is Mathlib's
`Real.multipliable_one_add_of_summable`: if `Summable g` then
`Multipliable (fun k => 1 + g k)`.

We apply it twice:

  * with `g k = -(q^{-(k+1)} z)` to get `Multipliable (fun k => 1 - q^{-(k+1)} z)`
    (the *denominator* product);
  * with `g k = (1 - q^{-(k+1)} z)⁻¹ - 1` to get
    `Multipliable (fun k => (1 - q^{-(k+1)} z)⁻¹)` (the actual `Φ_q` product).

For the second application we need `Summable g`.  Writing
`a k = q^{-(k+1)} z`, we have `g k = a k / (1 - a k)`, and since
`|a k| ≤ |z|/q < 1` the denominator is bounded below by `c := 1 - |z|/q > 0`,
so `|g k| ≤ |a k| / c`, summable by comparison with the geometric series.
-/

end QOU.MassEndomorphism.PhiQConvergence
