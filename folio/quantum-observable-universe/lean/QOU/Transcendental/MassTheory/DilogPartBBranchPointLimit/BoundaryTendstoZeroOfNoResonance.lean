import QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit.BoundaryTendstoZeroOfBounded

/-!
# `DilogPartBBranchPointLimit`, step 4 of 14: `boundary_tendsto_zero_of_noResonance`

Split from `QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBBranchPointLimit.lean`.

Archimedean step: T2 boundary_tendsto_zero_of_noResonance
-/

namespace QOU.Archimedean
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.DilogPartBBranchPointSum
open Filter Topology _root_.QPochhammer

/-- **No-resonance boundary vanishing.**  The genuine branch-point regime.  If the
    scaling keeps the branch-point gap *comparable to the cell width* — a lower
    bound `c·(q−1) ≤ 1 − x qⁿ` for some fixed `c > 0` (the Faddeev / Diophantine
    no-resonance condition: the branch point does not fall super-exponentially
    close to a lattice node `qᵏ`) — then the boundary term `(q−1)·log(1−xqⁿ) → 0`
    unconditionally as `q → 1⁺`.  This is where the general limit *fails* without a
    hypothesis (bean qou-jplv): only the upper bound `1 − xqⁿ ≤ (q−1)/q` is
    automatic; this lemma supplies the missing lower bound and closes the term via
    the `t·log t → 0` squeeze `(q−1)·log(c(q−1)) ≤ (q−1)·log(1−xqⁿ) ≤ 0`. -/
theorem boundary_tendsto_zero_of_noResonance {x c : ℝ} (hx0 : 0 < x) (hc : 0 < c)
    {q : ℕ → ℝ} {n : ℕ → ℕ} (hq1 : ∀ j, 1 < q j)
    (hqlim : Tendsto q atTop (𝓝 1)) (hbelow : ∀ j, x * (q j) ^ (n j) < 1)
    (hlb : ∀ j, c * (q j - 1) ≤ 1 - x * (q j) ^ (n j)) :
    Tendsto (fun j => (q j - 1) * Real.log (1 - x * (q j) ^ (n j))) atTop (𝓝 0) := by
  -- `s log s → 0` as `s → 0⁺`
  have hbase : Tendsto (fun u : ℝ => Real.log u * u) (𝓝[>] (0 : ℝ)) (𝓝 0) := by
    have h0 := tendsto_log_mul_rpow_nhdsGT_zero (r := 1) one_pos
    refine h0.congr' (Filter.Eventually.of_forall (fun u => ?_))
    rw [Real.rpow_one]
  have hq1sub : Tendsto (fun j => q j - 1) atTop (𝓝 0) := by
    simpa using hqlim.sub_const 1
  -- `s_j = c·(q_j − 1) → 0⁺`
  have hsGT : Tendsto (fun j => c * (q j - 1)) atTop (𝓝[>] (0 : ℝ)) := by
    refine tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _ ?_ ?_
    · simpa using hq1sub.const_mul c
    · exact Filter.Eventually.of_forall
        (fun j => by simp only [Set.mem_Ioi]; exact mul_pos hc (by linarith [hq1 j]))
  have hslog : Tendsto (fun j => Real.log (c * (q j - 1)) * (c * (q j - 1))) atTop (𝓝 0) :=
    hbase.comp hsGT
  -- the lower squeeze function `g_lo j = (q_j − 1)·log(c(q_j − 1)) → 0`
  have hglo : Tendsto (fun j => (q j - 1) * Real.log (c * (q j - 1))) atTop (𝓝 0) := by
    have h := hslog.const_mul (1 / c)
    simp only [mul_zero] at h
    refine h.congr (fun j => ?_)
    rw [one_div, mul_comm (Real.log (c * (q j - 1))) (c * (q j - 1)), ← mul_assoc,
      inv_mul_cancel_left₀ hc.ne']
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le hglo tendsto_const_nhds
    (fun j => ?_) (fun j => ?_)
  · -- g_lo j ≤ term j : monotone log on `c(q−1) ≤ 1 − xqⁿ`, scaled by `q−1 ≥ 0`
    have hqj0 : 0 ≤ q j - 1 := by linarith [hq1 j]
    have hs0 : 0 < c * (q j - 1) := mul_pos hc (by linarith [hq1 j])
    exact mul_le_mul_of_nonneg_left (Real.log_le_log hs0 (hlb j)) hqj0
  · -- term j ≤ 0 : `q − 1 ≥ 0` and `log(1 − xqⁿ) ≤ 0`
    have hqpos : 0 < q j := by linarith [hq1 j]
    have hxqn0 : 0 < x * (q j) ^ (n j) := mul_pos hx0 (pow_pos hqpos _)
    have hlognonpos : Real.log (1 - x * (q j) ^ (n j)) ≤ 0 :=
      Real.log_nonpos (by linarith [hbelow j]) (by linarith)
    exact mul_nonpos_iff.mpr (Or.inl ⟨by linarith [hq1 j], hlognonpos⟩)

end QOU.Archimedean
