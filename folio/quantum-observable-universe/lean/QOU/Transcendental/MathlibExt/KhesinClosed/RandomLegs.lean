import QOU.Transcendental.MathlibExt.KhesinClosed.MeanLink
import QOU.Transcendental.MathlibExt.KhesinClosed.EndLoops

/-!
# The unit loops through a random point

A segment of a chart with two independent random ends is spread out over the manifold
(`scatter_seg`). So the unit loops of the orbits, closed through a random point of the chart, are
spread out (`scatter_leg`), and the same is true for the two cones of the end loops
(`scatter_end`).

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

/-- A family that is spread out at all times is scattered. -/
lemma Fam.scatter {m : M} {a : S → M → ℝ → M} (h : Fam I ν m a) (hs : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧
    ∀ p, ∀ t ∈ Icc (0 : ℝ) 1, ∀ A, MeasurableSet A → ν {x | a p x t ∈ A} ≤ C * ν A) :
    Scatter I ν ν a := ⟨h.smooth, h.meas, hs, h.speed, h.equi⟩

variable [IsManifold I ∞ M] [CompactSpace M] [BorelSpace M] {μ : ThreeForm I M}
  {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M}

omit [CompactSpace M] [MeasurableSpace M] [IsManifold I ∞ M] [BorelSpace M] in
/-- Segments of a ball of a chart are uniformly continuous with one modulus. -/
lemma equi_cseg (hk : SmoothChart I k) (R : ℝ) {ε : ℝ} (hε : 0 < ε) : ∃ δ > 0, ∀ p q : R3,
    nrm p ≤ R → nrm q ≤ R → ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, dist s t < δ →
      dist (cseg k p q s) (cseg k p q t) < ε := by
  have hc : Continuous fun z : (R3 × R3) × ℝ => cseg k z.1.1 z.1.2 z.2 := by
    unfold cseg
    exact hk.smooth_symm.continuous.comp (by fun_prop)
  have h1 := (((isCompact_nrm_le R).prod (isCompact_nrm_le R)).prod
    (isCompact_Icc (a := (0 : ℝ)) (b := 1))).uniformContinuousOn_of_continuous hc.continuousOn
  obtain ⟨δ, hδ, h2⟩ := Metric.uniformContinuousOn_iff.1 h1 ε hε
  refine ⟨δ, hδ, fun p q hp hq s hs t ht hd =>
    h2 ((p, q), s) ⟨⟨hp, hq⟩, hs⟩ ((p, q), t) ⟨⟨hp, hq⟩, ht⟩ ?_⟩
  rw [Prod.dist_eq, dist_self, max_eq_right dist_nonneg]
  exact hd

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

/-- **The cones with a random end point are spread out.** -/
theorem scatter_cone [IsFiniteMeasure ν] (hc : c ≠ ⊤) (hπ : Rand ν k 1 c π) :
    Scatter I (ν.prod π) ν fun (_ : Unit) (w : M × M) => cone k ρ (coo k 1 w.2) w.1 := by
  have h1 : Scatter I (ν.prod π) ν fun (_ : Unit) (w : M × M) => ρ w.1 :=
    ((hρ.fam (k.symm 0)).scatter (hρ.spread.imp fun C h => ⟨h.1, fun _ => h.2⟩)).comp
      (fun p : Unit => p) (φ := fun _ => Prod.fst) fun _ => measurePreserving_fst
  exact h1.jn (scatter_seg hk hρ hI hμ hν hc hπ) fun _ w =>
    (hρ.symm_tip w.1).symm.trans (cseg_zero _ _ _).symm

variable {ξ : Field I M} (h : IsFieldOn I μ ξ) {g : ℝ → M → M} (hg : IsFlow ξ g)

include h hg

/-- The cones at the points of the orbits. -/
theorem scatter_cone_orbit [IsFiniteMeasure ν] (hc : c ≠ ⊤) (hπ : Rand ν k 1 c π) :
    Scatter I (ν.prod π) ν fun (p : ℝ) (w : M × M) => cone k ρ (coo k 1 w.2) (g p w.1) :=
  (scatter_cone hk hρ hI hμ hν hc hπ).comp (fun _ : ℝ => ()) (φ := fun p => Prod.map (g p) id)
    fun p => (flow_pres h hν hg p).prod (MeasurePreserving.id π)

/-- **The unit loops through a random point are spread out.** -/
theorem scatter_leg [IsFiniteMeasure ν] (hc : c ≠ ⊤) (hπ : Rand ν k 1 c π) :
    Scatter I (ν.prod π) ν fun (p : Icc (0 : ℝ) 1) (w : M × M) =>
      legLoop g (cone k ρ (coo k 1 w.2)) p w.1 := by
  have h1 : Scatter I (ν.prod π) ν fun (p : Icc (0 : ℝ) 1) (w : M × M) => orb g p w.1 :=
    ((fam_orbit h hν hg (k.symm 0)).scatter ⟨1, by simp, fun p t _ A hA => by
      rw [one_mul]
      exact ((flow_pres h hν hg _).measure_preimage hA.nullMeasurableSet).le⟩).comp
      (fun p => p) (φ := fun _ => Prod.fst) fun _ => measurePreserving_fst
  have h2 := scatter_cone_orbit hk hρ hI hμ hν h hg hc hπ
  have hcn := isPath_cone hk hρ
  refine h1.jn ((h2.comp (fun p : Icc (0 : ℝ) 1 => (p : ℝ)) (φ := fun _ => id)
    fun _ => MeasurePreserving.id _).jn ((scatter_cone hk hρ hI hμ hν hc hπ).comp
      (fun _ : Icc (0 : ℝ) 1 => ()) (φ := fun _ => id) fun _ => MeasurePreserving.id _).rev
        fun p w => ?_) fun p w => ?_
  · simp only [id]
    rw [(hcn _ _).2.1, rev, sub_zero, (hcn _ _).2.1]
  · rw [jn_left _ _ (by norm_num), mul_zero, (hcn _ _).1, orb, mul_one]

/-- **The cones of the end loops through a random point are spread out.** -/
theorem scatter_end [IsFiniteMeasure ν] (hc : c ≠ ⊤) (hπ : Rand ν k 1 c π) :
    Scatter I (ν.prod π) ν fun (T : ℝ) (w : M × M) => jn (cone k ρ (coo k 1 w.2) w.1)
      (rev 1 (cone k ρ (coo k 1 w.2) (g T w.1))) := by
  have h2 := scatter_cone_orbit hk hρ hI hμ hν h hg hc hπ
  have hcn := isPath_cone hk hρ
  refine ((scatter_cone hk hρ hI hμ hν hc hπ).comp (fun _ : ℝ => ()) (φ := fun _ => id)
    fun _ => MeasurePreserving.id _).jn h2.rev fun T w => ?_
  simp only [id]
  rw [(hcn _ _).2.1, rev, sub_zero, (hcn _ _).2.1]

end

end MathlibExt.KhesinClosed
