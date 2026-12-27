import QOU.Transcendental.MathlibExt.KhesinClosed.ManifoldFlow.IsCurveContinuous

/-!
# The flow of a field near a point of a 3-manifold: `IsCurve.hasDerivAt`

One step towards `exists_flow_box`; see `ManifoldFlow.lean`.

Archimedean step: T2 IsCurve.hasDerivAt
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- An integral curve in a chart. -/
lemma IsCurve.hasDerivAt {ξ : Field I M} {c : ℝ → M} (h : IsCurve ξ c) {x₀ : M} {t : ℝ}
    (ht : c t ∈ (extChartAt I x₀).source) :
    HasDerivAt (fun s => extChartAt I x₀ (c s)) (coord ξ x₀ (extChartAt I x₀ (c t))) t := by
  haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
  have h1 : MDifferentiableAt I 𝓘(ℝ, E3) (extChartAt I x₀) (c t) :=
    mdifferentiableAt_extChartAt (by simpa using ht)
  have h2 := (h1.hasMFDerivAt.comp t (h t)).hasFDerivAt.hasDerivAt
  convert h2 using 1
  have e : (extChartAt I x₀).symm (extChartAt I x₀ (c t)) = c t := (extChartAt I x₀).left_inv ht
  have e2 : ∀ p : M, p = c t → mfderiv I 𝓘(ℝ, E3) (extChartAt I x₀) p (ξ p) =
      mfderiv I 𝓘(ℝ, E3) (extChartAt I x₀) (c t) (ξ (c t)) := by
    rintro p rfl; rfl
  refine (e2 _ e).trans ?_
  change _ = mfderiv I 𝓘(ℝ, E3) (extChartAt I x₀) (c t) ((1 : ℝ) • ξ (c t))
  rw [one_smul]

end

end MathlibExt.KhesinClosed
