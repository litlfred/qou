import QOU.Transcendental.MathlibExt.KhesinClosed.ApartPaths.AeApartCrvP

/-!
# Orbits with random cone points do not meet: `ae_cone_off`

One step towards `ae_apart_random`; see `ApartPaths.lean`.

Archimedean step: T2 a `C¹` curve has volume zero
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [CompactSpace M] [IsManifold I ∞ M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]
  {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {ξ : Field I M} {g : ℝ → M → M}
  {c : M → M → ℝ → M}
variable (hk : SmoothChart I k) (hρ : Legs I ν k ρ) (hν : IsVolumeMeasure μ ν) (h : IsFieldOn I μ ξ)
  (hg : IsFlow ξ g) (hc : ∀ x y, IsPath I (c x y) x y)
  (hcm : Measurable fun r : (M × M) × ℝ => c r.1.1 r.1.2 r.2)
include hk hρ hν h hg hc hcm
variable {π : Measure M} [IsProbabilityMeasure π] {C : ℝ≥0∞} (hC : C ≠ ⊤) (hπ : Rand ν k 1 C π)
include hC hπ

omit hρ in
/-- Almost no cone point is on the paths of a set of positive volume of orbits. -/
lemma ae_cone_off (T : ℝ) : ∀ᵐ w ∂π, ∀ᵐ x ∂ν, ∀ t ∈ Icc (0 : ℝ) 1,
    c (g T x) x t ≠ k.symm (coo k 1 w) := by
  have hgm : Measurable (g T) := (flow_pres h hν hg T).measurable
  have hS : MeasurableSet {p : M × M | Apart (c (g T p.1) p.1) fun _ => k.symm (coo k 1 p.2)} :=
    measurableSet_apart (X := fun p : M × M => c (g T p.1) p.1)
      (Y := fun (p : M × M) (_ : ℝ) => k.symm (coo k 1 p.2))
      (fun t _ => hcm.comp (((hgm.comp measurable_fst).prodMk measurable_fst).prodMk
        measurable_const))
      (fun _ _ => hk.smooth_symm.continuous.measurable.comp (measurable_coo.comp measurable_snd))
      (fun _ => continuousOn_of_piecewise (hc _ _).2.2) fun _ => continuousOn_const
  have h1 : ∀ᵐ x ∂ν, ∀ᵐ w ∂π, Apart (c (g T x) x) fun _ => k.symm (coo k 1 w) :=
    Eventually.of_forall fun x => by
      filter_upwards [ae_coo h.interior h.volume hν hk hC hπ (ae_coo_off hk (hc (g T x) x).2.2)]
        with w hw s hs t _ using hw s hs
  filter_upwards [(Measure.ae_ae_comm (p := fun x w => (x, w) ∈ {p : M × M |
    Apart (c (g T p.1) p.1) fun _ => k.symm (coo k 1 p.2)}) hS).1 h1] with w hw
  filter_upwards [hw] with x hx t ht using hx t ht 0 ⟨le_rfl, zero_le_one⟩

end

end MathlibExt.KhesinClosed
