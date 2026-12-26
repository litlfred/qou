import QOU.Transcendental.MathlibExt.KhesinClosed.ManifoldLiouville
import Mathlib.Topology.MetricSpace.HausdorffDimension
import Mathlib.MeasureTheory.Measure.Hausdorff

/-!
# An orbit almost never meets a given curve

`g` is the flow of a field with a potential on a closed `3`-manifold, and `b` a piecewise `C¹` curve.
The points whose orbit meets the curve form a null set (`orbit_meets_null`): they are the points
`g_{-s} (b t)`, a Lipschitz image of a set of the plane.

Archimedean step: T2 the Hausdorff dimension of a Lipschitz image
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- A Lipschitz image of a set of the plane is a null set of `ℝ³`. -/
lemma volume_lipschitz_image {f : ℝ × ℝ → E3} {s : Set (ℝ × ℝ)} {C : ℝ≥0}
    (hf : LipschitzOnWith C f s) : volume (f '' s) = 0 := by
  have h1 : dimH (f '' s) < ((3 : ℝ≥0) : ℝ≥0∞) := by
    refine (hf.dimH_image_le.trans (dimH_mono (subset_univ s))).trans_lt ?_
    rw [Real.dimH_univ_eq_finrank]
    simp
    norm_num
  have h2 : (Measure.hausdorffMeasure ((3 : ℝ≥0) : ℝ) : Measure E3) (f '' s) = 0 :=
    hausdorffMeasure_of_dimH_lt h1
  have h3 : ((3 : ℝ≥0) : ℝ) = (Module.finrank ℝ E3 : ℝ) := by simp
  rw [h3] at h2
  exact (Measure.absolutelyContinuous_isAddHaarMeasure volume
    (Measure.hausdorffMeasure (Module.finrank ℝ E3 : ℝ))) h2

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [MeasurableSpace M] [BorelSpace M]
  {μ : ThreeForm I M} {ν : Measure M}

/-- A set that is null in a chart is null. -/
lemma chart_null (hν : IsVolumeMeasure μ ν) (x₀ : M) {C : Set E3} (hC : volume C = 0) :
    ν ((extChartAt I x₀).source ∩ extChartAt I x₀ ⁻¹' C) = 0 := by
  have ho : IsOpen (extChartAt I x₀).source := isOpen_extChartAt_source x₀
  have hm : AEMeasurable (extChartAt I x₀) (ν.restrict (extChartAt I x₀).source) :=
    (continuousOn_extChartAt x₀).aemeasurable ho.measurableSet
  have h1 : (ν.restrict (extChartAt I x₀).source).map (extChartAt I x₀) C = 0 := by
    rw [hν x₀]
    refine ((withDensity_absolutelyContinuous _ _).trans Measure.absolutelyContinuous_restrict) hC
  have h2 := le_antisymm ((Measure.le_map_apply hm C).trans h1.le) (zero_le _)
  rwa [Measure.restrict_apply' ho.measurableSet, inter_comm] at h2

variable [IsManifold I ∞ M] [T2Space M] [CompactSpace M] {ξ : Field I M} {g : ℝ → M → M}

/-- The points whose orbit meets the curve `b` at a time in `T`. -/
def meets (g : ℝ → M → M) (b : ℝ → M) (T : Set ℝ) : Set M := {x | ∃ s, ∃ t ∈ T, g s x = b t}

omit [TopologicalSpace M] [ChartedSpace H M] [MeasurableSpace M] [BorelSpace M]
  [IsManifold I ∞ M] [T2Space M] [CompactSpace M] in
lemma meets_union (b : ℝ → M) (S T : Set ℝ) : meets g b (S ∪ T) = meets g b S ∪ meets g b T := by
  ext x
  simp only [meets, mem_setOf_eq, mem_union]
  constructor
  · rintro ⟨s, t, h | h, e⟩
    · exact Or.inl ⟨s, t, h, e⟩
    · exact Or.inr ⟨s, t, h, e⟩
  · rintro (⟨s, t, h, e⟩ | ⟨s, t, h, e⟩)
    · exact ⟨s, t, Or.inl h, e⟩
    · exact ⟨s, t, Or.inr h, e⟩

/-- Near one time of the curve. -/
lemma meets_null_near (h : IsFieldOn I μ ξ) (hν : IsVolumeMeasure μ ν) (hg : IsFlow ξ g)
    {b : ℝ → M} {a c : ℝ} (hb : ContMDiffOn 𝓘(ℝ, ℝ) I 1 b (Icc a c)) {t₀ : ℝ} (ht : t₀ ∈ Icc a c) :
    ∃ U ∈ 𝓝[Icc a c] t₀, ν (meets g b U) = 0 := by
  haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
  obtain ⟨r, Y, K, Ξ, G, w, F, V, hV, hx, hVs, ε, hε, hbox⟩ := exists_flow_box h hg (b t₀)
  set e := extChartAt I (b t₀)
  have hd : ContDiffWithinAt ℝ 1 (e ∘ b) (Icc a c) t₀ := by
    have := ((contMDiffOn_iff.1 hb).2 t₀ (b t₀))
    refine (this t₀ ⟨by simp, by simpa using ht, by simp⟩).mono_of_mem_nhdsWithin ?_ |>.congr_of_eventuallyEq
      (Eventually.of_forall fun _ => rfl) rfl
    have h1 : b ⁻¹' (extChartAt I (b t₀)).source ∈ 𝓝[Icc a c] t₀ :=
      (hb.continuousOn t₀ ht).preimage_mem_nhdsWithin (extChartAt_source_mem_nhds _)
    simpa using inter_mem self_mem_nhdsWithin h1
  obtain ⟨C, U, hU, hL⟩ := hd.exists_lipschitzOnWith (convex_Icc a c)
  have hbV : b ⁻¹' V ∈ 𝓝[Icc a c] t₀ :=
    (hb.continuousOn t₀ ht).preimage_mem_nhdsWithin (hV.mem_nhds hx)
  refine ⟨U ∩ b ⁻¹' V, inter_mem hU hbV, ?_⟩
  set W := U ∩ b ⁻¹' V
  let f : ℝ × ℝ → E3 := fun p => G p.1 (e (b p.2))
  have hf : LipschitzOnWith (Real.toNNReal Ξ + Real.toNNReal (Real.exp (K * ε)) * C) f
      (Ioo (-ε) ε ×ˢ W) := by
    refine LipschitzOnWith.of_dist_le_mul fun p hp q hq => ?_
    have d1 : dist (f p) (G q.1 (e (b p.2))) ≤ Real.toNNReal Ξ * dist p.1 q.1 :=
      (lipschitz_time F.flow.deriv F.flow.bound _).dist_le_mul p.1 q.1
    have d2 : dist (G q.1 (e (b p.2))) (f q) ≤ Real.toNNReal (Real.exp (K * ε)) *
        (C * dist p.2 q.2) := by
      refine ((lipschitz_space F.flow.zero F.flow.deriv F.flow.lipschitz q.1).dist_le_mul _ _).trans
        (mul_le_mul ?_ (hL.dist_le_mul _ hp.2.1 _ hq.2.1) dist_nonneg (by positivity))
      exact NNReal.coe_le_coe.2 (Real.toNNReal_le_toNNReal (Real.exp_le_exp.2
        (mul_le_mul_of_nonneg_left (abs_lt.2 hq.1).le K.2)))
    refine (dist_triangle _ (G q.1 (e (b p.2))) _).trans ((add_le_add d1 d2).trans ?_)
    have h1 : dist p.1 q.1 ≤ dist p q := le_max_left _ _
    have h2 : dist p.2 q.2 ≤ dist p q := le_max_right _ _
    push_cast
    rw [add_mul, mul_assoc]
    gcongr
  -- the points that reach the curve in a short time
  let N : Set M := {z | ∃ s, |s| < ε ∧ ∃ t ∈ W, g s z = b t}
  have hN : ν N = 0 := by
    refine measure_mono_null (fun z hz => ?_) (chart_null hν (b t₀) (volume_lipschitz_image hf))
    obtain ⟨s, hs, t, ht, hz⟩ := hz
    have hs' : |(-s)| < ε := by rwa [abs_neg]
    have h1 := hbox (b t) ht.2 (-s) hs'
    rw [← hz, flow_neg_cancel h hg] at h1
    refine ⟨h1.1, (-s, t), ⟨abs_lt.1 hs', ht⟩, ?_⟩
    simp only [f]
    rw [← hz]
    exact h1.2.1.symm
  refine measure_mono_null (t := ⋃ n : ℤ, g (n * (ε / 2)) ⁻¹' N) ?_
    (measure_iUnion_null fun n => (flow_pres h hν hg _).quasiMeasurePreserving.preimage_null hN)
  rintro x ⟨s, t, ht, hx⟩
  refine mem_iUnion.2 ⟨⌊s / (ε / 2)⌋, s - ⌊s / (ε / 2)⌋ * (ε / 2), ?_, t, ht, ?_⟩
  · have h2 : 0 < ε / 2 := by linarith
    have h3 := Int.floor_le (s / (ε / 2))
    have h4 := Int.lt_floor_add_one (s / (ε / 2))
    rw [le_div_iff₀ h2] at h3
    rw [div_lt_iff₀ h2] at h4
    rw [abs_lt]
    constructor <;> linarith
  · rw [← flow_add_manifold h hg, sub_add_cancel, hx]

/-- For a `C¹` curve. -/
lemma meets_null_Icc (h : IsFieldOn I μ ξ) (hν : IsVolumeMeasure μ ν) (hg : IsFlow ξ g)
    {b : ℝ → M} {a c : ℝ} (hb : ContMDiffOn 𝓘(ℝ, ℝ) I 1 b (Icc a c)) :
    ν (meets g b (Icc a c)) = 0 := by
  refine isCompact_Icc.induction_on (p := fun T => ν (meets g b T) = 0) ?_ ?_ ?_ ?_
  · simp [meets]
  · intro S T hST hT
    refine measure_mono_null (t := meets g b T) ?_ hT
    rintro x ⟨s, t, ht, e⟩
    exact ⟨s, t, hST ht, e⟩
  · intro S T hS hT
    rw [meets_union]
    exact measure_union_null hS hT
  · exact fun t ht => meets_null_near h hν hg hb ht

/-- **An orbit almost never meets a given curve.** -/
theorem orbit_meets_null (h : IsFieldOn I μ ξ) (hν : IsVolumeMeasure μ ν) (hg : IsFlow ξ g)
    {b : ℝ → M} {L : ℝ} (hb : PiecewiseC1 I b L) : ν (meets g b (Icc 0 L)) = 0 := by
  obtain ⟨S, hS⟩ := hb
  let Q : Set (ℚ × ℚ) := {q | 0 ≤ (q.1 : ℝ) ∧ (q.1 : ℝ) < q.2 ∧ (q.2 : ℝ) ≤ L ∧
    Disjoint (Ioo (q.1 : ℝ) q.2) (S : Set ℝ)}
  let P : Set ℝ := ({0, L} : Set ℝ) ∪ S
  have hP : P.Countable := ((countable_singleton L).insert 0).union S.countable_toSet
  have h1 : ∀ p : ℝ, ν (meets g b {p}) = 0 := fun p => by
    have h2 := meets_null_Icc h hν hg (b := fun _ => b p) (a := 0) (c := 1) contMDiffOn_const
    refine measure_mono_null ?_ h2
    rintro x ⟨s, t, rfl, e⟩
    exact ⟨s, 0, by simp, e⟩
  have h2 : ν (⋃ p ∈ P, meets g b {p}) = 0 := (measure_biUnion_null_iff hP).2 fun p _ => h1 p
  have h3 : ν (⋃ q ∈ Q, meets g b (Icc (q.1 : ℝ) q.2)) = 0 :=
    (measure_biUnion_null_iff (to_countable Q)).2 fun q hq =>
      meets_null_Icc h hν hg (hS _ _ hq.1 hq.2.1 hq.2.2.1 hq.2.2.2)
  refine measure_mono_null ?_ (measure_union_null h2 h3)
  rintro x ⟨s, t, ht, e⟩
  by_cases htP : t ∈ P
  · exact Or.inl (mem_iUnion₂.2 ⟨t, htP, s, t, rfl, e⟩)
  have h0 : 0 < t := lt_of_le_of_ne ht.1 fun h => htP (Or.inl (Or.inl h.symm))
  have hL : t < L := lt_of_le_of_ne ht.2 fun h => htP (Or.inl (Or.inr h))
  have hn : Ioo 0 L ∩ (S : Set ℝ)ᶜ ∈ 𝓝 t :=
    inter_mem (Ioo_mem_nhds h0 hL) (S.finite_toSet.isClosed.isOpen_compl.mem_nhds
      fun h => htP (Or.inr h))
  obtain ⟨u, v, ⟨hu, hv⟩, huv⟩ := mem_nhds_iff_exists_Ioo_subset.1 hn
  obtain ⟨q1, h4, h5⟩ := exists_rat_btwn hu
  obtain ⟨q2, h6, h7⟩ := exists_rat_btwn hv
  have hsub : Ioo (q1 : ℝ) q2 ⊆ Ioo u v := Ioo_subset_Ioo h4.le h7.le
  have g1 := (huv ⟨h4, h5.trans hv⟩).1
  have g2 := (huv ⟨hu.trans h6, h7⟩).1
  refine Or.inr (mem_iUnion₂.2 ⟨(q1, q2), ⟨g1.1.le, h5.trans h6, g2.2.le, ?_⟩, s, t,
    ⟨h5.le, h6.le⟩, e⟩)
  exact disjoint_left.2 fun z hz => (huv (hsub hz)).2

end

end MathlibExt.KhesinClosed
