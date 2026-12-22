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
  choose `n(q) = ⌊log(ρ/x)/log q⌋` — the largest `n` with `x qⁿ ≤ ρ`.  Because `ρ` stays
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

* `nOfQ` — the bulk floor index `n(q) = ⌊log(ρ/x)/log q⌋₊`.
* `nOfQ_mul_pow_le` / `nOfQ_mul_pow_gt` — the two-sided endpoint bracket
  `ρ/q < x q^{n(q)} ≤ ρ` for `1 < q`.
* `tendsto_nOfQ_mul_pow` — the clean endpoint limit `x q^{n(q)} → ρ` in `𝓝[>] 1`.
* `wp1_bulk_tendsto` — the INNER bulk closure `−(1−q)·Σ → Li₂(x) − Li₂(ρ)`.

Everything is over `ℝ` (archimedean — `LiTwo`, `Real.log`, `Real.exp`, and the ordering
`1 < q` live past the substrate→archimedean wall).

-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit; bean qou-jplv; PR #4299
-- Ref: [faddeev1994] https://doi.org/10.1142/S0217732394002793

Archimedean step: T2 `wp1_outer_tendsto` (T2: a divided-power tower summed at a point, with a rate; the rest of the file is meant to be restated on cuts). Polylog family, bean `qou-tnz8`.

Archimedean step: T3 `tendsto_nOfQ_mul_pow`. The remaining 2 statement(s) of this file are one per module in the `DilogPartBIteratedLimit/` chain; import `QOU.Transcendental.MathlibExt.DilogPartBIteratedLimit.Wp1OuterTendsto` for all of them.

-/

namespace DilogPartBIteratedLimit
open _root_.DilogPartAConvergence _root_.DilogReflection _root_.DilogPartBBranchPointSum

open Filter Topology _root_.QPochhammer

/-- The **bulk floor index** `n(q) = ⌊log(ρ/x)/log q⌋₊` — the largest `n` with
    `x qⁿ ≤ ρ` when `1 < q` and `x < ρ`.  Unlike the branch-point index
    `⌊log_q(1/x)⌋`, the target `ρ` is *interior* (`ρ < 1`), which is what makes the
    endpoint limit oscillation-free. -/
noncomputable def nOfQ (x q ρ : ℝ) : ℕ := ⌊Real.log (ρ / x) / Real.log q⌋₊

/-- **Upper endpoint bound.**  For `0 < x`, `x < ρ`, `1 < q`:  `x · q^{n(q)} ≤ ρ`.
    Floor gives `n(q) ≤ log(ρ/x)/log q`, so `n(q)·log q ≤ log(ρ/x)`, hence
    `q^{n(q)} = exp(n(q)·log q) ≤ exp(log(ρ/x)) = ρ/x`. -/
theorem nOfQ_mul_pow_le {x ρ q : ℝ} (hx0 : 0 < x) (hxρ : x < ρ) (hq1 : 1 < q) :
    x * q ^ (nOfQ x q ρ) ≤ ρ := by
  have hq0 : 0 < q := by linarith
  have ht : 0 < Real.log q := Real.log_pos hq1
  have hρ0 : 0 < ρ := lt_trans hx0 hxρ
  have hρx1 : 1 < ρ / x := (one_lt_div hx0).mpr hxρ
  have hL : 0 < Real.log (ρ / x) := Real.log_pos hρx1
  have hr0 : 0 ≤ Real.log (ρ / x) / Real.log q := le_of_lt (div_pos hL ht)
  have hnle : ((nOfQ x q ρ : ℕ) : ℝ) ≤ Real.log (ρ / x) / Real.log q :=
    Nat.floor_le hr0
  have hnt : ((nOfQ x q ρ : ℕ) : ℝ) * Real.log q ≤ Real.log (ρ / x) :=
    (le_div_iff₀ ht).mp hnle
  have hpow : q ^ (nOfQ x q ρ) = Real.exp (((nOfQ x q ρ : ℕ) : ℝ) * Real.log q) := by
    have h := Real.exp_nat_mul (Real.log q) (nOfQ x q ρ)
    rw [Real.exp_log hq0] at h
    exact h.symm
  have hexpL : Real.exp (Real.log (ρ / x)) = ρ / x := Real.exp_log (by positivity)
  have hq_n_le : q ^ (nOfQ x q ρ) ≤ ρ / x := by
    rw [hpow]
    calc Real.exp (((nOfQ x q ρ : ℕ) : ℝ) * Real.log q)
        ≤ Real.exp (Real.log (ρ / x)) := Real.exp_le_exp.mpr hnt
      _ = ρ / x := hexpL
  calc x * q ^ (nOfQ x q ρ) ≤ x * (ρ / x) := mul_le_mul_of_nonneg_left hq_n_le hx0.le
    _ = ρ := by field_simp

/-- **Lower endpoint bound.**  For `0 < x`, `x < ρ`, `1 < q`:  `ρ/q < x · q^{n(q)}`.
    Floor gives `log(ρ/x)/log q < n(q) + 1`, so `log(ρ/x) − log q < n(q)·log q`, hence
    `q^{n(q)} = exp(n(q)·log q) > exp(log(ρ/x) − log q) = (ρ/x)·(1/q) = ρ/(x q)`, so
    `x q^{n(q)} > ρ/q`. -/
theorem nOfQ_mul_pow_gt {x ρ q : ℝ} (hx0 : 0 < x) (hxρ : x < ρ) (hq1 : 1 < q) :
    ρ / q < x * q ^ (nOfQ x q ρ) := by
  have hq0 : 0 < q := by linarith
  have ht : 0 < Real.log q := Real.log_pos hq1
  have hρ0 : 0 < ρ := lt_trans hx0 hxρ
  have hρx1 : 1 < ρ / x := (one_lt_div hx0).mpr hxρ
  have hlt : Real.log (ρ / x) / Real.log q < ((nOfQ x q ρ : ℕ) : ℝ) + 1 :=
    Nat.lt_floor_add_one _
  have hnt : Real.log (ρ / x) - Real.log q < ((nOfQ x q ρ : ℕ) : ℝ) * Real.log q := by
    have h := (div_lt_iff₀ ht).mp hlt
    rw [add_mul, one_mul] at h
    linarith
  have hpow : q ^ (nOfQ x q ρ) = Real.exp (((nOfQ x q ρ : ℕ) : ℝ) * Real.log q) := by
    have h := Real.exp_nat_mul (Real.log q) (nOfQ x q ρ)
    rw [Real.exp_log hq0] at h
    exact h.symm
  have hexpL : Real.exp (Real.log (ρ / x)) = ρ / x := Real.exp_log (by positivity)
  have hstep : ρ / (x * q) < q ^ (nOfQ x q ρ) := by
    rw [hpow]
    have hmono : Real.exp (Real.log (ρ / x) - Real.log q)
        < Real.exp (((nOfQ x q ρ : ℕ) : ℝ) * Real.log q) := Real.exp_lt_exp.mpr hnt
    have heq : Real.exp (Real.log (ρ / x) - Real.log q) = ρ / (x * q) := by
      rw [Real.exp_sub, hexpL, Real.exp_log hq0]
      field_simp
    rw [heq] at hmono
    exact hmono
  have hval : x * (ρ / (x * q)) = ρ / q := by field_simp
  calc ρ / q = x * (ρ / (x * q)) := hval.symm
    _ < x * q ^ (nOfQ x q ρ) := mul_lt_mul_of_pos_left hstep hx0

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
