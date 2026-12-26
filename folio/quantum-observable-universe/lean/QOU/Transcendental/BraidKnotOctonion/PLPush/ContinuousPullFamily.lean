import QOU.Transcendental.BraidKnotOctonion.PLPush.ContinuousPushFamily
import Mathlib.Analysis.Convex.Gauge
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue

/-!
# `PLPush`, step 11 of 23: `continuous_pull_family`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 continuous_pull_family
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {S : Set E}

section Body2

variable (hc : Convex ℝ S) (h0 : S ∈ nhds (0 : E))
include hc h0


/-- **The pull time of the family `s ↦ s • v` is jointly continuous** on `[0, 1] × E`. -/
lemma continuous_pull_family {v : E} (hv : gauge S v < 1) :
    Continuous fun p : unitInterval × E => pullTime S ((p.1 : ℝ) • v) p.2 := by
  obtain ⟨C, hC0, hC⟩ := exists_gauge_le_norm h0
  have hκ : 0 < 1 - gauge S v := by linarith
  refine Metric.continuous_iff.mpr fun p ε hε => ?_
  set K := C * (1 + ‖v‖) + 1
  have hK : 0 < K := by positivity
  refine ⟨ε * (1 - gauge S v) / K, by positivity, fun p' hp' => ?_⟩
  rw [Prod.dist_eq] at hp'
  have hs : dist (p'.1 : ℝ) p.1 < ε * (1 - gauge S v) / K := by
    rw [← Subtype.dist_eq]; exact (le_max_left _ _).trans_lt hp'
  have hy : dist p'.2 p.2 < ε * (1 - gauge S v) / K := (le_max_right _ _).trans_lt hp'
  have hb := pullTime_dist_le hc h0 hC0 hC ((p.1 : ℝ) • v) ((p'.1 : ℝ) • v) p.2 p'.2
  have hgs : gauge S ((p.1 : ℝ) • v) ≤ gauge S v := by
    rw [gauge_smul_of_nonneg p.1.2.1, smul_eq_mul]
    exact mul_le_of_le_one_left (gauge_nonneg v) p.1.2.2
  have hnw : ‖(p.1 : ℝ) • v - (p'.1 : ℝ) • v‖ ≤ dist (p'.1 : ℝ) p.1 * ‖v‖ := by
    rw [← sub_smul, norm_smul, Real.norm_eq_abs, Real.dist_eq, abs_sub_comm]
  rw [Real.dist_eq, abs_sub_comm]
  have hd0 := dist_nonneg (x := (p'.1 : ℝ)) (y := p.1)
  have hy0 := dist_nonneg (x := p'.2) (y := p.2)
  rw [← dist_eq_norm, dist_comm] at hb
  have key : (1 - gauge S v) * |pullTime S ((p.1 : ℝ) • v) p.2 -
      pullTime S ((p'.1 : ℝ) • v) p'.2| < (1 - gauge S v) * ε := by
    have h1 : (1 - gauge S v) * |pullTime S ((p.1 : ℝ) • v) p.2 -
        pullTime S ((p'.1 : ℝ) • v) p'.2| ≤ C * (dist p'.2 p.2 + dist (p'.1 : ℝ) p.1 * ‖v‖) := by
      refine le_trans ?_ (hb.trans (mul_le_mul_of_nonneg_left (add_le_add_right hnw _) hC0))
      exact mul_le_mul_of_nonneg_right (by linarith) (abs_nonneg _)
    have hδ : C * (dist p'.2 p.2 + dist (p'.1 : ℝ) p.1 * ‖v‖) <
        (1 - gauge S v) * ε := by
      have : C * (dist p'.2 p.2 + dist (p'.1 : ℝ) p.1 * ‖v‖) ≤
          K * max (dist p'.2 p.2) (dist (p'.1 : ℝ) p.1) := by
        have hm1 := le_max_left (dist p'.2 p.2) (dist (p'.1 : ℝ) p.1)
        have hm2 := le_max_right (dist p'.2 p.2) (dist (p'.1 : ℝ) p.1)
        have hm0 : 0 ≤ max (dist p'.2 p.2) (dist (p'.1 : ℝ) p.1) := le_trans hy0 hm1
        simp only [K]
        nlinarith [norm_nonneg v, mul_nonneg hC0 (norm_nonneg v)]
      refine this.trans_lt ?_
      have hmax : max (dist p'.2 p.2) (dist (p'.1 : ℝ) p.1) < ε * (1 - gauge S v) / K :=
        max_lt hy hs
      calc K * max (dist p'.2 p.2) (dist (p'.1 : ℝ) p.1)
          < K * (ε * (1 - gauge S v) / K) := mul_lt_mul_of_pos_left hmax hK
        _ = (1 - gauge S v) * ε := by field_simp
    exact h1.trans_lt hδ
  exact lt_of_mul_lt_mul_left key hκ.le


end Body2
end QOU.MathlibExt.PL
