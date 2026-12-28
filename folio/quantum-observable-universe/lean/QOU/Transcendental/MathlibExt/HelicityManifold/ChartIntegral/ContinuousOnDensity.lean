import QOU.Transcendental.MathlibExt.HelicityManifold.ChartAlgebra

/-!
# Integrals over the manifold in a chart: `continuousOn_density`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `continuousOn_density`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

variable (I) in
/-- `O` is an open set of coordinates around the image of `x₀`, in which the density of `μ` has the
sign `σ`. Either `O` lies in the interior of the model, or the model is a half space. -/
structure IsBox (μ : ThreeForm I M) (x₀ : M) (O : Set E3) (σ : ℝ) : Prop where
  isOpen : IsOpen O
  mem : extChartAt I x₀ x₀ ∈ O
  sub : O ∩ range I ⊆ (extChartAt I x₀).target
  sign : ∀ u ∈ O ∩ range I, |density μ x₀ u| = σ * density μ x₀ u
  wall : O ⊆ range I ∨ range I = {u | 0 ≤ u 0}

lemma continuousOn_density {μ : ThreeForm I M} (hμ : IsVolumeForm μ) (x₀ : M) :
    ContinuousOn (density μ x₀) (extChartAt I x₀).target :=
  (hμ.smooth x₀ _ _ _).continuousOn

end

end MathlibExt.HelicityManifold
