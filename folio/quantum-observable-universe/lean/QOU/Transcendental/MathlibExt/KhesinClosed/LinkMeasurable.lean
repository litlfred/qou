import QOU.Transcendental.MathlibExt.KhesinClosed.LinkMeasurable.ExistsCountableNear

/-!
# The linking number is a measurable function of the loops

Let `X(x)` and `Y(y)` be loops that depend measurably on `x` and `y` at each time. Then the pairs
`(x, y)` for which the loops do not meet form a measurable set (`measurableSet_apart`), and so do
the pairs for which the loops have the linking number `n` (`measurableSet_link`).

Archimedean step: T1 measurableSet_link space of loops is separable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {M : Type*} [MetricSpace M] {Z : Type*} [MeasurableSpace Z]
variable [MeasurableSpace M] [BorelSpace M] [SecondCountableTopology M]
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
