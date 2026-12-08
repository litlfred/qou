import QOU.Transcendental.MathlibExt.DilogPartBBranchPointSum.ErrorUpEq

/-!
# Part B of `conj:dilogarithm-archimedean-limit` — the positive-factor branch-point sum (V3)

The `W-P1` half of the Part-B cusp cancellation: for the substrate side `q > 1`,
the positive factors `k ≤ k*` (`k* = log_q(1/x)`, `x qᵏ < 1`) give a geometric
Riemann sum running **up to the branch point** `x u = 1`, converging to
`Li₂(x) − π²/6`.

This file builds the target-integral bricks. The genuine analytic core — the
improper limit at the branch point and the variable-term (`k* = ⌊log_q(1/x)⌋`)
Riemann sum — is scoped in bean `qou-jplv` and not yet discharged here.

* `integral_Icc_eq_LiTwo_sub` — **V3 brick 1**, the *interior* target integral
  `∫_x^c −log(1−t)/t = Li₂(c) − Li₂(x)` for `0 < x ≤ c < 1`, straight from the
  dilog derivative `hasDerivAt_LiTwo` + FTC (both endpoints in `(0,1)`, so the
  integrand is continuous — no branch-point/`t=0` singularity).

-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit
-- Ref: [faddeev1994] https://doi.org/10.1142/S0217732394002793

The earlier steps of this file are a chain of modules under `DilogPartBBranchPointSum/`, one
archimedean step each (issue #12834).

Archimedean step: T3 wp1_riemann_bound
-/

namespace DilogPartBBranchPointSum
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.QPochhammer intervalIntegral MeasureTheory Filter Topology

/-- **V3 assembly — the W-P1 Riemann bound.**  For `1 < q` and `x·qⁿ < 1`, the
    positive-factor rescaled log-sum `(1−q)·Σ_{k<n} log(1−xqᵏ)` approximates the
    dilog difference `Li₂(xqⁿ) − Li₂(x)` from below, with error bounded by the
    explicit boundary decomposition:

    `0 ≤ (Li₂(xqⁿ) − Li₂(x)) − (1−q)Σ log(1−xqᵏ)`
    `  ≤ (q−1)·(−log(1−xqⁿ)) − (q−1)·qⁿ·(−log(1−x))`.

    Assembles the telescoping bound (`riemann_error_bound_up`), the change of
    variables (`integral_one_to_c_eq_LiTwo_sub`), the log-sum identity
    (`partialSum_up_eq`) and the error decomposition (`error_up_eq`).  As
    `q → 1⁺` with `xqⁿ → 1⁻`, `Li₂(xqⁿ) → π²/6` (brick 2's Abel limit), so W-P1
    converges to `Li₂(x) − π²/6` **iff** the boundary term `(q−1)·log(1−xqⁿ) → 0`
    — the single remaining scalar limit (controlled by the Faddeev scaling). -/
theorem wp1_riemann_bound {x q : ℝ} (hx0 : 0 < x) (hq1 : 1 < q) (n : ℕ)
    (hqn : x * q ^ n < 1) :
    0 ≤ (LiTwo (x * q ^ n) - LiTwo x)
          - (1 - q) * ∑ k ∈ Finset.range n, Real.log (1 - x * q ^ k)
      ∧ (LiTwo (x * q ^ n) - LiTwo x)
          - (1 - q) * ∑ k ∈ Finset.range n, Real.log (1 - x * q ^ k)
        ≤ (q - 1) * (-Real.log (1 - x * q ^ n))
          - (q - 1) * q ^ n * (-Real.log (1 - x * 1)) := by
  have hq0 : 0 < q := by linarith
  obtain ⟨hlo, hhi⟩ := riemann_error_bound_up hx0 hq1 n hqn
  rw [integral_one_to_c_eq_LiTwo_sub hx0 (one_le_pow₀ hq1.le) hqn,
    partialSum_up_eq hq0 n] at hlo hhi
  rw [error_up_eq n (ne_of_gt (pow_pos hq0 n))] at hhi
  exact ⟨hlo, hhi⟩

end DilogPartBBranchPointSum
