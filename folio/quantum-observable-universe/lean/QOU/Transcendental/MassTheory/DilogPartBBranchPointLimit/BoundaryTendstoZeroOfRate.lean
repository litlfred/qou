import QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit.ExistsNoResonanceBranchPointScaling

/-!
# `DilogPartBBranchPointLimit`, step 7 of 14: `boundary_tendsto_zero_of_rate`

Split from `QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBBranchPointLimit.lean`.

Archimedean step: T2 boundary_tendsto_zero_of_rate
-/

namespace QOU.Archimedean
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.DilogPartBBranchPointSum
open Filter Topology _root_.QPochhammer

/-- **Sharp general form — vanishing at any controllable rate.**  The boundary term
    `(q−1)·log(1−xqⁿ) → 0` whenever the branch-point gap is bounded below by a
    positive `g_j` whose own width-scaled log vanishes, `(q−1)·log(g_j) → 0`.  This is
    the exact envelope of the no-resonance analysis: the term dies precisely when the
    gap does not shrink faster than a rate the width `q−1` can absorb.
    `boundary_tendsto_zero_of_bounded` (`g ≡ 1−ρ`), `_of_noResonance` (`g = c(q−1)`),
    and `_of_powerBound` (`g = c(q−1)^K`) are the constant / linear / polynomial
    special cases. -/
theorem boundary_tendsto_zero_of_rate {x : ℝ} (hx0 : 0 < x)
    {q : ℕ → ℝ} {n : ℕ → ℕ} {g : ℕ → ℝ} (hq1 : ∀ j, 1 < q j)
    (hbelow : ∀ j, x * (q j) ^ (n j) < 1)
    (hg_pos : ∀ j, 0 < g j) (hg_le : ∀ j, g j ≤ 1 - x * (q j) ^ (n j))
    (hrate : Tendsto (fun j => (q j - 1) * Real.log (g j)) atTop (𝓝 0)) :
    Tendsto (fun j => (q j - 1) * Real.log (1 - x * (q j) ^ (n j))) atTop (𝓝 0) := by
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le hrate tendsto_const_nhds
    (fun j => ?_) (fun j => ?_)
  · have hqj0 : 0 ≤ q j - 1 := by linarith [hq1 j]
    exact mul_le_mul_of_nonneg_left (Real.log_le_log (hg_pos j) (hg_le j)) hqj0
  · have hqpos : 0 < q j := by linarith [hq1 j]
    have hxqn0 : 0 < x * (q j) ^ (n j) := mul_pos hx0 (pow_pos hqpos _)
    have hlognonpos : Real.log (1 - x * (q j) ^ (n j)) ≤ 0 :=
      Real.log_nonpos (by linarith [hbelow j]) (by linarith)
    exact mul_nonpos_iff.mpr (Or.inl ⟨by linarith [hq1 j], hlognonpos⟩)

end QOU.Archimedean
