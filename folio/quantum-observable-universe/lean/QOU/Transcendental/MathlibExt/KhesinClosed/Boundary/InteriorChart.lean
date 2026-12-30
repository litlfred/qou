import QOU.Transcendental.MathlibExt.KhesinCorrected
import Mathlib.Analysis.Calculus.ContDiff.RCLike
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv

/-!
# Interior points do not depend on the chart

A point is an interior point of a manifold with corners when its own chart sends it into the
interior of the model's range. For a manifold of class `C¹` any other chart decides the same:
if a chart around `x₀` sends `y` into the interior, then so does the chart at `y`
(`isInteriorPoint_of_chart`). The coordinate change is `C¹` near that point, its derivative has a
left inverse, so in finite dimension it is onto, and the inverse function theorem makes the image
of a neighbourhood a neighbourhood that lies in the range.

Archimedean step: T0 the inverse function theorem
-/

set_option autoImplicit false
open Set Filter Topology
open scoped Manifold ContDiff

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I 1 M]

/-- **Interior points do not depend on the chart.** -/
theorem isInteriorPoint_of_chart {x₀ y : M} (hy : y ∈ (extChartAt I x₀).source)
    (hv : extChartAt I x₀ y ∈ interior (range I)) :
    extChartAt I y y ∈ interior (range I) := by
  set e := extChartAt I x₀
  set f := extChartAt I y
  set v := e y
  have hvn : range I ∈ 𝓝 v := mem_interior_iff_mem_nhds.1 hv
  have hyf : y ∈ f.source := mem_extChartAt_source y
  have hey : e.symm v = y := e.left_inv hy
  have hve : v ∈ e.target := e.map_source hy
  -- the two coordinate changes
  have h1 : ContDiffWithinAt ℝ 1 (f ∘ e.symm) (range I) v :=
    contDiffWithinAt_ext_coord_change y x₀ (by
      simp only [PartialEquiv.trans_source, PartialEquiv.symm_source, mem_inter_iff,
        mem_preimage]
      exact ⟨hve, by rw [hey]; exact hyf⟩)
  have h2 : ContDiffWithinAt ℝ 1 (e ∘ f.symm) (range I) (f y) :=
    contDiffWithinAt_ext_coord_change x₀ y (by
      simp only [PartialEquiv.trans_source, PartialEquiv.symm_source, mem_inter_iff,
        mem_preimage]
      exact ⟨f.map_source hyf, by rw [f.left_inv hyf]; exact hy⟩)
  have h1a : ContDiffAt ℝ 1 (f ∘ e.symm) v := h1.contDiffAt hvn
  have hτv : (f ∘ e.symm) v = f y := by simp only [Function.comp_apply, hey]
  -- near `v`, both changes are defined and compose to the identity
  have hW : ∀ᶠ w in 𝓝 v, w ∈ e.target ∧ e.symm w ∈ f.source := by
    have t1 : e.target ∈ 𝓝 v := by
      rw [← nhdsWithin_eq_nhds.2 hvn]; exact extChartAt_target_mem_nhdsWithin' hy
    have t2 : e.symm ⁻¹' f.source ∈ 𝓝 v :=
      (continuousAt_extChartAt_symm'' hve).preimage_mem_nhds
        ((isOpen_extChartAt_source y).mem_nhds (by rw [hey]; exact hyf))
    filter_upwards [t1, t2] with w a b using ⟨a, b⟩
  have hid : (e ∘ f.symm) ∘ (f ∘ e.symm) =ᶠ[𝓝 v] id := by
    filter_upwards [hW] with w ⟨a, b⟩
    simp only [Function.comp_apply, id, f.left_inv b, e.right_inv a]
  have hin : ∀ᶠ w in 𝓝 v, (f ∘ e.symm) w ∈ range I := by
    filter_upwards [hW] with w ⟨_, b⟩
    exact extChartAt_target_subset_range y (f.map_source b)
  -- derivatives
  set D := fderiv ℝ (f ∘ e.symm) v
  have hD : HasFDerivAt (f ∘ e.symm) D v := (h1a.differentiableAt one_ne_zero).hasFDerivAt
  set L := fderivWithin ℝ (e ∘ f.symm) (range I) (f y)
  have hL : HasFDerivWithinAt (e ∘ f.symm) L (range I) ((f ∘ e.symm) v) := by
    rw [hτv]; exact (h2.differentiableWithinAt one_ne_zero).hasFDerivWithinAt
  have hcomp : HasFDerivAt ((e ∘ f.symm) ∘ (f ∘ e.symm)) (L.comp D) v := by
    have := hL.comp v hD.hasFDerivWithinAt (s := {w | (f ∘ e.symm) w ∈ range I})
      (fun w hw => hw)
    exact this.hasFDerivAt hin
  have hLD : L.comp D = ContinuousLinearMap.id ℝ _ :=
    hcomp.unique ((hasFDerivAt_id v).congr_of_eventuallyEq hid)
  have hinj : Function.Injective D := fun a b hab => by
    have := congrArg L hab
    simpa [← ContinuousLinearMap.comp_apply, hLD] using this
  have hsurj : LinearMap.range (D : KhesinCorrected.E3 →ₗ[ℝ] KhesinCorrected.E3) = ⊤ :=
    LinearMap.range_eq_top.2 (LinearMap.injective_iff_surjective.1 hinj)
  have hmap := (h1a.hasStrictFDerivAt' hD one_ne_zero).map_nhds_eq_of_surj hsurj
  rw [hτv] at hmap
  rw [mem_interior_iff_mem_nhds, ← hmap]
  exact hin
end MathlibExt.KhesinClosed
