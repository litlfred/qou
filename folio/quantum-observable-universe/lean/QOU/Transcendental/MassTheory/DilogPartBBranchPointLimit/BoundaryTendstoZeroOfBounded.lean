import QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit.Wp1TendstoOfBoundary

/-!
# `DilogPartBBranchPointLimit`, step 3 of 14: `boundary_tendsto_zero_of_bounded`

Split from `QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBBranchPointLimit.lean`.

Archimedean step: T2 boundary_tendsto_zero_of_bounded
-/

namespace QOU.Archimedean
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.DilogPartBBranchPointSum
open Filter Topology _root_.QPochhammer

/-- **Bulk sub-case — the boundary hypothesis holds for free away from the branch
    point.**  If the scaling stays bounded below the branch point (`x qⁿ ≤ ρ < 1`),
    then `1 − x qⁿ ≥ 1 − ρ > 0`, so `log(1 − x qⁿ)` is bounded and the boundary
    term `(q − 1)·log(1 − x qⁿ) → 0` unconditionally as `q → 1⁺`.  This discharges
    the `hbdry` hypothesis of `wp1_tendsto_of_boundary` in the tame regime,
    witnessing that the hypothesis is non-vacuous. -/
theorem boundary_tendsto_zero_of_bounded {x ρ : ℝ} (hx0 : 0 < x)
    {q : ℕ → ℝ} {n : ℕ → ℕ} (hq1 : ∀ j, 1 < q j)
    (hqlim : Tendsto q atTop (𝓝 1)) (hρ : ρ < 1)
    (hbound : ∀ j, x * (q j) ^ (n j) ≤ ρ) :
    Tendsto (fun j => (q j - 1) * Real.log (1 - x * (q j) ^ (n j))) atTop (𝓝 0) := by
  have hq1sub : Tendsto (fun j => q j - 1) atTop (𝓝 0) := by
    simpa using hqlim.sub_const 1
  have hg : Tendsto (fun j => (q j - 1) * (-Real.log (1 - ρ))) atTop (𝓝 0) := by
    simpa using hq1sub.mul_const (-Real.log (1 - ρ))
  refine squeeze_zero_norm (fun j => ?_) hg
  have hqj0 : 0 ≤ q j - 1 := by linarith [hq1 j]
  have hqpos : 0 < q j := by linarith [hq1 j]
  have hqn0 : 0 < (q j) ^ (n j) := pow_pos hqpos _
  have hxqn0 : 0 < x * (q j) ^ (n j) := mul_pos hx0 hqn0
  have hxqnρ : x * (q j) ^ (n j) ≤ ρ := hbound j
  have h1ρ : (0 : ℝ) < 1 - ρ := by linarith
  have h1qn : (0 : ℝ) < 1 - x * (q j) ^ (n j) := by linarith
  have h1qnle : (1 : ℝ) - x * (q j) ^ (n j) ≤ 1 := by linarith
  have h1ρle : (1 : ℝ) - ρ ≤ 1 - x * (q j) ^ (n j) := by linarith
  -- log is nonpositive on (0,1]; bounded below by log(1−ρ)
  have hlognonpos : Real.log (1 - x * (q j) ^ (n j)) ≤ 0 :=
    Real.log_nonpos (by linarith) h1qnle
  have hloglb : Real.log (1 - ρ) ≤ Real.log (1 - x * (q j) ^ (n j)) :=
    Real.log_le_log h1ρ h1ρle
  have hlogbnd : |Real.log (1 - x * (q j) ^ (n j))| ≤ -Real.log (1 - ρ) := by
    rw [abs_of_nonpos hlognonpos]; linarith
  have hneglog0 : (0 : ℝ) ≤ -Real.log (1 - ρ) := by
    have := Real.log_nonpos (by linarith) (by linarith : (1 : ℝ) - ρ ≤ 1)
    linarith
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg hqj0]
  gcongr

end QOU.Archimedean
