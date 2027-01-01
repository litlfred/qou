import QOU.Transcendental.MathlibExt.KhesinClosed.ManifoldFlow.IsCurveHasDerivAt

/-!
# The flow of a field near a point of a 3-manifold: `IsChartFlow.eventually_eq`

One step towards `exists_flow_box`; see `ManifoldFlow.lean`.

Archimedean step: T2 IsChartFlow.eventually_eq
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- The data of a local flow in the chart at `x₀`. -/
structure IsChartFlow (μ : ThreeForm I M) (ξ : Field I M) (x₀ : M) (r : ℝ) (Y : E3 → E3) (K : ℝ≥0)
    (Ξ : ℝ) (G : ℝ → E3 → E3) (w : E3 → ℝ) : Prop where
  pos : 0 < r
  ball : Metric.ball (extChartAt I x₀ x₀) r ⊆ (extChartAt I x₀).target
  flow : IsLocalFlow (coord ξ x₀) (density μ x₀) (extChartAt I x₀ x₀) r Y K Ξ G w

section

variable {μ : ThreeForm I M} {ξ : Field I M} {x₀ : M} {r : ℝ} {Y : E3 → E3} {K : ℝ≥0} {Ξ : ℝ}
  {G : ℝ → E3 → E3} {w : E3 → ℝ}

/-- An integral curve that is in the ball of the chart at the time `t` follows the local flow. -/
lemma IsChartFlow.eventually_eq (F : IsChartFlow μ ξ x₀ r Y K Ξ G w) {c : ℝ → M} (h : IsCurve ξ c)
    {t : ℝ} (ht : c t ∈ (extChartAt I x₀).source)
    (hb : extChartAt I x₀ (c t) ∈ Metric.ball (extChartAt I x₀ x₀) r) {f : ℝ → E3}
    (hf : ∀ s, HasDerivAt f (Y (f s)) s) (h0 : f t = extChartAt I x₀ (c t)) :
    ∀ᶠ s in 𝓝 t, c s ∈ (extChartAt I x₀).source ∧ extChartAt I x₀ (c s) = f s := by
  have h1 : ∀ᶠ s in 𝓝 t, c s ∈ (extChartAt I x₀).source :=
    h.continuous.continuousAt.eventually_mem ((isOpen_extChartAt_source x₀).mem_nhds ht)
  have hc : ContinuousAt (fun s => extChartAt I x₀ (c s)) t := (h.hasDerivAt ht).continuousAt
  have h2 : ∀ᶠ s in 𝓝 t, extChartAt I x₀ (c s) ∈ Metric.ball (extChartAt I x₀ x₀) r :=
    hc.eventually_mem (Metric.isOpen_ball.mem_nhds hb)
  have h3 : (fun s => extChartAt I x₀ (c s)) =ᶠ[𝓝 t] f := by
    refine ODE_solution_unique_of_eventually (v := fun _ => Y) (s := fun _ => univ) (K := K)
      (Eventually.of_forall fun _ => F.flow.lipschitz.lipschitzOnWith) ?_
      (Eventually.of_forall fun s => ⟨hf s, trivial⟩) h0.symm
    filter_upwards [h1, h2] with s a b
    refine ⟨?_, trivial⟩
    have := h.hasDerivAt a
    rwa [← F.flow.eqOn b] at this
  filter_upwards [h1, h3] with s a b
  exact ⟨a, b⟩

end

end

end MathlibExt.KhesinClosed
