import QOU.Transcendental.MathlibExt.KhesinClosed.RandomMiss
import Mathlib.Probability.Independence.Basic
import Mathlib.Probability.ConditionalProbability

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

/-- Two coordinates of a product measure. -/
lemma map_pair {ι X : Type*} [Fintype ι] [MeasurableSpace X] {m : ι → Measure X}
    [∀ i, IsProbabilityMeasure (m i)] {i j : ι} (hij : i ≠ j) :
    MeasurePreserving (fun v : ι → X => (v i, v j)) (Measure.pi m) ((m i).prod (m j)) := by
  have h1 : iIndepFun (fun i (v : ι → X) => v i) (Measure.pi m) :=
    iIndepFun_pi (X := fun _ => id) fun i => aemeasurable_id
  have h2 := (indepFun_iff_map_prod_eq_prod_map_map (measurable_pi_apply i).aemeasurable
    (measurable_pi_apply j).aemeasurable).1 (h1.indepFun hij)
  refine ⟨(measurable_pi_apply i).prodMk (measurable_pi_apply j), h2.trans ?_⟩
  rw [(measurePreserving_eval m i).map_eq, (measurePreserving_eval m j).map_eq]

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

variable (I) in
/-- Charts `l j` and `κ j` around the points `x j` of a closed chain. -/
structure Net {K : ℕ} (hK : 0 < K) (d δ ε : ℝ) (x : Fin K → M)
    (l κ : Fin K → OpenPartialHomeomorph M R3) (ρ ρ' : Fin K → ℝ) : Prop where
  two : 2 ≤ K
  pos : 0 < δ
  le : δ ≤ ε
  hl : ∀ j, SmoothChart I (l j)
  hκ : ∀ j, SmoothChart I (κ j)
  lx : ∀ j, ∃ x₀, InChart I (l j) x₀
  κx : ∀ j, ∃ x₀, InChart I (κ j) x₀
  lb : ∀ j, Metric.ball (x j) d ⊆ chartCBall (l j) (ρ j)
  κb : ∀ j, Metric.ball (x j) δ ⊆ chartCBall (κ j) (ρ' j)
  κs : ∀ j, (κ j).source ⊆ Metric.ball (x j) ε
  adj : ∀ j : Fin K, dist (x (wrap K hK (j + 1))) (x j) + ε ≤ d

/-- The edges of the polygon with the vertices `v j`. -/
def edgeP {K : ℕ} (hK : 0 < K) (l : Fin K → OpenPartialHomeomorph M R3) (ρ : Fin K → ℝ)
    (v : Fin K → M) (j : Fin K) : ℝ → M :=
  cseg (l j) (coo (l j) (ρ j) (v j)) (coo (l j) (ρ j) (v (wrap K hK (j + 1))))

/-- The closed polygon with the vertices `v j`. -/
def pol {K : ℕ} (hK : 0 < K) (l : Fin K → OpenPartialHomeomorph M R3) (ρ : Fin K → ℝ)
    (v : Fin K → M) : ℝ → M := poly hK (edgeP hK l ρ v)

/-- The law of the vertices. -/
def ranV [MeasurableSpace M] {K : ℕ} (ν : Measure M) (x : Fin K → M) (δ : ℝ) :
    Measure (Fin K → M) := Measure.pi fun j => ν[|Metric.ball (x j) δ]

namespace Net

variable {K : ℕ} {hK : 0 < K} {d δ ε : ℝ} {x : Fin K → M}
  {l κ : Fin K → OpenPartialHomeomorph M R3} {ρ ρ' : Fin K → ℝ} (N : Net I hK d δ ε x l κ ρ ρ')

include N

lemma εd (j : Fin K) : ε ≤ d := by
  have h1 : 0 ≤ dist (x (wrap K hK (j + 1))) (x j) := dist_nonneg
  linarith [N.adj j]

lemma ball_l (j : Fin K) : Metric.ball (x j) δ ⊆ chartCBall (l j) (ρ j) :=
  (Metric.ball_subset_ball (N.le.trans (N.εd j))).trans (N.lb j)

lemma ball_l' (j : Fin K) : Metric.ball (x (wrap K hK (j + 1))) δ ⊆ chartCBall (l j) (ρ j) :=
  (Metric.ball_subset_ball' (by linarith [N.adj j, N.le])).trans (N.lb j)

lemma ρ0 (j : Fin K) : 0 ≤ ρ j :=
  (nrm_nonneg _).trans (N.ball_l j (Metric.mem_ball_self N.pos)).2

lemma ρ0' (j : Fin K) : 0 ≤ ρ' j :=
  (nrm_nonneg _).trans (N.κb j (Metric.mem_ball_self N.pos)).2

lemma ne (j : Fin K) : j ≠ wrap K hK (j + 1) := fun h => by
  have h2 := N.two
  have h1 := congrArg Fin.val h
  rcases Nat.lt_or_ge (j + 1 : ℕ) K with h3 | h3
  · rw [wrap_of_lt hK h3] at h1; simp at h1
  · rw [wrap, dif_neg (not_lt.2 h3)] at h1
    have := j.2; simp at h1; omega

lemma edge_in (v : Fin K → M) (j : Fin K) : ∀ t ∈ Icc (0 : ℝ) 1,
    edgeP hK l ρ v j t ∈ chartCBall (l j) (ρ j) := fun t ht =>
  ⟨(N.hl j).symm_mem _, by
    change nrm (l j (cseg _ _ _ t)) ≤ _
    rw [chart_cseg (N.hl j).target]
    exact nrm_segment_le (nrm_coo (N.ρ0 j) _) (nrm_coo (N.ρ0 j) _) ht⟩

lemma edge_speed (v : Fin K → M) (j : Fin K) (t : ℝ) :
    nrm (deriv (fun t => l j (edgeP hK l ρ v j t)) t) ≤ 2 * ρ j := by
  rw [edgeP, deriv_cseg (N.hl j).target, sub_eq_add_neg]
  refine (nrm_add_le _ _).trans ?_
  rw [nrm_neg]
  linarith [nrm_coo (k := l j) (N.ρ0 j) (v j), nrm_coo (k := l j) (N.ρ0 j) (v (wrap K hK (j + 1)))]

lemma edge_smooth (v : Fin K → M) (j : Fin K) : PiecewiseC1 I (edgeP hK l ρ v j) 1 :=
  piecewiseC1_cseg (N.hl j) _ _

variable {v : Fin K → M} (hv : ∀ j, v j ∈ Metric.ball (x j) δ)

include hv

lemma edge_zero (j : Fin K) : edgeP hK l ρ v j 0 = v j := by
  rw [edgeP, cseg_zero, symm_coo (N.ball_l j (hv j))]

lemma edge_one (j : Fin K) : edgeP hK l ρ v j 1 = v (wrap K hK (j + 1)) := by
  rw [edgeP, cseg_one, symm_coo (N.ball_l' j (hv _))]

lemma edge_fit (j : Fin K) : edgeP hK l ρ v j 1 = edgeP hK l ρ v (wrap K hK (j + 1)) 0 := by
  rw [N.edge_one hv, N.edge_zero hv]

lemma isLoop_pol : IsLoop I (pol hK l ρ v) := isLoop_poly hK (N.edge_smooth v) (N.edge_fit hv)

lemma pol_piece (j : Fin K) : ∀ s ∈ Icc (0 : ℝ) 1,
    piece (pol hK l ρ v) (grid K j) (grid K (j + 1)) s = edgeP hK l ρ v j s :=
  poly_piece hK (N.edge_fit hv) j

lemma pol_grid (j : Fin K) : pol hK l ρ v (grid K j) = v j := by
  rw [← piece_zero (pol hK l ρ v) (grid K j) (grid K (j + 1)),
    N.pol_piece hv j 0 ⟨le_rfl, zero_le_one⟩, N.edge_zero hv]

omit N in
lemma pol_apart (N : Net I hK d δ ε x l κ ρ ρ') {e : ℝ → M}
    (h : ∀ j, Apart e (edgeP hK l ρ v j)) : Apart e (pol hK l ρ v) := fun s hs =>
  forall_of_pieces hK (p := fun z => e s ≠ z) fun j hj t ht => by
    rw [N.pol_piece hv ⟨j, hj⟩ t ht]; exact h ⟨j, hj⟩ s hs t ht

end Net

section

/-- The laws of the vertices are at most a constant times the volume. -/
lemma rand_ball [MeasurableSpace M] [BorelSpace M] {ν : Measure M} {K : ℕ} (x : Fin K → M) (δ : ℝ)
    (j : Fin K) : ∀ (k : OpenPartialHomeomorph M R3) (r : ℝ),
    Metric.ball (x j) δ ⊆ chartCBall k r →
      Rand ν k r (∑ j, (ν (Metric.ball (x j) δ))⁻¹) (ν[|Metric.ball (x j) δ]) := fun k r h => by
  have hm : MeasurableSet (Metric.ball (x j) δ) := Metric.isOpen_ball.measurableSet
  refine ⟨fun A hA => ?_, ?_⟩
  · rw [cond_apply hm]
    exact mul_le_mul' (Finset.single_le_sum (f := fun j => (ν (Metric.ball (x j) δ))⁻¹)
      (fun _ _ => zero_le _) (Finset.mem_univ j)) (measure_mono inter_subset_right)
  · filter_upwards [ae_cond_mem hm] with y hy using h hy

end

section random

variable [CompactSpace M] [IsManifold I ∞ M] [MeasurableSpace M] [BorelSpace M]
  {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]
  (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν)
  {K : ℕ} {hK : 0 < K} {d δ ε : ℝ} {x : Fin K → M}
  {l κ : Fin K → OpenPartialHomeomorph M R3} {ρ ρ' : Fin K → ℝ} (N : Net I hK d δ ε x l κ ρ ρ')

include hI hμ hν N

omit [CompactSpace M] [IsFiniteMeasure ν] in
lemma Net.ball_ne (j : Fin K) : ν (Metric.ball (x j) δ) ≠ 0 := fun h => by
  obtain ⟨C, hC, h1⟩ := exists_density_ge hI hμ hν (N.hl j) (ρ j + 1)
  have h2 := h1 _ (Metric.isOpen_ball (x := x j) (ε := δ)).measurableSet
  rw [h, mul_zero] at h2
  have h3 : IsOpen ((l j).symm ⁻¹' Metric.ball (x j) δ ∩ {z | nrm z < ρ j + 1}) :=
    (Metric.isOpen_ball.preimage (N.hl j).smooth_symm.continuous).inter
      (isOpen_lt continuous_nrm continuous_const)
  have h4 := N.ball_l j (Metric.mem_ball_self N.pos)
  have h5 : 0 < volume ((l j).symm ⁻¹' Metric.ball (x j) δ ∩ {z | nrm z < ρ j + 1}) :=
    h3.measure_pos _ ⟨l j (x j), by
      rw [mem_preimage, (l j).left_inv h4.1]; exact Metric.mem_ball_self N.pos,
      show nrm (l j (x j)) < ρ j + 1 from lt_of_le_of_lt h4.2 (lt_add_one _)⟩
  exact absurd (h5.trans_le ((measure_mono (inter_subset_inter_right _ fun z hz =>
    le_of_lt (show nrm z < ρ j + 1 from hz))).trans h2)) (lt_irrefl _)

omit [CompactSpace M] in
lemma Net.prob (j : Fin K) : IsProbabilityMeasure (ν[|Metric.ball (x j) δ]) :=
  cond_isProbabilityMeasure (N.ball_ne hI hμ hν j)

omit [CompactSpace M] [IsFiniteMeasure ν] in
lemma Net.const_ne_top : (∑ j, (ν (Metric.ball (x j) δ))⁻¹) ≠ ⊤ :=
  ENNReal.sum_ne_top.2 fun j _ => ENNReal.inv_ne_top.2 (N.ball_ne hI hμ hν j)

omit [CompactSpace M] in
/-- Almost surely, the vertices are near the points `x j`. -/
lemma Net.ae_good : ∀ᵐ v ∂(ranV ν x δ), ∀ j, v j ∈ Metric.ball (x j) δ := by
  haveI := N.prob hI hμ hν
  refine ae_all_iff.2 fun j => ?_
  have h1 : ∀ᵐ y ∂(ν[|Metric.ball (x j) δ]), y ∈ Metric.ball (x j) δ :=
    ae_cond_mem Metric.isOpen_ball.measurableSet
  exact (measurePreserving_eval _ j).quasiMeasurePreserving.ae h1

/-- **The random polygon misses a curve.** -/
theorem Net.ae_edges_miss {e : ℝ → M} (he : PiecewiseC1 I e 1) :
    ∀ᵐ v ∂(ranV ν x δ), ∀ j, Apart e (edgeP hK l ρ v j) := by
  haveI := N.prob hI hμ hν
  refine ae_all_iff.2 fun j => ?_
  exact (map_pair (m := fun j => ν[|Metric.ball (x j) δ]) (N.ne j)).quasiMeasurePreserving.ae
      (ae_edge_miss hI hμ hν (N.hl j)
    (N.const_ne_top hI hμ hν) (rand_ball x δ j _ _ (N.ball_l j)) (rand_ball x δ _ _ _ (N.ball_l' j))
        he)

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
    exact ((map_pair (m := fun j => ν[|Metric.ball (x j) δ]) (N.ne j)).lintegral_comp hk2).trans_le
        ((h j _ _ inferInstance inferInstance
      (rand_ball x δ j _ _ (N.ball_l j)) (rand_ball x δ _ _ _ (N.ball_l' j)) _ _ (cut_mem s)).trans
        (Finset.single_le_sum (f := D) (fun _ _ => zero_le _) (Finset.mem_univ j)))
  exact (lintegral_mono fun s => h2 s).trans (by simp)

end random

end

end MathlibExt.KhesinClosed
