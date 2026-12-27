import QOU.Transcendental.MathlibExt.KhesinClosed.LinkStable
import Mathlib.Topology.ContinuousMap.SecondCountableSpace

/-!
# The linking number is a measurable function of the loops

Let `X(x)` and `Y(y)` be loops that depend measurably on `x` and `y` at each time. Then the pairs
`(x, y)` for which the loops do not meet form a measurable set (`measurableSet_apart`), and so do
the pairs for which the loops have the linking number `n` (`measurableSet_link`).

Archimedean step: T1 the space of loops is separable
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {M : Type*} [MetricSpace M] {Z : Type*} [MeasurableSpace Z]

/-- The rational times in the unit interval. -/
def ratTimes : Set ℝ := Icc 0 1 ∩ range ((↑) : ℚ → ℝ)

lemma countable_ratTimes : ratTimes.Countable := (countable_range _).mono inter_subset_right

lemma icc_subset_closure_ratTimes : Icc (0 : ℝ) 1 ⊆ closure ratTimes := by
  have h1 : Icc (0 : ℝ) 1 ⊆ closure (Ioo 0 1) := by rw [closure_Ioo zero_ne_one]
  refine h1.trans (closure_minimal ?_ isClosed_closure)
  exact (Rat.isDenseEmbedding_coe_real.dense.open_subset_closure_inter isOpen_Ioo).trans
    (closure_mono (inter_subset_inter_left _ Ioo_subset_Icc_self))

/-- A closed condition on a time holds on the interval if it holds at rational times. -/
lemma forall_icc_of_rat {f g : ℝ → ℝ} (hf : ContinuousOn f (Icc 0 1))
    (hg : ContinuousOn g (Icc 0 1))
    (h : ∀ s ∈ ratTimes, f s ≤ g s) : ∀ s ∈ Icc (0 : ℝ) 1, f s ≤ g s := fun s hs => by
  have h1 : s ∈ closure ratTimes := icc_subset_closure_ratTimes hs
  have h2 : (𝓝[ratTimes] s).NeBot := mem_closure_iff_nhdsWithin_neBot.1 h1
  haveI : (𝓝[Icc 0 1 ∩ range ((↑) : ℚ → ℝ)] s).NeBot := h2
  exact le_of_tendsto_of_tendsto ((hf s hs).mono_left (nhdsWithin_mono _ inter_subset_left))
    ((hg s hs).mono_left (nhdsWithin_mono _ inter_subset_left))
      (eventually_mem_nhdsWithin.mono h)

lemma contOn_dist {S : Type*} [TopologicalSpace S] {A : Set S} {f g : S → M} (hf : ContinuousOn f A)
    (hg : ContinuousOn g A) : ContinuousOn (fun s => dist (f s) (g s)) A :=
  continuous_dist.comp_continuousOn (hf.prodMk hg)

lemma exists_dist_le {a b : ℝ → M} (ha : ContinuousOn a (Icc 0 1)) (hb : ContinuousOn b (Icc 0 1))
    (h : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, a s ≠ b t) :
    ∃ n : ℕ, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, 1 / ((n : ℝ) + 1) ≤ dist (a s) (b t) := by
  have hc : ContinuousOn (fun p : ℝ × ℝ => dist (a p.1) (b p.2)) (Icc 0 1 ×ˢ Icc 0 1) :=
    contOn_dist (ha.comp (f := Prod.fst) continuousOn_fst fun p hp => hp.1)
      (hb.comp (f := Prod.snd) continuousOn_snd fun p hp => hp.2)
  obtain ⟨p, hp, h1⟩ := (isCompact_Icc.prod isCompact_Icc).exists_isMinOn
    ⟨(0, 0), ⟨le_rfl, zero_le_one⟩, ⟨le_rfl, zero_le_one⟩⟩ hc
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.2 (h _ hp.1 _ hp.2))
  exact ⟨n, fun s hs t ht => hn.le.trans (h1 (show (s, t) ∈ _ from ⟨hs, ht⟩))⟩

variable [MeasurableSpace M] [BorelSpace M] [SecondCountableTopology M]

/-- The pairs of curves that do not meet form a measurable set. -/
lemma measurableSet_apart {X Y : Z → ℝ → M} (hX : ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => X z t)
    (hY : ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => Y z t)
    (cX : ∀ z, ContinuousOn (X z) (Icc 0 1)) (cY : ∀ z, ContinuousOn (Y z) (Icc 0 1)) :
    MeasurableSet {z | ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, X z s ≠ Y z t} := by
  have h1 : {z | ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, X z s ≠ Y z t} =
      ⋃ n : ℕ, ⋂ s ∈ ratTimes, ⋂ t ∈ ratTimes, {z | 1 / ((n : ℝ) + 1) ≤ dist (X z s) (Y z t)} := by
    ext z
    simp only [mem_setOf_eq, mem_iUnion, mem_iInter]
    refine ⟨fun h => ?_, fun ⟨n, h⟩ s hs t ht e => ?_⟩
    · obtain ⟨n, hn⟩ := exists_dist_le (cX z) (cY z) h
      exact ⟨n, fun s hs t ht => hn s hs.1 t ht.1⟩
    · have h2 : ∀ s ∈ ratTimes, ∀ t ∈ Icc (0 : ℝ) 1, 1 / ((n : ℝ) + 1) ≤ dist (X z s) (Y z t) :=
        fun s hs => forall_icc_of_rat continuousOn_const (contOn_dist continuousOn_const (cY z))
            (h s hs)
      have h3 := forall_icc_of_rat (f := fun _ => 1 / ((n : ℝ) + 1)) (g := fun s =>
        dist (X z s) (Y z t)) continuousOn_const (contOn_dist (cX z) continuousOn_const)
          (fun s hs => h2 s hs t ht) s hs
      beta_reduce at h3
      rw [e, dist_self] at h3
      exact absurd h3 (not_le.2 (by positivity))
  rw [h1]
  exact MeasurableSet.iUnion fun n => MeasurableSet.biInter countable_ratTimes fun s hs =>
    MeasurableSet.biInter countable_ratTimes fun t ht =>
      measurableSet_le measurable_const ((hX s hs.1).dist (hY t ht.1))

/-- The curves that are uniformly near a given curve. -/
lemma measurableSet_near {X : Z → ℝ → M} (hX : ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => X z t)
    (cX : ∀ z, ContinuousOn (X z) (Icc 0 1)) {a : ℝ → M} (ha : ContinuousOn a (Icc 0 1)) (δ : ℝ) :
    MeasurableSet {z | ∀ s ∈ Icc (0 : ℝ) 1, dist (X z s) (a s) ≤ δ} := by
  have h1 : {z | ∀ s ∈ Icc (0 : ℝ) 1, dist (X z s) (a s) ≤ δ} =
      ⋂ s ∈ ratTimes, {z | dist (X z s) (a s) ≤ δ} := by
    ext z
    simp only [mem_setOf_eq, mem_iInter]
    exact ⟨fun h s hs => h s hs.1, forall_icc_of_rat (contOn_dist (cX z) ha) continuousOn_const⟩
  rw [h1]
  exact MeasurableSet.biInter countable_ratTimes fun s hs =>
    measurableSet_le ((hX s hs.1).dist measurable_const) measurable_const

omit [MeasurableSpace M] [BorelSpace M] in
/-- A set of continuous curves has a countable dense subset. -/
lemma exists_countable_near (S : Set (ℝ → M)) (hS : ∀ a ∈ S, ContinuousOn a (Icc 0 1)) :
    ∃ D ⊆ S, D.Countable ∧ ∀ a ∈ S, ∀ δ > 0, ∃ a' ∈ D, ∀ s ∈ Icc (0 : ℝ) 1,
      dist (a s) (a' s) < δ := by
  let φ : S → C(Icc (0 : ℝ) 1, M) := fun a =>
    ⟨(Icc (0 : ℝ) 1).restrict a.1, (hS a.1 a.2).restrict⟩
  obtain ⟨T, hT, hTc, hTd⟩ := TopologicalSpace.IsSeparable.exists_countable_dense_subset
    (s := range φ) (TopologicalSpace.IsSeparable.of_separableSpace _)
  choose ψ hψ using fun f : T => hT f.2
  refine ⟨range fun f => (ψ f : ℝ → M), ?_, haveI := hTc.to_subtype; countable_range _, fun a ha δ
      hδ => ?_⟩
  · rintro _ ⟨f, rfl⟩; exact (ψ f).2
  · obtain ⟨f, hf, h1⟩ := Metric.mem_closure_iff.1 (hTd ⟨⟨a, ha⟩, rfl⟩) δ hδ
    refine ⟨_, ⟨⟨f, hf⟩, rfl⟩, fun s hs => ?_⟩
    have h2 := (ContinuousMap.dist_apply_le_dist (⟨s, hs⟩ : Icc (0 : ℝ) 1)).trans_lt h1
    have h3 := hψ ⟨f, hf⟩
    simp only at h3
    rw [← h3] at h2
    exact h2

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  [ChartedSpace H M] [IsManifold I ∞ M] [CompactSpace M] [SimplyConnectedSpace M]
  {μ : ThreeForm I M}

/-- **The pairs of loops with the linking number `n` form a measurable set.** -/
theorem measurableSet_link (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) {X Y : Z → ℝ → M}
    (hX : ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => X z t)
    (hY : ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => Y z t)
    (lX : ∀ z, IsLoop I (X z)) (lY : ∀ z, IsLoop I (Y z)) (n : ℤ) :
    MeasurableSet {z | Link μ (X z) (Y z) n} := by
  have cont : ∀ a : ℝ → M, IsLoop I a → ContinuousOn a (Icc 0 1) := fun a ha =>
    continuousOn_of_piecewise ha.piecewise
  obtain ⟨D, hD, hDc, hDd⟩ := exists_countable_near {a : ℝ → M | IsLoop I a} cont
  have hpos : ∀ j : ℕ, (0 : ℝ) < 1 / ((j : ℝ) + 1) / 3 := fun j => by positivity
  choose δ hδ hst using fun j => link_stable hI hμ (hpos j)
  let η : ℕ → ℝ := fun j => min (δ j) (1 / ((j : ℝ) + 1) / 3) / 2
  have hη : ∀ j, 0 < η j := fun j => half_pos (lt_min (hδ j) (hpos j))
  have hη1 : ∀ j, η j < δ j := fun j =>
    (half_lt_self (lt_min (hδ j) (hpos j))).trans_le (min_le_left _ _)
  have hη2 : ∀ j, η j < 1 / ((j : ℝ) + 1) / 3 := fun j =>
    (half_lt_self (lt_min (hδ j) (hpos j))).trans_le (min_le_right _ _)
  -- near loops have the same linking number
  have key : ∀ (j : ℕ) (a a' b b' : ℝ → M), IsLoop I a → IsLoop I a' → IsLoop I b → IsLoop I b' →
      (∀ s ∈ Icc (0 : ℝ) 1, dist (a s) (a' s) ≤ η j) →
      (∀ s ∈ Icc (0 : ℝ) 1, dist (b s) (b' s) ≤ η j) → (∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1,
        1 / ((j : ℝ) + 1) ≤ dist (a s) (b t)) → ∀ n, Link μ a b n → Link μ a' b' n := by
    intro j a a' b b' ha ha' hb hb' haa hbb hab n hn
    have d1 : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1,
        1 / ((j : ℝ) + 1) / 3 ≤ dist (a' s) (b t) := fun s hs t ht => by
      linarith [haa s hs, hab s hs t ht, dist_triangle (a s) (a' s) (b t), hη2 j, hpos j]
    have d2 : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, 0 < dist (a' s) (b' t) :=
      fun s hs t ht => by
        have := haa s hs
        have h1 := hbb t ht
        rw [dist_comm] at h1
        linarith [hab s hs t ht, dist_triangle4 (a s) (a' s) (b' t) (b t), hη2 j, hpos j]
    obtain ⟨n₁, hn₁⟩ := exists_link hI hμ ha' hb fun s hs t ht =>
      dist_pos.1 ((hpos j).trans_le (d1 s hs t ht))
    obtain ⟨n₂, hn₂⟩ := exists_link hI hμ ha' hb' fun s hs t ht => dist_pos.1 (d2 s hs t ht)
    have e1 := hst j a a' b ha ha' hb (fun s hs => (haa s hs).trans_lt (hη1 j))
      (fun s hs t ht => le_trans (by linarith [hpos j]) (hab s hs t ht)) n n₁ hn hn₁
    have e2 := hst j b b' a' hb hb' ha' (fun s hs => (hbb s hs).trans_lt (hη1 j))
      (fun s hs t ht => (d1 t ht s hs).trans_eq (dist_comm _ _)) n₁ n₂ (hn₁.symm hI hμ ha' hb)
        (hn₂.symm hI hμ ha' hb')
    rw [e1, e2]; exact hn₂
  have h1 : {z | Link μ (X z) (Y z) n} = ⋃ (j : ℕ), ⋃ a ∈ D, ⋃ b ∈ D,
      {z | (∀ s ∈ Icc (0 : ℝ) 1, dist (X z s) (a s) ≤ η j) ∧
        (∀ s ∈ Icc (0 : ℝ) 1, dist (Y z s) (b s) ≤ η j) ∧ (∀ s ∈ Icc (0 : ℝ) 1,
          ∀ t ∈ Icc (0 : ℝ) 1, 1 / ((j : ℝ) + 1) ≤ dist (a s) (b t)) ∧ Link μ a b n} := by
    ext z
    simp only [mem_setOf_eq, mem_iUnion, exists_prop]
    constructor
    · intro hz
      obtain ⟨i, hi⟩ := exists_dist_le (cont _ (lX z)) (cont _ (lY z)) hz.1
      obtain ⟨j, hj⟩ : ∃ j : ℕ, (1 : ℝ) / ((j : ℝ) + 1) = 1 / ((i : ℝ) + 1) / 3 :=
        ⟨3 * i + 2, by push_cast; field_simp; ring⟩
      obtain ⟨a, haD, ha⟩ := hDd _ (lX z) _ (hη j)
      obtain ⟨b, hbD, hb⟩ := hDd _ (lY z) _ (hη j)
      have hab : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1,
          1 / ((j : ℝ) + 1) ≤ dist (a s) (b t) := fun s hs t ht => by
        have e1 := hb t ht
        rw [dist_comm] at e1
        linarith [hi s hs t ht, ha s hs, dist_triangle4 (X z s) (a s) (b t) (Y z t), hη2 j, hpos j]
      refine ⟨j, a, haD, b, hbD, fun s hs => (ha s hs).le, fun s hs => (hb s hs).le, hab, ?_⟩
      refine key j _ _ _ _ (lX z) (hD haD) (lY z) (hD hbD) (fun s hs => (ha s hs).le)
        (fun s hs => (hb s hs).le) (fun s hs t ht => ?_) n hz
      refine le_trans ?_ (hi s hs t ht)
      rw [hj]; have : (0 : ℝ) < 1 / ((i : ℝ) + 1) := by positivity
      linarith
    · rintro ⟨j, a, ha, b, hb, h2, h3, h4, h5⟩
      exact key j _ _ _ _ (hD ha) (lX z) (hD hb) (lY z)
        (fun s hs => (dist_comm _ _).trans_le (h2 s hs))
          (fun s hs => (dist_comm _ _).trans_le (h3 s hs)) h4 n h5
  rw [h1]
  refine MeasurableSet.iUnion fun j => MeasurableSet.biUnion hDc fun a ha =>
    MeasurableSet.biUnion hDc fun b hb => ?_
  exact (measurableSet_near hX (fun z => cont _ (lX z)) (cont _ (hD ha)) _).inter
    ((measurableSet_near hY (fun z => cont _ (lY z)) (cont _ (hD hb)) _).inter
      ((MeasurableSet.const _).inter (MeasurableSet.const _)))

end MathlibExt.KhesinClosed
