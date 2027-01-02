import QOU.Transcendental.MathlibExt.HelicityManifold.Independence.IsClosedFormSub

/-!
# The helicity does not depend on the potential: `integral_exact_eq_zero`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `integral_exact_eq_zero`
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

/-- **An exact form on a field with a potential has integral zero**, if the field has compact
support and is tangent to the boundary. -/
theorem integral_exact_eq_zero (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν)
    (hα : IsPotential μ ξ α) (hI : NoBoundary I M ∨ TangentToBoundary ξ) {K : Set M}
    (hK : IsCompact K) (h0 : ∀ x ∉ K, ξ x = 0) (hβ : SmoothOne β) (hβe : IsExactForm β) :
    Integrable (fun x => β x (ξ x)) ν ∧ ∫ x, β x (ξ x) ∂ν = 0 := by
  obtain ⟨f, hf⟩ := hβe
  obtain ⟨F, ρ, θ, C, O, σ, hO, hOI, hC, hCO, hθ, hr, hC0, hF⟩ :=
    exists_partition hμ (fun x => hI.imp (fun h => h x) fun h => h.1) hK
  have key := fun i => integral_gradient_box hμ hν hα (hO i)
    (hI.imp (fun h => hOI i (h i)) fun h => ⟨h.1, h.2 i⟩) (hC i) (hCO i)
    (g := fun x => ρ i x * f x) (θ := fun x => ρ i x • β x + f x • θ i x)
    (smoothOne_product (hθ i) hβ (hr i) hf) (fun x => (hr i x).mul (hf x))
    (fun x hx => by change ρ i x * f x = 0; rw [(hC0 i x hx).1, zero_mul])
    (fun x hx => by
      change ρ i x • β x + f x • θ i x = 0
      rw [(hC0 i x hx).1, (hC0 i x hx).2, zero_smul, smul_zero, add_zero])
  have hs : ∀ x, β x (ξ x) = ∑ i ∈ F, (ρ i x • β x + f x • θ i x) (ξ x) := fun x => by
    by_cases hx : x ∈ K
    · have h1 := sum_mfderiv_eq_zero hr (hF x hx) (ξ x)
      have h2 : ∑ i ∈ F, ρ i x = 1 := (hF x hx).self_of_nhds
      simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply, smul_eq_mul]
      rw [Finset.sum_add_distrib, ← Finset.sum_mul, ← Finset.mul_sum, h1, h2, one_mul, mul_zero,
        add_zero]
    · simp only [h0 x hx, map_zero, Finset.sum_const_zero]
  constructor
  · exact (integrable_finset_sum F fun i _ => (key i).1).congr
      (Eventually.of_forall fun x => (hs x).symm)
  · rw [integral_congr_ae (Eventually.of_forall hs), integral_finset_sum F fun i _ => (key i).1]
    exact Finset.sum_eq_zero fun i _ => (key i).2

end

end MathlibExt.HelicityManifold
