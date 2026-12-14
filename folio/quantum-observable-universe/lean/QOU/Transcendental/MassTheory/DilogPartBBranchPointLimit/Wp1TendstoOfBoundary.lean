import QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit.Wp1BulkTermTendstoZero

/-!
# `DilogPartBBranchPointLimit`, step 2 of 14: `wp1_tendsto_of_boundary`

Split from `QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBBranchPointLimit.lean`.

Archimedean step: T2 wp1_tendsto_of_boundary
-/

namespace QOU.Archimedean
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.DilogPartBBranchPointSum
open Filter Topology _root_.QPochhammer

/-- **W-P1 branch-point limit — conditional on the boundary term vanishing.**
    Along any scaling `(q_j, n_j)` with `q_j → 1⁺`, `x q_j^{n_j} < 1`, and
    `x q_j^{n_j} → 1⁻` (branch point), the positive-factor rescaled log-sum
    converges to `π²/6 − Li₂(x)` **provided** the single scalar boundary term
    `(q_j − 1)·log(1 − x q_j^{n_j}) → 0`.  The proof squeezes the
    `wp1_riemann_bound` error to `0`; the boundary hypothesis is the only
    non-derived input (the open Faddeev/Diophantine limit), threaded explicitly. -/
theorem wp1_tendsto_of_boundary {x : ℝ} (hx0 : 0 < x)
    {q : ℕ → ℝ} {n : ℕ → ℕ} (hq1 : ∀ j, 1 < q j)
    (hqlim : Tendsto q atTop (𝓝 1)) (hbelow : ∀ j, x * (q j) ^ (n j) < 1)
    (habel : Tendsto (fun j => x * (q j) ^ (n j)) atTop (𝓝[<] (1 : ℝ)))
    (hbdry : Tendsto (fun j => (q j - 1) * Real.log (1 - x * (q j) ^ (n j))) atTop (𝓝 0)) :
    Tendsto (fun j => (1 - q j) * ∑ k ∈ Finset.range (n j), Real.log (1 - x * (q j) ^ k))
      atTop (𝓝 (Real.pi ^ 2 / 6 - LiTwo x)) := by
  -- the dilog difference tends to π²/6 − Li₂(x) via Abel
  have hD : Tendsto (fun j => LiTwo (x * (q j) ^ (n j)) - LiTwo x) atTop
      (𝓝 (Real.pi ^ 2 / 6 - LiTwo x)) := by
    have hcomp : Tendsto (fun j => LiTwo (x * (q j) ^ (n j))) atTop (𝓝 (Real.pi ^ 2 / 6)) :=
      tendsto_LiTwo_nhdsWithin_lt_one.comp habel
    simpa using hcomp.sub_const (LiTwo x)
  -- the boundary error term tends to 0
  have ht1 : Tendsto (fun j => (q j - 1) * (-Real.log (1 - x * (q j) ^ (n j)))) atTop (𝓝 0) := by
    have := hbdry.neg
    simpa [mul_neg] using this
  -- the bulk error term tends to 0
  have ht2 := wp1_bulkTerm_tendsto_zero hx0 hq1 hqlim hbelow
  -- the whole majorant E tends to 0
  have hE : Tendsto (fun j => (q j - 1) * (-Real.log (1 - x * (q j) ^ (n j)))
      - (q j - 1) * (q j) ^ (n j) * (-Real.log (1 - x * 1))) atTop (𝓝 0) := by
    simpa using ht1.sub ht2
  -- squeeze the wp1 error to 0
  have herr : Tendsto (fun j => (LiTwo (x * (q j) ^ (n j)) - LiTwo x)
      - (1 - q j) * ∑ k ∈ Finset.range (n j), Real.log (1 - x * (q j) ^ k)) atTop (𝓝 0) := by
    refine squeeze_zero (fun j => ?_) (fun j => ?_) hE
    · exact (wp1_riemann_bound hx0 (hq1 j) (n j) (hbelow j)).1
    · exact (wp1_riemann_bound hx0 (hq1 j) (n j) (hbelow j)).2
  -- S = D − err, so S → (π²/6 − Li₂ x) − 0
  have key : Tendsto (fun j => (LiTwo (x * (q j) ^ (n j)) - LiTwo x)
      - ((LiTwo (x * (q j) ^ (n j)) - LiTwo x)
        - (1 - q j) * ∑ k ∈ Finset.range (n j), Real.log (1 - x * (q j) ^ k)))
      atTop (𝓝 (Real.pi ^ 2 / 6 - LiTwo x)) := by
    simpa using hD.sub herr
  exact key.congr (fun j => by ring)

end QOU.Archimedean
