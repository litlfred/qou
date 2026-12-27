import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.ShortLimit
import QOU.Transcendental.MathlibExt.KhesinClosed.PathsTheorem.KhesinPathsMetric

/-!
# The theorem for short paths on closed manifolds: `short_paths_closed`

On a closed simply connected `3`-manifold, take a linking form with the bound `1/r²`. For any
short paths the linking numbers of the closed orbits, divided by `T₁ T₂`, converge in `L¹` to one
function whose integral is the helicity (`shortPaths_metric`). Two linking forms with the bound and
two systems of short paths give the same limit (`limitsAgree_metric`): both counts tend to the
limit of one fixed orbit sum, and an `L¹` limit is unique (`meanLimit_ae_eq`).

Archimedean step: T3 the mean ergodic theorem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- Large times, outside a null set, are a proper filter. -/
instance : NeBot large := by
  rw [large, inf_neBot_iff]
  intro s hs t ht
  obtain ⟨u, hu, v, hv, huv⟩ := mem_prod_iff.1 hs
  obtain ⟨a, ha⟩ := mem_atTop_sets.1 hu
  obtain ⟨b, hb⟩ := mem_atTop_sets.1 hv
  by_contra hne
  have hsub : Ici a ×ˢ Ici b ⊆ tᶜ := fun x hx hxt =>
    hne ⟨x, huv ⟨ha _ hx.1, hb _ hx.2⟩, hxt⟩
  have h0 : volume (Ici a ×ˢ Ici b) = 0 := measure_mono_null hsub (mem_ae_iff.1 ht)
  rw [Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Ici] at h0
  simp at h0

section

variable {M : Type*} [MeasurableSpace M] {ν : Measure M}

/-- **An `L¹` limit is unique.** -/
theorem meanLimit_ae_eq {N : ℝ × ℝ → M × M → ℤ} {lam lam' : M × M → ℝ}
    (hl : Integrable lam (ν.prod ν)) (hl' : Integrable lam' (ν.prod ν)) (h1 : MeanLimit ν N lam) (h2 : MeanLimit ν N lam') :
    lam =ᵐ[ν.prod ν] lam' := by
  have hs := h1.2.add h2.2
  rw [add_zero] at hs
  have key : ∫⁻ p, ‖lam p - lam' p‖ₑ ∂(ν.prod ν) = 0 := by
    refine le_antisymm (ge_of_tendsto hs ?_) (zero_le _)
    filter_upwards [h1.1] with T hm
    have A : AEMeasurable (fun p => ‖(N T p : ℝ) / (T.1 * T.2) - lam p‖ₑ) (ν.prod ν) :=
      ((hm.aemeasurable.div_const _).sub hl.aemeasurable).enorm
    rw [← lintegral_add_left' A]
    refine lintegral_mono fun p => ?_
    calc ‖lam p - lam' p‖ₑ
        = ‖-((N T p : ℝ) / (T.1 * T.2) - lam p) + ((N T p : ℝ) / (T.1 * T.2) - lam' p)‖ₑ := by
          congr 1; ring
      _ ≤ _ := enorm_add_le _ _
      _ = _ := by rw [enorm_neg]
  filter_upwards [(lintegral_eq_zero_iff' (hl.sub hl').aemeasurable.enorm).1 key] with p hp
  simpa [sub_eq_zero] using hp

end

section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [CompactSpace M]
  [SimplyConnectedSpace M] [MeasurableSpace M] [BorelSpace M]

/-- The theorem for short paths on a closed simply connected `3`-manifold with a metric. -/
theorem shortPaths_metric (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) :
    ShortPathsTheorem I M := by
  intro μ ν ξ g K G hs hK hG hKb
  have h : IsFieldOn I μ ξ := ⟨hs.volume, hs.smooth, hs.potential, hI⟩
  haveI := isFiniteMeasure_volume hI hs.volume hs.measure
  exact short_limit h hs.measure hs.flow hG hK hKb

/-- The limit does not depend on the linking form or on the short paths. -/
theorem limitsAgree_metric (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) :
    LimitsAgree I M := by
  intro μ ν ξ g K K' G c c' N N' lam lam' hs hK hK' hG hKb hKb' hsp hsp' hN hN' hl hl' h1 h2
  have h : IsFieldOn I μ ξ := ⟨hs.volume, hs.smooth, hs.potential, hI⟩
  haveI := isFiniteMeasure_volume hI hs.volume hs.measure
  obtain ⟨k, ρ, hk, hρ, -⟩ := exists_good_legs hI hs.volume hs.measure
  obtain ⟨z₁, z₂, hz⟩ := exists_pair_ne R3
  obtain ⟨Λ, hΛ, hΛn, -⟩ := error_mean hk hρ hI hs.volume hs.measure h hs.flow 0 0 hz
  have pr := flow_pres h hs.measure hs.flow
  obtain ⟨Q, hQ, -, hlim⟩ := exists_mean_limit (φ := Prod.map (g 1) id)
    (ψ := Prod.map id (g 1)) ((pr 1).prod (MeasurePreserving.id ν))
    ((MeasurePreserving.id ν).prod (pr 1)) hΛ
  have e1 := meanLimit_of_box h hs.measure hs.flow hG hK hKb hk hρ hz hΛn hQ hlim hsp hN
  have e2 := meanLimit_of_box h hs.measure hs.flow hG hK' hKb' hk hρ hz hΛn hQ hlim hsp' hN'
  exact (meanLimit_ae_eq hl hQ h1 e1).trans (meanLimit_ae_eq hl' hQ h2 e2).symm

end

/-- **The theorem for short paths, and the independence of the limit**, on every closed simply
connected `3`-manifold. -/
theorem short_paths_closed :
    OnClosed fun _ M _ I _ _ _ => ShortPathsTheorem I M ∧ LimitsAgree I M := by
  intro H M _ I _ _ _ _ _ _ _ _ hI
  haveI : TopologicalSpace.MetrizableSpace M := Manifold.metrizableSpace I M
  letI := TopologicalSpace.metrizableSpaceMetric M
  exact ⟨shortPaths_metric hI, limitsAgree_metric hI⟩

end

end MathlibExt.KhesinClosed
