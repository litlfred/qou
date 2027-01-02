import QOU.Transcendental.MathlibExt.HelicityManifold.ChartGradient

/-!
# The pull-back of a potential: `rowForm_coeffVec`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `rowForm_coeffVec`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H H' : Type*} [TopologicalSpace H] [TopologicalSpace H']
  {I : ModelWithCorners ℝ E3 H} {J : ModelWithCorners ℝ E3 H'}
  {M N : Type*} [TopologicalSpace M] [ChartedSpace H M]
  [TopologicalSpace N] [ChartedSpace H' N]

/-- The pull-back `φ*α` of a one-form. -/
def pullOne (φ : M → N) (α : OneForm J N) : OneForm I M := fun x =>
  (α (φ x)).comp (mfderiv I J φ x)

/-- The map `φ` in the charts at `x₀` and `y₀`. -/
def inCharts (I : ModelWithCorners ℝ E3 H) (J : ModelWithCorners ℝ E3 H') (φ : M → N) (x₀ : M)
    (y₀ : N) (u : E3) : E3 := extChartAt J y₀ (φ ((extChartAt I x₀).symm u))

/-- The points of the chart at `x₀` that `φ` takes to the chart at `y₀`. -/
def chartDom (I : ModelWithCorners ℝ E3 H) (J : ModelWithCorners ℝ E3 H') (φ : M → N) (x₀ : M)
    (y₀ : N) : Set E3 :=
  (extChartAt I x₀).target ∩ {u | φ ((extChartAt I x₀).symm u) ∈ (extChartAt J y₀).source}

lemma rowForm_coeffVec (α : OneForm J N) (y₀ : N) (u v : E3) :
    rowForm (coeffVec α y₀ u) v = coeff1 α y₀ v u :=
  (rowForm_apply _ _).trans (form_chartVec α y₀ u v).symm

end

end MathlibExt.HelicityManifold
