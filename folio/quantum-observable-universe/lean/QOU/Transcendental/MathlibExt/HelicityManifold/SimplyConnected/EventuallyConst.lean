import QOU.Transcendental.MathlibExt.HelicityManifold.SimplyConnected.ExistsChartPrimitive

/-!
# Closed one-forms on a simply connected manifold are exact: `eventually_const`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `eventually_const`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

variable [IsManifold I ∞ M]

/-- A function with derivative zero near a point is constant near the point. -/
lemma eventually_const {h : M → ℝ} {x : M} {U : Set M} (hU : IsOpen U) (hx : x ∈ U)
    (hd : ∀ y ∈ U, HasMFDerivAt I 𝓘(ℝ, ℝ) h y (0 : TangentSpace I y →L[ℝ] ℝ)) :
    ∀ᶠ y in 𝓝 x, h y = h x := by
  haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
  let e := extChartAt I x
  have h1 : e.target ∩ e.symm ⁻¹' U ∈ 𝓝[range I] (e x) := by
    refine inter_mem (extChartAt_target_mem_nhdsWithin x) ?_
    exact (continuousAt_extChartAt_symm x).continuousWithinAt.preimage_mem_nhdsWithin
      (hU.mem_nhds (by rwa [extChartAt_to_inv]))
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhdsWithin_iff.1 h1
  let V : Set E3 := Metric.ball (e x) r ∩ range I
  have hVU : UniqueDiffOn ℝ V := uniqueDiffOn_box Metric.isOpen_ball
  have h2 : ∀ u ∈ V, HasFDerivWithinAt (fun u => h (e.symm u)) (0 : E3 →L[ℝ] ℝ) V u :=
    fun u hu => by
    have h3 : HasMFDerivWithinAt 𝓘(ℝ, E3) I e.symm (range I) u
        (mfderivWithin 𝓘(ℝ, E3) I e.symm (range I) u) :=
      (mdifferentiableWithinAt_extChartAt_symm (hb hu).1).hasMFDerivWithinAt
    have h4 := ((hd _ (hb hu).2).comp_hasMFDerivWithinAt u h3).hasFDerivWithinAt
    refine (h4.mono inter_subset_right).congr_fderiv ?_
    exact ContinuousLinearMap.zero_comp _
  have hxV : e x ∈ V := ⟨Metric.mem_ball_self hr, mem_range_self _⟩
  filter_upwards [(isOpen_chartBall (I := I) x r).mem_nhds
    ⟨mem_extChartAt_source x, Metric.mem_ball_self hr⟩] with y hy
  have hyV : e y ∈ V := ⟨hy.2, mem_range_self _⟩
  have h5 := ((convex_ball _ _).inter I.convex_range).is_const_of_fderivWithin_eq_zero
    (fun u hu => (h2 u hu).differentiableWithinAt)
    (fun u hu => (h2 u hu).fderivWithin (hVU u hu)) hyV hxV
  simp only [e.left_inv hy.1, extChartAt_to_inv, e] at h5
  exact h5

end

end MathlibExt.HelicityManifold
