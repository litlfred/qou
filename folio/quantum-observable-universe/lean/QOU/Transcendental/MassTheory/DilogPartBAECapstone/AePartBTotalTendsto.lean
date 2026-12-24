import QOU.Transcendental.MassTheory.DilogPartBAECapstone.AeWp1SumTendsto

/-!
# `DilogPartBAECapstone`, step 4 of 5: `ae_partB_total_tendsto`

Split from `QOU.Transcendental.MassTheory.DilogPartBAECapstone` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBAECapstone.lean`.

Archimedean step: T2 ae_partB_total_tendsto
-/

set_option autoImplicit false
namespace QOU.Archimedean
open _root_.DilogPartBBoundarySeed _root_.DilogPartAConvergence _root_.DilogPartBBranchPointSum _root_.DilogReflection _root_.DilogPartBWP1Capstone

open Filter Topology MeasureTheory _root_.QPochhammer intervalIntegral

/-- **Unconditional A.E. Part-B Total Convergence (`Li₂(x) - π² / 3`, Brick 4b of `qou-zuuz`):**
For Lebesgue-a.e. `x ∈ (0, 1)`, along `q_m = 1 + 1/(m+1)` with **zero Diophantine or ordering
assumptions**, the full Part-B difference converges to `Li₂(x) - π² / 3`. -/
theorem ae_partB_total_tendsto :
    ∀ᵐ x ∂volume, x ∈ Set.Ioo (0 : ℝ) 1 →
      Tendsto (fun m : ℕ =>
        (qSeqBC m - 1) *
          ∑ k ∈ Finset.range (Nat.floor (brS x (qSeqBC m))), Real.log (1 - x * qSeqBC m ^ k) -
        (1 - (qSeqBC m)⁻¹) * ∑' j : ℕ, (-Real.log (1 - (qSeqBC m)⁻¹ ^ (j + 1))))
        atTop (𝓝 (LiTwo x - Real.pi ^ 2 / 3)) := by
  have hwp2 := tendsto_wp2_tail_of_q (Filter.Eventually.of_forall one_lt_qSeqBC) tendsto_qSeqBC_one
  filter_upwards [ae_wp1_sum_tendsto] with x hwp1 hxmem
  have hsub := (hwp1 hxmem).sub hwp2
  have harith : LiTwo x - Real.pi ^ 2 / 6 - Real.pi ^ 2 / 6 = LiTwo x - Real.pi ^ 2 / 3 := by ring
  rwa [harith] at hsub

end QOU.Archimedean
