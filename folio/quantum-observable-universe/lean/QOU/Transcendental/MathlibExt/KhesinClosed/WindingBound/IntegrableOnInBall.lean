import QOU.Transcendental.MathlibExt.KhesinClosed.WindingBound.CircleMapFar

/-!
# A bound for the winding number: `integrableOn_inBall`

One step towards `windingNo_bound`; see `WindingBound.lean`.

Archimedean step: T2 integrableOn_inBall
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]

section bound

variable {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {η : ℝ → R3}
  (hη : ClosedCurve 1 η) {a : ℝ → M} (ha : PiecewiseC1 I a 1)
  (hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, a s ≠ k.symm (η t))
include hk hη ha hd

/-- Gauss's density is integrable over the part of the curve in a ball of the chart. -/
theorem integrableOn_inBall (R : ℝ) :
    IntegrableOn (lineDens 1 (fun t => k (a t)) η) (inBall k R a) := by
  have hac := continuousOn_of_piecewise ha
  have h1 : IsCompact {z : R3 | nrm z ≤ R} := by
    refine Metric.isCompact_of_isClosed_isBounded
      (isClosed_le continuous_nrm continuous_const) ?_
    refine (Metric.isBounded_closedBall (x := (0 : R3)) (r := max R 0)).subset fun z hz => ?_
    rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg (le_max_right _ _)]
    exact fun i => (abs_apply_le_nrm z i).trans (le_trans hz (le_max_left _ _))
  have h2 : IsClosed (k.symm '' {z : R3 | nrm z ≤ R}) :=
    (h1.image hk.smooth_symm.continuous).isClosed
  let C : Set ℝ := Icc 0 1 ∩ a ⁻¹' (k.symm '' {z : R3 | nrm z ≤ R})
  have hC : IsCompact C := isCompact_Icc.of_isClosed_subset
    (hac.preimage_isClosed_of_isClosed isClosed_Icc h2) inter_subset_left
  have hsub : inBall k R a ⊆ C := fun s hs =>
    ⟨hs.1, k (a s), hs.2.2.le, k.left_inv hs.2.1⟩
  refine IntegrableOn.mono_set (LocallyIntegrableOn.integrableOn_isCompact (fun s hs => ?_) hC) hsub
  have hsk : a s ∈ k.source := by
    obtain ⟨z, -, hz⟩ := hs.2
    rw [← hz]; exact k.map_target (by rw [hk.target]; trivial)
  obtain ⟨u, v, h3, -, -, h4, -⟩ := circleMap_along hk hη ha hd hs.1 hsk
  have huv : u ≤ v := by
    have h5 := mem_of_mem_nhdsWithin hs.1 h3
    exact h5.1.trans h5.2
  exact ⟨Icc u v, nhdsWithin_mono s inter_subset_left h3,
    (integrableOn_Icc_iff_integrableOn_Ioc (by simp)).2
      ((intervalIntegrable_iff_integrableOn_Ioc_of_le huv).1 h4)⟩

end bound

end

end MathlibExt.KhesinClosed
