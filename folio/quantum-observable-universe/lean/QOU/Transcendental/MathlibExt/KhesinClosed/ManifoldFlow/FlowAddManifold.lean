import QOU.Transcendental.MathlibExt.KhesinClosed.ManifoldFlow.IsCurveFlow

/-!
# The flow of a field near a point of a 3-manifold: `flow_add_manifold`

One step towards `exists_flow_box`; see `ManifoldFlow.lean`.

Archimedean step: T2 flow_add_manifold
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
variable {μ : ThreeForm I M} {ξ : Field I M}

/-- The group law. -/
theorem flow_add_manifold [T2Space M] (h : IsFieldOn I μ ξ) {g : ℝ → M → M} (hg : IsFlow ξ g)
    (s t : ℝ) (x : M) : g (s + t) x = g s (g t x) := by
  have h1 : IsCurve ξ fun r => g (r + t) x := fun r => by
    have h2 : HasMFDerivAt 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) (fun r : ℝ => r + t) r (ContinuousLinearMap.id ℝ ℝ) :=
      ((hasFDerivAt_id r).add_const t).hasMFDerivAt
    exact (hg.deriv x (r + t)).comp r h2
  exact congrFun (curve_eq h h1 (isCurve_flow hg (g t x)) (t₀ := 0) (by simp [hg.zero])) s

end

end MathlibExt.KhesinClosed
