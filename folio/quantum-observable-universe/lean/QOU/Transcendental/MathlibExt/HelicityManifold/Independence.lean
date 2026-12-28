import QOU.Transcendental.MathlibExt.HelicityManifold.Independence.IntegralExactEqZero

/-!
# The helicity does not depend on the potential

Archimedean step: T3 `integral_closed_eq_zero`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

variable [IsManifold I ∞ M] [T2Space M] [SigmaCompactSpace M] [MeasurableSpace M] [BorelSpace M]
  {μ : ThreeForm I M} {ν : Measure M} {ξ : Field I M} {α β : OneForm I M}

/-- **A closed form on a field with a potential has integral zero**, on a compact manifold without
boundary. -/
theorem integral_closed_eq_zero [CompactSpace M] (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν)
    (hα : IsPotential μ ξ α) (hI : NoBoundary I M) (hβ : IsClosedForm β) :
    Integrable (fun x => β x (ξ x)) ν ∧ ∫ x, β x (ξ x) ∂ν = 0 := by
  obtain ⟨w, hw⟩ := exists_wedge_field hμ β α
  obtain ⟨F, ρ, θ, C, O, σ, hO, hOI, hC, hCO, hθ, hr, hC0, hF⟩ :=
    exists_partition hμ (fun x => Or.inl (hI x)) (isCompact_univ (X := M))
  have key := fun i => integral_closed_box hμ hν hα (hβ.isPotential μ) hw (hO i) (hOI i (hI i))
    (hC i) (hCO i) (hθ i) (hr i) (fun x hx => (hC0 i x hx).1) fun x hx => (hC0 i x hx).2
  have hs : ∀ x, β x (ξ x) = ∑ i ∈ F, (ρ i x * β x (ξ x) - θ i x (w x)) := fun x => by
    have h1 := sum_mfderiv_eq_zero hr (hF x trivial) (w x)
    have h2 : ∑ i ∈ F, ρ i x = 1 := (hF x trivial).self_of_nhds
    rw [Finset.sum_sub_distrib, ← Finset.sum_mul, h1, h2, one_mul]
    exact (sub_zero (β x (ξ x))).symm
  constructor
  · exact (integrable_finset_sum F fun i _ => (key i).1).congr
      (Eventually.of_forall fun x => (hs x).symm)
  · rw [integral_congr_ae (Eventually.of_forall hs), integral_finset_sum F fun i _ => (key i).1]
    exact Finset.sum_eq_zero fun i _ => (key i).2

end

end MathlibExt.HelicityManifold
