import QOU.Transcendental.MathlibExt.DilogPartBBranchPointSum
import QOU.Transcendental.MathlibExt.DilogReflection.LiTwoSumSubTwoLiTwoHalf

/-!
# Part B of `conj:dilogarithm-archimedean-limit` — the INNER bulk-closure limit (W-P1)

The `wp1_riemann_bound` of `DilogPartBBranchPointSum` (PR #4262, sorry-free) sandwiches
the positive-factor rescaled log-sum `(1−q)·Σ_{k<n} log(1−xqᵏ)` against the dilog
difference `Li₂(xqⁿ) − Li₂(x)` with an explicit boundary-decomposition error, for any
`1 < q` and `x qⁿ < 1`:

`0 ≤ (Li₂(xqⁿ) − Li₂(x)) − (1−q)Σ log(1−xqᵏ)`
`  ≤ (q−1)·(−log(1−xqⁿ)) − (q−1)·qⁿ·(−log(1−x))`.

The **iterated-limit** reading of W-P1 (coordination ledger
`docs/coordination/dilog-part-b-cusp-attack.md`, PR #4299, numerical probe
`computations/probes/dilog_partb_iterated_limit_probe.py`, exit 0) closes the residual
**without any Diophantine / no-resonance hypothesis** by taking the two limits in order:

* **INNER (this file, bulk):** fix `x ∈ (0,1)` and a target `ρ ∈ (x,1)` *interior*, and
  choose `n(q)`, the largest `n` with `x qⁿ ≤ ρ`.  Because `ρ` stays
  bounded away from the branch point `u = 1/x`, the endpoint converges *cleanly*:
  `ρ/q < x q^{n(q)} ≤ ρ`, so `x q^{n(q)} → ρ⁻` as `q → 1⁺` (the floor error `frac·log q`
  is absorbed by the `1/q → 1` factor — **no oscillation**, which is exactly what the
  interior `ρ` buys over the branch-point `n = ⌊log_q(1/x)⌋`).  Then `Li₂(x q^{n(q)}) →
  Li₂(ρ)` by continuity of `Li₂` on `(0,1)`, and the `wp1_riemann_bound` majorant `→ 0`
  because `−log(1 − x q^{n(q)}) ≤ −log(1 − ρ)` is **bounded** (the Diophantine subtlety
  is sidestepped).  Hence

      `−(1−q)·Σ_{k<n(q)} log(1−xqᵏ)  ⟶  Li₂(x) − Li₂(ρ)`   as `q → 1⁺`.

* **OUTER (sibling / follow-up):** `Li₂(x) − Li₂(ρ) → Li₂(x) − π²/6` as `ρ → 1⁻`, by the
  Abel / left-continuity brick `tendsto_LiTwo_nhdsWithin_lt_one` (sorry-free,
  `DilogReflection.lean`).  The composite iterated limit is the W-P1 target `Li₂(x) −
  π²/6` with **no** Diophantine input — the honest closeable route.

This file provides the INNER brick, sorry-free:

* `nOfQ` — the bulk floor index `n(q)`, the largest `n` with `x qⁿ ≤ ρ`; no logarithm is needed.
* `nOfQ_mul_pow_le` / `nOfQ_mul_pow_gt` — the two-sided endpoint bracket
  `ρ/q < x q^{n(q)} ≤ ρ` for `1 < q`, over any archimedean ordered field.
* `tendsto_nOfQ_mul_pow` — the clean endpoint limit `x q^{n(q)} → ρ` in `𝓝[>] 1`.
* `wp1_bulk_tendsto` — the INNER bulk closure `−(1−q)·Σ → Li₂(x) − Li₂(ρ)`.

The limits are over `ℝ` (`LiTwo` and `Real.log` live past the substrate→archimedean wall).

-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit; bean qou-jplv; PR #4299
-- Ref: [faddeev1994] https://doi.org/10.1142/S0217732394002793

Archimedean step: T2 `wp1_outer_tendsto` (T2: a divided-power tower summed at a point, with a rate; the rest of the file is meant to be restated on cuts). Polylog family, bean `qou-tnz8`.

Archimedean step: T3 `tendsto_nOfQ_mul_pow`. The remaining 2 statement(s) of this file are one per module in the `DilogPartBIteratedLimit/` chain; import `QOU.Transcendental.MathlibExt.DilogPartBIteratedLimit.Wp1OuterTendsto` for all of them.

-/

namespace DilogPartBIteratedLimit
open _root_.DilogPartAConvergence _root_.DilogReflection _root_.DilogPartBBranchPointSum

open Filter Topology _root_.QPochhammer

/-- The **bulk floor index** `n(q)`: the largest `n` with `x qⁿ ≤ ρ` when `1 < q` and
    `x < ρ`, and `0` when there is none.  It exists because the ordered field is archimedean,
    so no logarithm is needed to name it; over `ℝ` it is `⌊log(ρ/x)/log q⌋₊`.  Unlike the
    branch-point index `⌊log_q(1/x)⌋`, the target `ρ` is *interior* (`ρ < 1`), which is what
    makes the endpoint limit oscillation-free. -/
noncomputable def nOfQ {K : Type*} [Field K] [LinearOrder K] (x q ρ : K) : ℕ :=
  open Classical in if h : ∃ n : ℕ, x * q ^ n ≤ ρ ∧ ρ < x * q ^ (n + 1) then h.choose else 0

/-- The index brackets the target: `x q^{n(q)} ≤ ρ < x q^{n(q)+1}`, over any archimedean
    ordered field.  The powers of `q > 1` are unbounded, so `ρ/x` lies between two
    consecutive ones. -/
theorem nOfQ_spec {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] [Archimedean K]
    {x ρ q : K} (hx0 : 0 < x) (hxρ : x < ρ) (hq1 : 1 < q) :
    x * q ^ nOfQ x q ρ ≤ ρ ∧ ρ < x * q ^ (nOfQ x q ρ + 1) := by
  have h : ∃ n : ℕ, x * q ^ n ≤ ρ ∧ ρ < x * q ^ (n + 1) := by
    obtain ⟨n, hn, hn'⟩ := exists_nat_pow_near ((one_le_div hx0).mpr hxρ.le) hq1
    exact ⟨n, by rwa [le_div_iff₀' hx0] at hn, by rwa [div_lt_iff₀' hx0] at hn'⟩
  rw [nOfQ, dif_pos h]
  exact h.choose_spec

/-- **Upper endpoint bound.**  For `0 < x`, `x < ρ`, `1 < q`:  `x · q^{n(q)} ≤ ρ`. -/
theorem nOfQ_mul_pow_le {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    [Archimedean K] {x ρ q : K} (hx0 : 0 < x) (hxρ : x < ρ) (hq1 : 1 < q) :
    x * q ^ nOfQ x q ρ ≤ ρ :=
  (nOfQ_spec hx0 hxρ hq1).1

/-- **Lower endpoint bound.**  For `0 < x`, `x < ρ`, `1 < q`:  `ρ/q < x · q^{n(q)}`, which is
    `ρ < x q^{n(q)+1}` divided by `q`. -/
theorem nOfQ_mul_pow_gt {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    [Archimedean K] {x ρ q : K} (hx0 : 0 < x) (hxρ : x < ρ) (hq1 : 1 < q) :
    ρ / q < x * q ^ nOfQ x q ρ := by
  rw [div_lt_iff₀ (one_pos.trans hq1), mul_assoc, ← pow_succ]
  exact (nOfQ_spec hx0 hxρ hq1).2

/-- **Clean endpoint limit (INNER, bulk).**  For `0 < x`, `x < ρ`, `ρ < 1`, the endpoint
    `x · q^{n(q)}` converges to `ρ` as `q → 1⁺`.  Squeezed between `ρ/q → ρ` (lower,
    `nOfQ_mul_pow_gt`) and the constant `ρ` (upper, `nOfQ_mul_pow_le`).  The absence of
    oscillation — the whole point of the bulk route — is visible in the `ρ/q` lower
    envelope tending to `ρ` cleanly. -/
theorem tendsto_nOfQ_mul_pow {x ρ : ℝ} (hx0 : 0 < x) (hxρ : x < ρ) (_hρ1 : ρ < 1) :
    Tendsto (fun q => x * q ^ (nOfQ x q ρ)) (𝓝[>] (1 : ℝ)) (𝓝 ρ) := by
  have hlow : Tendsto (fun q : ℝ => ρ / q) (𝓝[>] (1 : ℝ)) (𝓝 ρ) := by
    have h : Tendsto (fun q : ℝ => ρ / q) (𝓝 (1 : ℝ)) (𝓝 (ρ / 1)) :=
      (tendsto_const_nhds).div tendsto_id (by norm_num)
    rw [div_one] at h
    exact h.mono_left nhdsWithin_le_nhds
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow tendsto_const_nhds ?_ ?_
  · filter_upwards [self_mem_nhdsWithin] with q hq
    exact (nOfQ_mul_pow_gt hx0 hxρ hq).le
  · filter_upwards [self_mem_nhdsWithin] with q hq
    exact nOfQ_mul_pow_le hx0 hxρ hq


end DilogPartBIteratedLimit
