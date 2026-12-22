import QOU.Transcendental.BraidKnotOctonion.PLPush.EqPullTime
import Mathlib.Analysis.Convex.Gauge
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue

/-!
# `PLPush`, step 8 of 23: `pullTime_dist_le`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 pullTime_dist_le
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {S : Set E}

section Body2

variable (hc : Convex ℝ S) (h0 : S ∈ nhds (0 : E))
include hc h0


/-- **The pull time is Lipschitz** near any `w` with `gauge S w < 1`. -/
lemma pullTime_dist_le {C : ℝ} (hC0 : 0 ≤ C) (hC : ∀ x, gauge S x ≤ C * ‖x‖) (w w' y y' : E) :
    (1 - gauge S w) * |pullTime S w y - pullTime S w' y'| ≤ C * (‖y - y'‖ + ‖w - w'‖) := by
  obtain ⟨-, hτ⟩ := pullTime_spec hc h0 w y
  obtain ⟨⟨h0', h1'⟩, hτ'⟩ := pullTime_spec hc h0 w' y'
  set τ := pullTime S w y
  set τ' := pullTime S w' y'
  have hlip := abs_pushCoef_sub_le hc h0 hC (y - τ' • w) (y' - τ' • w')
  have hn : ‖(y - τ' • w) - (y' - τ' • w')‖ ≤ ‖y - y'‖ + ‖w - w'‖ := by
    have : (y - τ' • w) - (y' - τ' • w') = (y - y') - τ' • (w - w') := by
      rw [smul_sub]; abel
    rw [this]
    refine (norm_sub_le _ _).trans (add_le_add_left ?_ _)
    rw [norm_smul, Real.norm_of_nonneg h0']
    exact mul_le_of_le_one_left (norm_nonneg _) h1'
  have hbound : |τ' - pushCoef S (y - τ' • w)| ≤ C * (‖y - y'‖ + ‖w - w'‖) := by
    have : τ' - pushCoef S (y - τ' • w) = pushCoef S (y' - τ' • w') - pushCoef S (y - τ' • w) := by
      rw [← hτ']
    rw [this, abs_sub_comm]
    exact hlip.trans (mul_le_mul_of_nonneg_left hn hC0)
  rcases le_total τ τ' with hle | hle
  · have := root_fun_mono hc h0 y w hle
    rw [← hτ, sub_self, sub_zero] at this
    rw [abs_sub_comm, abs_of_nonneg (sub_nonneg.mpr hle)]
    exact this.trans ((le_abs_self _).trans hbound)
  · have := root_fun_mono hc h0 y w hle
    rw [← hτ, sub_self, zero_sub] at this
    rw [abs_of_nonneg (sub_nonneg.mpr hle)]
    have h2 := neg_abs_le (τ' - pushCoef S (y - τ' • w))
    linarith


end Body2
end QOU.MathlibExt.PL
