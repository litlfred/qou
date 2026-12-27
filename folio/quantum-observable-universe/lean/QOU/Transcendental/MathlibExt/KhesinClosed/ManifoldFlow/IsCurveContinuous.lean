import QOU.Transcendental.MathlibExt.KhesinClosed.ChartField

/-!
# The flow of a field near a point of a 3-manifold: `IsCurve.continuous`

One step towards `exists_flow_box`; see `ManifoldFlow.lean`.

Archimedean step: T2 IsCurve.continuous
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- An integral curve of `ξ`. -/
def IsCurve (ξ : Field I M) (c : ℝ → M) : Prop :=
  ∀ t, HasMFDerivAt 𝓘(ℝ, ℝ) I c t ((1 : ℝ →L[ℝ] ℝ).smulRight (ξ (c t)))

omit [IsManifold I ∞ M] in
lemma IsCurve.continuous {ξ : Field I M} {c : ℝ → M} (h : IsCurve ξ c) : Continuous c :=
  continuous_iff_continuousAt.2 fun t => (h t).continuousAt

end

end MathlibExt.KhesinClosed
