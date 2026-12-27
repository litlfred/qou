import QOU.Transcendental.MathlibExt.KhesinClosed.RandomLegs.EquiCseg

/-!
# The unit loops through a random point: `scatter_seg`

One step towards `scatter_end`; see `RandomLegs.lean`.

Archimedean step: T2 a homothety multiplies volumes by a constant
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {ν : Measure M} {S : Type*}
variable [IsManifold I ∞ M] [CompactSpace M] [BorelSpace M] {μ : ThreeForm I M}
  {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M}
variable {π : Measure M} [IsProbabilityMeasure π] {c : ℝ≥0∞} (hk : SmoothChart I k)
  (hρ : Legs I ν k ρ) (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν)
include hk hρ hI hμ hν

/-- **Segments with two random ends are spread out.** -/
theorem scatter_seg [IsFiniteMeasure ν] (hc : c ≠ ⊤) (hπ : Rand ν k 1 c π) :
    Scatter I (ν.prod π) ν fun (_ : Unit) (w : M × M) =>
      cseg k (tip k ρ w.1) (coo k 1 w.2) := by
  have ht : ∀ x, nrm (tip k ρ x) ≤ 1 := fun x => (hρ.src x).2
  have hz : ∀ w, nrm (coo k 1 w) ≤ 1 := nrm_coo zero_le_one
  have hm : ∀ t, Measurable fun w : M × M => cseg k (tip k ρ w.1) (coo k 1 w.2) t := fun t =>
    measurable_cseg hk (hρ.tip_meas.comp measurable_fst) (measurable_coo.comp measurable_snd)
      measurable_const
  refine ⟨fun _ w => piecewiseC1_cseg hk _ _, fun _ t _ => hm t, ?_, fun ℓ hℓ => ?_,
    fun ε hε => ?_⟩
  · obtain ⟨C, hC, h1⟩ := hρ.spread
    have m1 : Measurable fun x => ρ x 1 := (hρ.fam (k.symm 0)).meas () 1 ⟨zero_le_one, le_rfl⟩
    have hr : Rand ν k 1 C (ν.map fun x => ρ x 1) := by
      refine ⟨fun A hA => ?_, ?_⟩
      · rw [Measure.map_apply m1 hA]; exact h1 1 ⟨zero_le_one, le_rfl⟩ A hA
      · exact (ae_map_iff m1.aemeasurable (measurableSet_chartCBall k 1)).2
          (Eventually.of_forall hρ.src)
    obtain ⟨C₁, hC₁, e1⟩ := map_edge_le hI hμ hν hk zero_le_one hC
    obtain ⟨C₂, hC₂, e2⟩ := map_edge_le hI hμ hν hk zero_le_one hc
    refine ⟨C₁ + C₂ * ν univ, ?_, fun _ t ht' A hA => ?_⟩
    · have := measure_ne_top ν univ
      finiteness
    have hA' := hm t hA
    rcases le_total t (1 / 2) with h3 | h3
    · have h4 : ∀ w : M, ν {x | cseg k (tip k ρ x) (coo k 1 w) t ∈ A} ≤ C₁ * ν A := fun w => by
        have h5 := e1 _ hr _ (hz w) t ⟨ht'.1, h3⟩ A
        have m2 : Measurable fun x => cseg k (coo k 1 x) (coo k 1 w) t :=
          measurable_cseg hk measurable_coo measurable_const measurable_const
        rw [Measure.map_apply m2 hA, Measure.map_apply m1 (m2 hA), Measure.smul_apply,
          smul_eq_mul] at h5
        refine le_trans (le_of_eq (congrArg ν ?_)) h5
        ext x
        simp only [mem_setOf_eq, mem_preimage]
        rw [coo_of_mem (show ρ x 1 ∈ chartCBall k 1 from hρ.src x)]
        rfl
      calc _ = ∫⁻ w, ν {x | cseg k (tip k ρ x) (coo k 1 w) t ∈ A} ∂π :=
            Measure.prod_apply_symm hA'
        _ ≤ ∫⁻ _, C₁ * ν A ∂π := lintegral_mono h4
        _ = C₁ * ν A := by simp
        _ ≤ _ := mul_le_mul_right' le_self_add _
    · have h4 : ∀ x : M, π {w | cseg k (tip k ρ x) (coo k 1 w) t ∈ A} ≤ C₂ * ν A := fun x => by
        have h5 := e2 _ hπ _ (ht x) (1 - t) ⟨by linarith [ht'.2], by linarith⟩ A
        have m2 : Measurable fun w => cseg k (coo k 1 w) (tip k ρ x) (1 - t) :=
          measurable_cseg hk measurable_coo measurable_const measurable_const
        rw [Measure.map_apply m2 hA, Measure.smul_apply, smul_eq_mul] at h5
        refine le_trans (le_of_eq (congrArg π ?_)) h5
        ext w
        simp only [mem_setOf_eq, mem_preimage]
        rw [cseg_swap]
      calc _ = ∫⁻ x, π {w | cseg k (tip k ρ x) (coo k 1 w) t ∈ A} ∂ν := Measure.prod_apply hA'
        _ ≤ ∫⁻ _, C₂ * ν A ∂ν := lintegral_mono h4
        _ = C₂ * ν univ * ν A := by rw [lintegral_const]; ring
        _ ≤ _ := mul_le_mul_right' le_add_self _
  · obtain ⟨C, hC, h1⟩ := speed_cseg hℓ hk 1
    exact ⟨C, hC, fun _ w => Eventually.of_forall (h1 _ _ (ht _) (hz _))⟩
  · obtain ⟨δ, hδ, h1⟩ := equi_cseg hk 1 hε
    exact ⟨δ, hδ, fun _ w => h1 _ _ (ht _) (hz _)⟩

end

end MathlibExt.KhesinClosed
