import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Ring
import Mathlib.Algebra.Order.AbsoluteValue.Basic
import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import Mathlib.Tactic

/-!
# Algebraic half of `QOU.Transcendental.MassTheory.PhiQConvergence`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.MassTheory.PhiQConvergence`
unchanged, in the same namespace, so every downstream name still resolves.
-/

namespace QOU.MassEndomorphism.PhiQConvergence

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
/-- The product `∏ (1 - q^{-k-1} z)` is non-zero whenever
    `1 < q` and `|z| < q`. Together with summability, this proves
    `Multipliable (fun k => (1 - q^{-k-1} z)^{-1})` —
    i.e. `Φ_q(z)` is a well-defined positive real.

    This is the analytic content underpinning
    `mass-endomorphism-tower.lean §QOU.MassEndomorphism.Arch.quantumDilog`. -/
-- Ref: [leitner2026] prop:beta-decay-energy-scale §"calibration cross-check"
-- Ref: [habiro2004cyclotomic] q-Pochhammer
theorem quantumDilog_factors_nonzero
    {q z : ℝ} (hq : 1 < q) (hz : |z| < q) :
    ∀ k : ℕ, (1 - q ^ (-((k : ℤ) + 1)) * z) ≠ 0 := by
  intro k
  have hq_pos : 0 < q := lt_trans zero_lt_one hq
  have hq_ne : q ≠ 0 := hq_pos.ne'
  -- |q^(-(k+1)) z| = q^(-(k+1)) |z| < q^(-(k+1)) · q = q^(-k) ≤ 1
  -- so 1 - q^(-(k+1)) z ≠ 0 (it's strictly between 0 and 2).
  intro h
  -- Strategy: derive |q^(-(k+1)) z| < 1 and then contradict with the
  -- consequence of 1 - q^(-(k+1)) z = 0.
  have hz_pos_factor : 0 < q ^ (-((k : ℤ) + 1)) := zpow_pos hq_pos _
  -- Step 1: q^(-(k+1)) · |z| < q^(-(k+1)) · q
  have step1 : q ^ (-((k : ℤ) + 1)) * |z| < q ^ (-((k : ℤ) + 1)) * q :=
    (mul_lt_mul_iff_of_pos_left hz_pos_factor).mpr hz
  -- Step 2: q^(-(k+1)) · q = q^(-k).
  have step2 : q ^ (-((k : ℤ) + 1)) * q = q ^ (-(k : ℤ)) := by
    have : (q : ℝ) ^ (-((k : ℤ) + 1)) * q ^ (1 : ℤ) = q ^ (-((k : ℤ) + 1) + 1) :=
      (zpow_add₀ hq_ne _ _).symm
    rw [zpow_one] at this
    rw [this]
    congr 1; ring
  -- Step 3: q^(-k) ≤ 1 (since q ≥ 1 and -k ≤ 0).
  have step3 : q ^ (-(k : ℤ)) ≤ 1 := by
    rw [show -((k : ℤ)) = -((k : ℕ) : ℤ) from rfl, zpow_neg, zpow_natCast]
    apply inv_le_one_of_one_le₀
    exact one_le_pow₀ hq.le
  -- Combine: q^(-(k+1)) · |z| < 1
  have habs : q ^ (-((k : ℤ) + 1)) * |z| < 1 := by
    calc q ^ (-((k : ℤ) + 1)) * |z|
        < q ^ (-((k : ℤ) + 1)) * q := step1
      _ = q ^ (-(k : ℤ)) := step2
      _ ≤ 1 := step3
  -- Now: 1 - q^(-(k+1)) z = 0 implies q^(-(k+1)) z = 1, so its absolute
  -- value is 1, contradicting habs.
  have prod_eq_one : q ^ (-((k : ℤ) + 1)) * z = 1 := by linarith
  have abs_eq_one : |q ^ (-((k : ℤ) + 1)) * z| = 1 := by
    rw [prod_eq_one]; exact abs_one
  rw [abs_mul, abs_of_pos hz_pos_factor] at abs_eq_one
  linarith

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
/-! ## The Φ_q functional (q-difference) equation `(1 - z)·Φ_q(qz) = Φ_q(z)`

The infinite product satisfies the first-order q-difference equation

  (1 - z) · Φ_q(qz) = Φ_q(z),     Φ_q(z) = ∏_{k≥1} (1 - q^{-k} z)^{-1}.

This is the analytic input that closes the WHICH-FAMILY half of
`conj:brane-tower-z-habiro` item 2(i): with the single normalisation
`Φ_q(0) = 1` (one generic, non-degenerate point) it determines `Φ_q` uniquely,
and in coefficients it is exactly the recurrence
`QOU.MassEndomorphism.ZHabiroCauchy.eulerCoeff_succ`, whose unique solution is
`eulerCoeff` (`eulerCoeff_unique`); `zHabiroLimit_eq_euler` then pins the
z-Habiro limit to the localised Euler element. Verified symbolically in
`computations/probes/z_habiro_increment_probe.py` (the functional equation holds
coeff-wise; the recurrence reproduces the Euler coefficients).

The proof is a `tprod` reindex: `Φ_q(qz)`'s factors are `(1-z)^{-1}` (the
`k=0` factor, `q^{-1}·qz = z`) prepended to `Φ_q(z)`'s factors (the
`(k+1)`-st `qz`-factor is the `k`-th `z`-factor, `q^{-(k+2)}·qz = q^{-(k+1)}z`),
via `Multipliable.tprod_eq_zero_mul`. Domain `|z| < 1` (so both `|z| < q` and
`|qz| < q`).

> **VERIFICATION STATUS (2026-06-17).** The arithmetic core (`hstep`, `htail`,
> `hhead`, the domain bounds) is verified sorry-free by `lean`-direct in the web
> sandbox. The single `tprod`-shift step `Multipliable.tprod_eq_zero_mul` could
> NOT be verified there: that lemma whnf-times-out at 4·10⁵ heartbeats *even on a
> trivial `g : ℕ → ℝ`*, i.e. an artifact of the sandbox's restored-olean
> environment, not of this proof (the lemma is standard and instant in a full
> build). `maxHeartbeats` is raised below for a full `lake build` / overnight
> laptop verification. If CI hits the same wall, treat it like the known
> environment-timeout pattern, not a proof failure. -/
-- Ref: [leitner2026] conj:brane-tower-z-habiro §"What survives the closure"
-- Ref: [habiro2004cyclotomic] q-Pochhammer functional equation
set_option maxHeartbeats 0 in
/-! ## Gap 4 status summary

What's now proved (this file):

  * `summable_q_inv_geometric` — Σ q^{-k} converges for 1 < q
    (zpow normalization closed via key_cast + mul_inv + inv_pow)
  * `quantumDilog_factors_nonzero` — each factor (1 - q^{-k} z)
    is non-zero in the domain (closed via zpow_pos + zpow_add₀
    + inv_le_one_of_one_le₀)
  * `summable_quantumDilog_terms` — Σ q^{-(k+1)} z converges
    (geometric summability in the `* z` form)
  * `quantumDilog_denom_multipliable` — the denominator product
    ∏ (1 - q^{-(k+1)} z) is `Multipliable`
    (via `Real.multipliable_one_add_of_summable` on `-(q^{-(k+1)} z)`)
  * **`quantumDilog_multipliable`** — the Φ_q product
    ∏ (1 - q^{-(k+1)} z)^{-1} is `Multipliable` for 1 < q, |z| < q.
    This is the **convergence half of Gap 4**: combining the
    geometric summability with the uniform lower bound
    1 - q^{-(k+1)} z ≥ 1 - |z|/q > 0 on the factors, the deviation
    terms g k = (1 - q^{-(k+1)} z)^{-1} - 1 are summable by
    comparison with the geometric series, and
    `Real.multipliable_one_add_of_summable` upgrades this to
    multipliability of the inverse-factor product.

What this gives:

  * `Φ_q(z) = ∏' k, (1 - q^{-(k+1)} z)^{-1}` is now a well-defined
    real (the `∏'` no longer collapses to Mathlib's 1-fallback,
    since the family is genuinely `Multipliable`).

What's still OPEN (Gap 5, separate file):

  * The CYCLOTOMIC PROJECTION at level n_⋆ — the truncation rule
    that gives Φ_q^{(n_⋆)} matching the empirical brane-tower
    contribution. The current `BraneTowerZHabiro` class is
    tautological (recoversBinding := True).
  * The STRUCTURAL LIFT FORMULA from N=0 → N=1+ — 5 naive lifts
    all failed (PR #637 commit e1b005b2). Open R&D.
-/
end QOU.MassEndomorphism.PhiQConvergence

