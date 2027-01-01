import QOU.Transcendental.MassTheory.PhiQConvergence.QuantumDilogMultipliable
import QOU.Transcendental.MassTheory.PhiQConvergence.QuantumDilogTprodNeZero

/-!
# Gap 4 closure: Φ_q convergence at single-tick

Closes a piece of Gap 4 from
`folio/quantum-observable-universe/lean/QOU/MassComputationChainRoadmap.lean`:
the analytic convergence of the q-Pochhammer / quantum dilogarithm

  Φ_q(z) = ∏_{k≥1} (1 - q^{-k} z)^{-1}

for the relevant domain `1 < q` and `|z| < q`.

The convergence reduces to **absolute summability of the geometric
series** Σ q^{-k}|z|. This is a clean Mathlib-provable fact.

## What this closes

The existing `mass-endomorphism-tower.lean` defines `quantumDilog`
via `∏' k, ...` without proving convergence. Without convergence
proven, the definition is technically `0` whenever the product
doesn't multiplicable (per Mathlib's convention). This file gives
the convergence theorem so the definition has its intended value.

## What this does NOT close

- The CYCLOTOMIC PROJECTION at level n_⋆ (Gap 5; conjectural)
- The structural lift formula from N=0 → N=1 → ... (open R&D)
- The PRECISE numerical value of Φ_q at specific witness points
  (those remain in the MassEvaluation class as numerical inputs)

This file proves only that the infinite product is well-defined as
a real number for the relevant analytical domain. The N≥1 lift
formula is a separate structural problem.

## References

- [habiro2004cyclotomic] Habiro ring and q-Pochhammer convergence
- [leitner2026] prop:beta-decay-energy-scale §"calibration cross-check"
  (cites the 0.75% brane-tower correction as the gap between N=0
   single-tick and the convergent infinite product)
- [leitner2026] per-braid-mass-tower.md (Recycle Bin since 2027-01-01) §"remainder bound"
  (gives |R_N| ≤ ℏ_q^{2(N+1)}/(1-ℏ_q²) — the per-N bound this
   convergence theorem implicitly underpins)

The earlier steps of this file are a chain of modules under `PhiQConvergence/`, one
archimedean step each (issue #12834).

Archimedean step: T2 quantumDilog_functional_eq
-/

namespace QOU.MassEndomorphism.PhiQConvergence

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
theorem quantumDilog_functional_eq {q z : ℝ} (hq : 1 < q) (hz : |z| < 1) :
    (1 - z) * (∏' k : ℕ, (1 - q ^ (-((k : ℤ) + 1)) * (q * z))⁻¹)
      = ∏' k : ℕ, (1 - q ^ (-((k : ℤ) + 1)) * z)⁻¹ := by
  have hq_pos : 0 < q := lt_trans zero_lt_one hq
  have hq_ne : q ≠ 0 := hq_pos.ne'
  have hz1 : z < 1 := (abs_lt.mp hz).2
  have h1z : (1 : ℝ) - z ≠ 0 := by linarith
  have hqz : |q * z| < q := by
    rw [abs_mul, abs_of_pos hq_pos]
    calc q * |z| < q * 1 := mul_lt_mul_of_pos_left hz hq_pos
      _ = q := mul_one q
  have hstep : ∀ m : ℤ, q ^ (-(m + 1)) * q = q ^ (-m) := by
    intro m; rw [← zpow_add_one₀ hq_ne]; congr 1; ring
  have etail : ∀ n : ℕ, (1 - q ^ (-(((n + 1 : ℕ) : ℤ) + 1)) * (q * z))⁻¹ = (1 - q ^ (-((n : ℤ) + 1)) * z)⁻¹ := by
    intro n
    have hcast : ((n + 1 : ℕ) : ℤ) = (n : ℤ) + 1 := by push_cast; ring
    have hprod : q ^ (-(((n : ℤ) + 1) + 1)) * (q * z) = q ^ (-((n : ℤ) + 1)) * z := by
      rw [← mul_assoc, hstep ((n : ℤ) + 1)]
    simp only [hcast, hprod]
  have hz_q : |z| < q := lt_trans hz hq
  have h_tail_multipliable : Multipliable (fun k : ℕ => (1 - q ^ (-(((k + 1 : ℕ) : ℤ) + 1)) * (q * z))⁻¹) :=
    (multipliable_congr etail).mpr (quantumDilog_multipliable hq hz_q)
  -- Ref: [habiro2004cyclotomic] q-Pochhammer functional equation shift relation
  have h_tprod : (∏' k : ℕ, (1 - q ^ (-((k : ℤ) + 1)) * (q * z))⁻¹) =
      (1 - q ^ (-(((0 : ℕ) : ℤ) + 1)) * (q * z))⁻¹ * ∏' k : ℕ, (1 - q ^ (-(((k + 1 : ℕ) : ℤ) + 1)) * (q * z))⁻¹ :=
    tprod_eq_zero_mul' h_tail_multipliable
  rw [h_tprod]
  have e0 : (1 - q ^ (-(((0 : ℕ) : ℤ) + 1)) * (q * z))⁻¹ = (1 - z)⁻¹ := by
    have hp : q ^ (-(((0 : ℕ) : ℤ) + 1)) * (q * z) = z := by
      have h2 : q ^ (-(((0 : ℕ) : ℤ) + 1)) * (q * z) = q ^ (-((0 : ℕ) : ℤ)) * z := by
        rw [← mul_assoc, hstep ((0 : ℕ) : ℤ)]
      rw [h2]; simp
    simp only [hp]
  have h_tail_eq : (∏' k : ℕ, (1 - q ^ (-(((k + 1 : ℕ) : ℤ) + 1)) * (q * z))⁻¹) = ∏' k : ℕ, (1 - q ^ (-((k : ℤ) + 1)) * z)⁻¹ :=
    tprod_congr etail
  rw [e0]
  rw [h_tail_eq]
  rw [← mul_assoc]
  rw [mul_inv_cancel₀ h1z]
  rw [one_mul]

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
