import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Complex.Liouville
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Calculus.DSlope
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding.AnnulusDivisorSumEqZero

/-!
# `MultiplicativeEllipticLiouville`, step 1 of 8: `exists_zpow_mem_closedAnnulus`

Split from `QOU.Transcendental.MathlibExt.MultiplicativeEllipticLiouville` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_zpow_mem_closedAnnulus
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open ArgumentPrincipleAnnulus
open EllipticAnnulusWinding
namespace MultiplicativeEllipticLiouville

/-- Every nonzero `z : ℂ` scales by an integer power of `p` (`1 < ‖p‖`) into the closed
fundamental annulus `closedAnnulus 1 ‖p‖`. -/
theorem exists_zpow_mem_closedAnnulus {p : ℂ} (hp : 1 < ‖p‖) {z : ℂ} (hz : z ≠ 0) :
    ∃ k : ℤ, p ^ (-k) * z ∈ closedAnnulus 1 ‖p‖ := by
  obtain ⟨k, hk1, hk2⟩ := exists_mem_Ico_zpow (norm_pos_iff.mpr hz) hp
  have hp0 : 0 < ‖p‖ := lt_trans zero_lt_one hp
  have hpk : 0 < ‖p‖ ^ k := zpow_pos hp0 k
  refine ⟨k, mem_closedAnnulus.mpr ⟨?_, ?_⟩⟩
  · rw [norm_mul, norm_zpow, zpow_neg, inv_mul_eq_div, one_le_div hpk]
    exact hk1
  · rw [norm_mul, norm_zpow, zpow_neg, inv_mul_eq_div, div_le_iff₀ hpk]
    rw [zpow_add_one₀ hp0.ne', mul_comm] at hk2
    exact hk2.le
end MultiplicativeEllipticLiouville
