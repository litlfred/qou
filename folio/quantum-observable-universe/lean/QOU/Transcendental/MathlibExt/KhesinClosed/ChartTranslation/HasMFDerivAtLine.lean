import QOU.Transcendental.MathlibExt.KhesinClosed.ChartTranslation.MovesMono

/-!
# Moving a small set by a translation in a chart: `hasMFDerivAt_line`

One step towards `exists_translation`; see `ChartTranslation.lean`.

Archimedean step: T2 hasMFDerivAt_line
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable [IsManifold I ∞ M]

/-- The path of `y` under the translation by `s v` in the chart at `x₀`. -/
def shift (I : ModelWithCorners ℝ E3 H) (x₀ : M) (v : E3) (s : ℝ) (y : M) : M :=
  (extChartAt I x₀).symm (extChartAt I x₀ y + s • v)

/-- The velocity of a path that is a line in the chart. -/
lemma hasMFDerivAt_line {x₀ : M} {u v : E3} {s : ℝ}
    (h : (extChartAt I x₀).target ∈ 𝓝 (u + s • v)) :
    HasMFDerivAt 𝓘(ℝ, ℝ) I (fun s => (extChartAt I x₀).symm (u + s • v)) s
      ((1 : ℝ →L[ℝ] ℝ).smulRight (chartVec x₀ (u + s • v) v)) := by
  haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
  have h1 : MDifferentiableWithinAt 𝓘(ℝ, E3) I (extChartAt I x₀).symm (range I) (u + s • v) :=
    mdifferentiableWithinAt_extChartAt_symm (mem_of_mem_nhds h)
  have hr : range I ∈ 𝓝 (u + s • v) := mem_of_superset h (extChartAt_target_subset_range x₀)
  have h2 := h1.hasMFDerivWithinAt.hasMFDerivAt hr
  have h3 : HasFDerivAt (fun s : ℝ => u + s • v) ((1 : ℝ →L[ℝ] ℝ).smulRight v) s := by
    have := (((1 : ℝ →L[ℝ] ℝ).smulRight v).hasFDerivAt (x := s)).const_add u
    exact this
  have h4 := h2.comp s h3.hasMFDerivAt
  refine h4.congr_mfderiv ?_
  symm
  refine ContinuousLinearMap.ext_ring ?_
  change (1 : ℝ) • chartVec x₀ (u + s • v) v = mfderivWithin 𝓘(ℝ, E3) I
    (extChartAt I x₀).symm (range I) (u + s • v) ((1 : ℝ) • v)
  rw [one_smul, one_smul]
  rfl

end

end MathlibExt.KhesinClosed
