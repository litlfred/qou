import QOU.Transcendental.MassTheory.DilogPartBAECapstone.TendstoBranchEndpointNhdsLTOne

/-!
# `DilogPartBAECapstone`, step 3 of 5: `ae_wp1_sum_tendsto`

Split from `QOU.Transcendental.MassTheory.DilogPartBAECapstone` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBAECapstone.lean`.

Archimedean step: T2 ae_wp1_sum_tendsto
-/

set_option autoImplicit false
namespace QOU.Archimedean
open _root_.DilogPartBBoundarySeed _root_.DilogPartAConvergence _root_.DilogPartBBranchPointSum _root_.DilogReflection _root_.DilogPartBWP1Capstone

open Filter Topology MeasureTheory _root_.QPochhammer intervalIntegral

/-- **Unconditional A.E. W-P1 Convergence (`Li₂(x) - π² / 6`, Brick 4a of `qou-zuuz`):**
For Lebesgue-a.e. `x ∈ (0, 1)`, along the canonical Faddeev schedule `q_m = 1 + 1/(m+1)`,
`(q_m - 1) ∑_{k < ⌊s_m(x)⌋} log(1 - x q_m^k) → Li₂(x) - π² / 6`. -/
theorem ae_wp1_sum_tendsto :
    ∀ᵐ x ∂volume, x ∈ Set.Ioo (0 : ℝ) 1 →
      Tendsto (fun m : ℕ =>
        (qSeqBC m - 1) *
          ∑ k ∈ Finset.range (Nat.floor (brS x (qSeqBC m))), Real.log (1 - x * qSeqBC m ^ k))
        atTop (𝓝 (LiTwo x - Real.pi ^ 2 / 6)) := by
  filter_upwards [ae_eventually_notMem tsum_volume_resWindow_ne_top] with x hx hxmem
  have hev : ∀ᶠ m in atTop,
      epsBC m ≤ brS x (qSeqBC m) - (Nat.floor (brS x (qSeqBC m)) : ℝ) := by
    filter_upwards [hx] with m hm
    by_contra hlt
    push_neg at hlt
    exact hm ⟨hxmem, hlt⟩
  exact tendsto_wp1_sum_of_bdry_tendsto_zero hxmem.1
    (Filter.Eventually.of_forall one_lt_qSeqBC)
    (bdry_tendsto_of_eventually_no_resonance hxmem.1 hev)
    (tendsto_branch_endpoint_nhdsLT_one hxmem hev)
    tendsto_qSeqBC_one

end QOU.Archimedean
