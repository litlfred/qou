import QOU.Transcendental.MathlibExt.HelicityManifold.Partition

/-!
# The helicity does not depend on the potential: `IsClosedForm.isPotential`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `IsClosedForm.isPotential`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

variable (I M) in
/-- `M` has no boundary: every point is in the interior of its chart. -/
def NoBoundary : Prop := ∀ x : M, extChartAt I x x ∈ interior (range I)

/-- The model of `M` is a half space, and the field `ξ` is tangent to the boundary: its component
across the boundary is zero in every chart. -/
def TangentToBoundary (ξ : Field I M) : Prop :=
  range I = {u : E3 | 0 ≤ u 0} ∧
    ∀ x₀, ∀ u ∈ (extChartAt I x₀).target, u 0 = 0 → coord ξ x₀ u 0 = 0

/-- A closed one-form of class `C¹`. -/
def IsClosedForm (β : OneForm I M) : Prop :=
  SmoothOne β ∧ ∀ x₀ : M, ∀ u ∈ (extChartAt I x₀).target, ∀ v w : E3, dCoeff β x₀ v w u = 0

/-- `β` is the derivative of a function. -/
def IsExactForm (β : OneForm I M) : Prop := ∃ f : M → ℝ, ∀ x, HasMFDerivAt I 𝓘(ℝ, ℝ) f x (β x)

lemma IsClosedForm.isPotential {β : OneForm I M} (h : IsClosedForm β) (μ : ThreeForm I M) :
    IsPotential μ (fun _ => 0) β :=
  ⟨h.1, fun x₀ u hu v w => by
    rw [h.2 x₀ u hu]
    exact (μ _).map_coord_zero 0 rfl⟩

end

end MathlibExt.HelicityManifold
