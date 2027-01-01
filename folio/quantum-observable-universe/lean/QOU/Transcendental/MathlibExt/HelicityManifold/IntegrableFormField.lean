import QOU.Transcendental.MathlibExt.HelicityManifold.KhesinTheorem22

/-!
# The helicity of a field on a three-manifold, and its invariance: `integrable_form_field`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `integrable_form_field`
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

variable [MeasurableSpace M] [BorelSpace M] [MeasurableSpace N] [BorelSpace N]

variable [IsManifold I ∞ M] [IsManifold J ∞ N]

variable [T2Space M] [SigmaCompactSpace M] {μ : ThreeForm I M} {ν : Measure M} {ξ : Field I M}

/-- A one-form on a field with compact support is integrable, if the field has a potential. -/
lemma integrable_form_field (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {α γ : OneForm I M}
    (hα : IsPotential μ ξ α) (hγ : SmoothOne γ)
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I) ∨ range I = {u | 0 ≤ u 0}) {K : Set M}
    (hK : IsCompact K) (h0 : ∀ x ∉ K, ξ x = 0) : Integrable (fun x => γ x (ξ x)) ν := by
  obtain ⟨F, ρ, θ, C, O, σ, hO, hOI, hC, hCO, hθ, hr, hC0, hF⟩ := exists_partition hμ hI hK
  have key : ∀ i, Integrable (fun x => ρ i x * γ x (ξ x)) ν := fun i => by
    let e := extChartAt I i
    have hq0 : ∀ u ∈ O i ∩ range I, density μ i u ≠ 0 := fun u hu =>
      density_ne_zero hμ ((hO i).sub hu)
    have hci : ∀ {f : E3 → E3} (_ : ContinuousOn f (O i ∩ range I)) (j : Fin 3),
        ContinuousOn (fun u => f u j) (O i ∩ range I) := fun h j =>
      (EuclideanSpace.proj j : E3 →L[ℝ] ℝ).continuous.comp_continuousOn h
    have h1 : ContinuousOn (fun u => ρ i (e.symm u) *
        ((density μ i u)⁻¹ * ∑ j, dVec α i u j * coeffVec γ i u j)) (O i ∩ range I) :=
      ((contDiffOn_primitive (hθ i) (hr i) i).continuousOn.mono (hO i).sub).mul
        ((((continuousOn_density hμ i).mono (hO i).sub).inv₀ hq0).mul
          (continuousOn_finset_sum _ fun j _ =>
            (hci ((continuousOn_dVec hα.1 i).mono (hO i).sub) j).mul
              (hci ((contDiffOn_coeffVec hγ i).continuousOn.mono (hO i).sub) j)))
    refine (integral_box hμ hν (hO i) (hC i) (hCO i) (F := fun x => ρ i x * γ x (ξ x))
      (h1.congr fun u hu => ?_) fun x hx => by
        change ρ i x * _ = 0
        rw [(hC0 i x hx).1, zero_mul]).1
    change ρ i (e.symm u) * γ (e.symm u) (ξ (e.symm u)) = _
    rw [form_field γ ξ ((hO i).sub hu)]
    congr 1
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [dVec_eq hα ((hO i).sub hu)]
    linear_combination -(coeffVec γ i u j * coord ξ i u j) * inv_mul_cancel₀ (hq0 u hu)
  refine (integrable_finset_sum F fun i _ => key i).congr (Eventually.of_forall fun x => ?_)
  change ∑ i ∈ F, ρ i x * γ x (ξ x) = γ x (ξ x)
  by_cases hx : x ∈ K
  · have h2 : ∑ i ∈ F, ρ i x = 1 := (hF x hx).self_of_nhds
    rw [← Finset.sum_mul, h2, one_mul]
  · rw [h0 x hx, map_zero]
    simp

end

end MathlibExt.HelicityManifold
