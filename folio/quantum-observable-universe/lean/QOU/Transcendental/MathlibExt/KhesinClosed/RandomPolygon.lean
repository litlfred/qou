import QOU.Transcendental.MathlibExt.KhesinClosed.RandomPolygon.NetAeEdgesMiss

/-!
# Random polygons

Let `x j` be points on a closed manifold with charts around them (`Net`). Independent random points
`v j` near the points `x j` are the vertices of a closed polygon `pol`, whose edges are segments of
the charts. A given curve is almost surely missed by the polygon (`ae_edges_miss`), and the mean of
the double integral of the kernel `1/r²` over the polygon and the curve is bounded, uniformly in
the curve (`mean_dbl_edge`).

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ProbabilityTheory
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

section random

variable [CompactSpace M] [IsManifold I ∞ M] [MeasurableSpace M] [BorelSpace M]
  {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]
  (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν)
  {K : ℕ} {hK : 0 < K} {d δ ε : ℝ} {x : Fin K → M}
  {l κ : Fin K → OpenPartialHomeomorph M R3} {ρ ρ' : Fin K → ℝ} (N : Net I hK d δ ε x l κ ρ ρ')
include hI hμ hν N

omit [CompactSpace M] in
/-- **The kernel along the random polygon** and a curve, in the mean. -/
theorem Net.mean_dbl_edge {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (R : ℝ) :
    ∃ D : ℝ≥0∞, D ≠ ⊤ ∧ ∀ e : ℝ → M, ContinuousOn e (Icc 0 1) → ∀ j,
      Measurable (fun v => dbl k R (edgeP hK l ρ v j) e) ∧
        ∫⁻ v, dbl k R (edgeP hK l ρ v j) e ∂(ranV ν x δ) ≤ D := by
  haveI := N.prob hI hμ hν
  haveI : IsProbabilityMeasure (ranV ν x δ) := by unfold ranV; infer_instance
  choose D hD h using fun j => mean_kap_edge hI hμ hν (N.hl j) (N.ρ0 j)
    (N.const_ne_top hI hμ hν) hk R
  refine ⟨∑ j, D j, ENNReal.sum_ne_top.2 fun j _ => hD j, fun e he j => ?_⟩
  have hem : Measurable fun t => e (cut t) :=
    (he.comp_continuous (by unfold cut; fun_prop) cut_mem).measurable
  let F : ((Fin K → M) × ℝ) × ℝ → ℝ≥0∞ := fun p =>
    kap k R (edgeP hK l ρ p.1.1 j (cut p.1.2)) (e (cut p.2))
  have hcut : Measurable cut := by unfold cut; fun_prop
  have hF : Measurable F := by
    have h1 : Measurable fun p : ((Fin K → M) × ℝ) × ℝ =>
        ((p.1.1 j, p.1.1 (wrap K hK (j + 1))), cut p.1.2) :=
      (((measurable_pi_apply j).comp (measurable_fst.comp measurable_fst)).prodMk
        ((measurable_pi_apply _).comp (measurable_fst.comp measurable_fst))).prodMk
          (hcut.comp (measurable_snd.comp measurable_fst))
    exact (measurable_kap k R).comp (((measurable_edge (N.hl j) (ρ j)).comp h1).prodMk
      (hem.comp measurable_snd))
  have hG : Measurable fun p : (Fin K → M) × ℝ => ∫⁻ t in Icc (0 : ℝ) 1, F (p, t) :=
    hF.lintegral_prod_right'
  have e1 : ∀ v, dbl k R (edgeP hK l ρ v j) e = ∫⁻ s in Icc (0 : ℝ) 1, ∫⁻ t in Icc (0 : ℝ) 1,
      F ((v, s), t) := fun v => dbl_cut k R _ _
  refine ⟨by simp_rw [e1]; exact hG.lintegral_prod_right', ?_⟩
  simp_rw [e1]
  rw [lintegral_lintegral_swap hG.aemeasurable]
  have h2 : ∀ s, ∫⁻ v, (∫⁻ t in Icc (0 : ℝ) 1, F ((v, s), t)) ∂(ranV ν x δ) ≤ ∑ j, D j :=
      fun s => by
    have hF2 : Measurable fun p : (Fin K → M) × ℝ => F ((p.1, s), p.2) :=
      hF.comp ((measurable_fst.prodMk measurable_const).prodMk measurable_snd)
    rw [lintegral_lintegral_swap hF2.aemeasurable]
    refine (lintegral_mono fun t => ?_).trans (b := ∫⁻ _ in Icc (0 : ℝ) 1, ∑ j, D j) (by simp)
    have hk2 : Measurable fun v : M × M => kap k R (cseg (l j) (coo (l j) (ρ j) v.1)
        (coo (l j) (ρ j) v.2) (cut s)) (e (cut t)) :=
      (measurable_kap k R).comp (((measurable_edge (N.hl j) (ρ j)).comp
        (measurable_id.prodMk measurable_const)).prodMk measurable_const)
    exact ((map_pair (m := fun j => ν[|Metric.ball (x j) δ])
      (wrap_ne hK N.two j)).lintegral_comp hk2).trans_le
        ((h j _ _ inferInstance inferInstance
      (rand_ball x δ j _ _ (N.ball_l j)) (rand_ball x δ _ _ _ (N.ball_l' j)) _ _ (cut_mem s)).trans
        (Finset.single_le_sum (f := D) (fun _ _ => zero_le _) (Finset.mem_univ j)))
  exact (lintegral_mono fun s => h2 s).trans (by simp)

end random

end

end MathlibExt.KhesinClosed
