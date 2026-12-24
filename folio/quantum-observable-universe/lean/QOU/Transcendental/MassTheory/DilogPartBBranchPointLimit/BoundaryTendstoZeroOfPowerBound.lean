import QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit.BoundaryTendstoZeroOfRate

/-!
# `DilogPartBBranchPointLimit`, step 8 of 14: `boundary_tendsto_zero_of_powerBound`

Split from `QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBBranchPointLimit.lean`.

Archimedean step: T2 boundary_tendsto_zero_of_powerBound
-/

namespace QOU.Archimedean
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.DilogPartBBranchPointSum
open Filter Topology _root_.QPochhammer

/-- **Polynomial no-resonance — the badly-approximable regime.**  If the branch-point
    gap is bounded below by a fixed power of the cell width, `c·(q−1)^K ≤ 1−xqⁿ`, the
    boundary term still vanishes.  This is what a **Diophantine (badly-approximable)
    `x`** supplies: for `q_j = e^{1/j}` the maximal-cell gap is
    `≈ {j·log(1/x)}·(q_j−1)`, and bounded continued-fraction partial quotients give the
    three-distance lower bound `{j·log(1/x)} ≥ c/j ≈ c(q_j−1)`, i.e. a *quadratic*
    bound `K = 2`.  The `K = 1` case is `boundary_tendsto_zero_of_noResonance`.  Proof
    via `t·log t → 0`, feeding `boundary_tendsto_zero_of_rate`.  (The Diophantine fact
    "badly-approximable ⇒ quadratic gap" is the genuine number-theoretic input and is
    the remaining open piece; here it is the explicit hypothesis `hlb`.) -/
theorem boundary_tendsto_zero_of_powerBound {x c : ℝ} (hx0 : 0 < x) (hc : 0 < c) (K : ℕ)
    {q : ℕ → ℝ} {n : ℕ → ℕ} (hq1 : ∀ j, 1 < q j)
    (hqlim : Tendsto q atTop (𝓝 1)) (hbelow : ∀ j, x * (q j) ^ (n j) < 1)
    (hlb : ∀ j, c * (q j - 1) ^ K ≤ 1 - x * (q j) ^ (n j)) :
    Tendsto (fun j => (q j - 1) * Real.log (1 - x * (q j) ^ (n j))) atTop (𝓝 0) := by
  have hbase : Tendsto (fun u : ℝ => Real.log u * u) (𝓝[>] (0 : ℝ)) (𝓝 0) := by
    have h0 := tendsto_log_mul_rpow_nhdsGT_zero (r := 1) one_pos
    refine h0.congr' (Filter.Eventually.of_forall (fun u => ?_)); rw [Real.rpow_one]
  have hq1sub : Tendsto (fun j => q j - 1) atTop (𝓝 0) := by simpa using hqlim.sub_const 1
  have hsGT : Tendsto (fun j => q j - 1) atTop (𝓝[>] (0 : ℝ)) := by
    refine tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _ hq1sub ?_
    exact Filter.Eventually.of_forall (fun j => by simp only [Set.mem_Ioi]; linarith [hq1 j])
  have hslog : Tendsto (fun j => Real.log (q j - 1) * (q j - 1)) atTop (𝓝 0) := hbase.comp hsGT
  refine boundary_tendsto_zero_of_rate hx0 hq1 hbelow (g := fun j => c * (q j - 1) ^ K)
    (fun j => mul_pos hc (pow_pos (by linarith [hq1 j]) K)) hlb ?_
  have hlim : Tendsto
      (fun j => (q j - 1) * Real.log c + (K : ℝ) * (Real.log (q j - 1) * (q j - 1)))
      atTop (𝓝 0) := by
    have h1 := hq1sub.mul_const (Real.log c)
    have h2 := hslog.const_mul (K : ℝ)
    simpa using h1.add h2
  refine hlim.congr (fun j => ?_)
  have hqp : 0 < q j - 1 := by linarith [hq1 j]
  rw [Real.log_mul hc.ne' (pow_ne_zero K hqp.ne'), Real.log_pow]
  ring

end QOU.Archimedean
