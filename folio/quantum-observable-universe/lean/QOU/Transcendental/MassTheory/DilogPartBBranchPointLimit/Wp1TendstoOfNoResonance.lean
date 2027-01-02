import QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit.BoundaryTendstoZeroOfNoResonance

/-!
# `DilogPartBBranchPointLimit`, step 5 of 14: `wp1_tendsto_of_noResonance`

Split from `QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBBranchPointLimit.lean`.

Archimedean step: T2 wp1_tendsto_of_noResonance
-/

namespace QOU.Archimedean
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.DilogPartBBranchPointSum
open Filter Topology _root_.QPochhammer

/-- **W-P1 branch-point limit under no resonance.**  Combining the two branch-point
    controls — the automatic upper bound `1 − xqⁿ ≤ (q−1)/q` (the branch-point cell
    `n = ⌊log_q(1/x)⌋`) and the no-resonance lower bound `c·(q−1) ≤ 1 − xqⁿ` — the
    positive-factor rescaled log-sum converges to `π²/6 − Li₂(x)`.  The upper bound
    forces `x qⁿ → 1⁻` (branch point, so `Li₂(xqⁿ) → π²/6` by Abel); the lower bound
    kills the boundary error (`boundary_tendsto_zero_of_noResonance`).  No opaque
    hypothesis remains — only the geometric no-resonance bound, which *is* the open
    Diophantine input, now stated as a checkable inequality rather than an assumed
    limit. -/
theorem wp1_tendsto_of_noResonance {x c : ℝ} (hx0 : 0 < x) (hc : 0 < c)
    {q : ℕ → ℝ} {n : ℕ → ℕ} (hq1 : ∀ j, 1 < q j)
    (hqlim : Tendsto q atTop (𝓝 1)) (hbelow : ∀ j, x * (q j) ^ (n j) < 1)
    (hub : ∀ j, 1 - x * (q j) ^ (n j) ≤ (q j - 1) / q j)
    (hlb : ∀ j, c * (q j - 1) ≤ 1 - x * (q j) ^ (n j)) :
    Tendsto (fun j => (1 - q j) * ∑ k ∈ Finset.range (n j), Real.log (1 - x * (q j) ^ k))
      atTop (𝓝 (Real.pi ^ 2 / 6 - LiTwo x)) := by
  -- `(q−1)/q → 0`
  have hqq : Tendsto (fun j => (q j - 1) / q j) atTop (𝓝 0) := by
    have hn : Tendsto (fun j => q j - 1) atTop (𝓝 0) := by simpa using hqlim.sub_const 1
    have h := hn.div hqlim (by norm_num : (1 : ℝ) ≠ 0)
    rwa [zero_div] at h
  -- `1 − xqⁿ → 0` (squeezed by the branch-point upper bound), so `xqⁿ → 1`
  have h1sub : Tendsto (fun j => 1 - x * (q j) ^ (n j)) atTop (𝓝 0) :=
    squeeze_zero (fun j => by linarith [hbelow j]) (fun j => hub j) hqq
  have hxqn : Tendsto (fun j => x * (q j) ^ (n j)) atTop (𝓝 1) := by
    have h := (tendsto_const_nhds (x := (1 : ℝ))).sub h1sub
    simp only [sub_zero] at h
    exact h.congr (fun j => by ring)
  have habel : Tendsto (fun j => x * (q j) ^ (n j)) atTop (𝓝[<] (1 : ℝ)) := by
    refine tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _ hxqn ?_
    exact Filter.Eventually.of_forall (fun j => by simp only [Set.mem_Iio]; exact hbelow j)
  exact wp1_tendsto_of_boundary hx0 hq1 hqlim hbelow habel
    (boundary_tendsto_zero_of_noResonance hx0 hc hq1 hqlim hbelow hlb)

end QOU.Archimedean
