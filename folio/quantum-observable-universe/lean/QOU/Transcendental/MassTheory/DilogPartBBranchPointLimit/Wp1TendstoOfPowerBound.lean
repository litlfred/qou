import QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit.BoundaryTendstoZeroOfPowerBound

/-!
# `DilogPartBBranchPointLimit`, step 9 of 14: `wp1_tendsto_of_powerBound`

Split from `QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBBranchPointLimit.lean`.

Archimedean step: T2 wp1_tendsto_of_powerBound
-/

namespace QOU.Archimedean
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.DilogPartBBranchPointSum
open Filter Topology _root_.QPochhammer

/-- **W-P1 branch-point limit for a Diophantine `x` (polynomial no-resonance).**  As
    `wp1_tendsto_of_noResonance` but with the gap bounded below by any fixed power
    `c·(q−1)^K ≤ 1−xqⁿ` — the regime a badly-approximable `x` provides (`K = 2`).  The
    upper bound forces `xqⁿ → 1⁻` (Abel); the polynomial lower bound kills the boundary
    error.  W-P1 `→ π²/6 − Li₂(x)`. -/
theorem wp1_tendsto_of_powerBound {x c : ℝ} (hx0 : 0 < x) (hc : 0 < c) (K : ℕ)
    {q : ℕ → ℝ} {n : ℕ → ℕ} (hq1 : ∀ j, 1 < q j)
    (hqlim : Tendsto q atTop (𝓝 1)) (hbelow : ∀ j, x * (q j) ^ (n j) < 1)
    (hub : ∀ j, 1 - x * (q j) ^ (n j) ≤ (q j - 1) / q j)
    (hlb : ∀ j, c * (q j - 1) ^ K ≤ 1 - x * (q j) ^ (n j)) :
    Tendsto (fun j => (1 - q j) * ∑ k ∈ Finset.range (n j), Real.log (1 - x * (q j) ^ k))
      atTop (𝓝 (Real.pi ^ 2 / 6 - LiTwo x)) := by
  have hqq : Tendsto (fun j => (q j - 1) / q j) atTop (𝓝 0) := by
    have hn : Tendsto (fun j => q j - 1) atTop (𝓝 0) := by simpa using hqlim.sub_const 1
    have h := hn.div hqlim (by norm_num : (1 : ℝ) ≠ 0)
    rw [zero_div] at h
    exact h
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
    (boundary_tendsto_zero_of_powerBound hx0 hc K hq1 hqlim hbelow hlb)

end QOU.Archimedean
