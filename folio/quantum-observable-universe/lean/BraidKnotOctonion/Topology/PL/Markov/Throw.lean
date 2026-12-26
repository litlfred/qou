/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.Markov.ConvexFree
import BraidKnotOctonion.Topology.PL.Markov.Wing

set_option autoImplicit false

/-!
# Throwing the badly turning edges of a link

`Throw L a b l L'` : the edge `(a, b)` of `L` turns negatively, `l` is a fan on it that is compatible
with `L`, and `L'` is the result.

## What is a THEOREM here

* `Throw.exists_link` : a compatible fan can be carried out.
* `exists_throw` : every negatively turning edge can be thrown, avoiding any obstacle that leaves
  some axis points clear, with prescribed cut points and generic otherwise. No edge of the link may
  have turn `0`.
* `Throw.comm` : throws on two different edges whose fans meet only in the common point of the
  edges commute.
* `fan_wing` : the triangles of a fan form a wing.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology Filter

variable {a b a' b' c m p q r s t x z u₁ u₂ : Fin 3 → ℝ} {d d₁ η κ κ' ν : ℝ}
  {l l' l₁ l₂ : List ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {O O' S S' W Y Z : Set (Fin 3 → ℝ)}
  {H H' X : Set ℝ} {L L' L₁ L₂ M : PolygonalLink ℝ (Fin 3 → ℝ)}

/-- `L'` is `L` with the negatively turning edge `(a, b)` thrown across the axis by the fan `l`. -/
structure Throw (L : PolygonalLink ℝ (Fin 3 → ℝ)) (a b : Fin 3 → ℝ)
    (l : List ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (L' : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop where
  mem : (a, b) ∈ L.dedges
  bad : turn a b < 0
  ok : FanOK b a l
  off : ∀ e ∈ L.dedges, e ≠ (a, b) → FanOff (segment ℝ e.1 e.2) a l
  eq : L'.dedges = (L.dedges \ {(a, b)}) ∪ fanEdges a l

/-- **A compatible fan can be carried out.** -/
theorem Throw.exists_link (h : (a, b) ∈ L.dedges) (h1 : turn a b < 0) (h2 : FanOK b a l)
    (h3 : ∀ e ∈ L.dedges, e ≠ (a, b) → FanOff (segment ℝ e.1 e.2) a l) : ∃ L', Throw L a b l L' := by
  obtain ⟨L', -, h'⟩ := h2.exists_link h h3
  exact ⟨L', h, h1, h2, h3, h'⟩

lemma Throw.deltaEquiv (h : Throw L a b l L') : DeltaEquiv L L' := by
  obtain ⟨M, hM, h'⟩ := h.ok.exists_link h.mem h.off
  exact Relation.EqvGen.trans _ _ _ hM (deltaEquiv_of_dedges_eq (h'.trans h.eq.symm))

/-! ## Edges and triangles of a fan -/

lemma FanOK.edge_pos : ∀ {p l}, FanOK b p l → ∀ e ∈ fanEdges p l, 0 < turn e.1 e.2
  | _, [], _, _, h => h.elim
  | p, (c, q) :: l, h, e, he => by
    rcases he with (rfl | rfl) | he
    · exact h.2.1
    · exact h.2.2.1
    · exact h.2.2.2.2.2.edge_pos e he

lemma fanEdges_sub : ∀ {p l}, ∀ e ∈ fanEdges p l, segment ℝ e.1 e.2 ⊆ fanSet p l
  | _, [], _, h => h.elim
  | p, (c, q) :: l, e, he => by
    rcases he with (rfl | rfl) | he
    · exact ((convex_convexHull ℝ _).segment_subset (subset_convexHull ℝ _ (by simp))
        (subset_convexHull ℝ _ (by simp))).trans subset_union_left
    · exact ((convex_convexHull ℝ _).segment_subset (subset_convexHull ℝ _ (by simp))
        (subset_convexHull ℝ _ (by simp))).trans subset_union_left
    · exact (fanEdges_sub e he).trans subset_union_right

lemma FanOff.of_inter : ∀ {p l}, FanOff S p l → fanSet p l ∩ S' ⊆ S → FanOff S' p l
  | _, [], _, _ => trivial
  | _, (_, _) :: _, h, h' => ⟨fun _ hz => h.1 ⟨hz.1, h' ⟨Or.inl hz.1, hz.2⟩⟩,
      h.2.of_inter fun _ hz => h' ⟨Or.inr hz.1, hz.2⟩⟩

lemma FanOff.inter_sub : ∀ {p l}, FanOK b p l → FanOff S p l → fanSet p l ∩ S ⊆ segment ℝ p b
  | _, [], _, _ => fun _ h => h.1.elim
  | p, (c, q) :: l, h, h' => by
    have hq := h.2.2.2.1
    rintro z ⟨hz | hz, hz'⟩
    · rcases h'.1 ⟨hz, hz'⟩ with rfl | rfl
      · exact left_mem_segment ℝ _ _
      · exact hq
    · exact (convex_segment p b).segment_subset hq (right_mem_segment ℝ _ _)
        (h'.2.inter_sub h.2.2.2.2.2 ⟨hz, hz'⟩)

lemma exists_pt (h : z ∈ segment ℝ (pt a b κ) b) (h1 : κ ≤ 1) :
    ∃ x, κ ≤ x ∧ x ≤ 1 ∧ z = pt a b x := by
  obtain ⟨μ, m0, m1, rfl⟩ := eq_line h
  exact ⟨κ + μ * (1 - κ), by nlinarith, by nlinarith, by unfold pt; module⟩

/-- A fan that meets `S` at most in the ends of the edge avoids `S`. -/
lemma FanOK.off_of_ends (hab : turn a b < 0) : ∀ {l κ}, 0 ≤ κ → κ ≤ 1 → FanOK b (pt a b κ) l →
    fanSet (pt a b κ) l ∩ S ⊆ {a, b} → FanOff S (pt a b κ) l
  | [], _, _, _, _, _ => trivial
  | (c, q) :: l, κ, h0, h1, h, hS => by
    obtain ⟨κ', h2, h3, rfl⟩ := exists_pt h.2.2.2.1 h1
    have hlt : κ < κ' := lt_of_le_of_ne h2 fun e => h.start_ne (by rw [e])
    refine ⟨?_, h.2.2.2.2.2.off_of_ends hab (h0.trans h2) h3 fun z hz => hS ⟨Or.inr hz.1, hz.2⟩⟩
    rintro z ⟨hz, hz'⟩
    have hF := frame_of_throw h.1 h.2.1 h.2.2.1
    have key : ∀ x, pt a b x ∈ convexHull ℝ {pt a b κ, pt a b κ', c} → κ ≤ x ∧ x ≤ κ' := by
      intro x hx
      have e : pt a b x = pt a b κ + ((x - κ) / (κ' - κ)) • (pt a b κ' - pt a b κ) := by
        have : (x - κ) / (κ' - κ) * (κ' - κ) = x - κ := div_mul_cancel₀ _ (by linarith)
        generalize (x - κ) / (κ' - κ) = y at this
        unfold pt; ext i
        simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
        linear_combination -(b i - a i) * this
      rw [e] at hx
      have h4 := hF.line hx
      rw [div_le_one (by linarith)] at h4
      have h5 : 0 ≤ (x - κ) / (κ' - κ) * (κ' - κ) := mul_nonneg h4.1 (by linarith)
      rw [div_mul_cancel₀ _ (by linarith)] at h5
      constructor <;> linarith [h4.2]
    rcases hS ⟨Or.inl hz, hz'⟩ with rfl | rfl
    · have h4 := key 0 (by rwa [pt_zero])
      left
      rw [show κ = 0 by linarith [h4.1], pt_zero]
    · have h4 := key 1 (by rwa [pt_one])
      right
      rw [mem_singleton_iff, show κ' = 1 by linarith [h4.2], pt_one]

/-- **The triangles of a fan form a wing.** -/
theorem fan_wing (hab : turn a b < 0) : ∀ {l κ}, κ ≤ 1 → FanOK b (pt a b κ) l →
    ∃ H, Wing a b H (fanSet (pt a b κ) l)
  | [], _, _, _ => ⟨∅, finite_empty, isClosed_empty, fun _ h => h.elim, fun _ h => h.elim⟩
  | (c, q) :: l, κ, h1, h => by
    obtain ⟨κ', h2, h3, rfl⟩ := exists_pt h.2.2.2.1 h1
    have hlt : κ < κ' := lt_of_le_of_ne h2 fun e => h.start_ne (by rw [e])
    obtain ⟨H, hH⟩ := fan_wing hab h3 h.2.2.2.2.2
    have hB : 0 < penB a b c := by
      have e : (κ' - κ) * penB a b c = -turn (pt a b κ) (pt a b κ') + turn c (pt a b κ') +
          turn (pt a b κ) c := by
        simp only [penB, pt, turn, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring
      have e' : 0 < (κ' - κ) * penB a b c := by rw [e]; linarith [h.1, h.2.1, h.2.2.1]
      exact (mul_pos_iff_of_pos_left (by linarith)).1 e'
    have hT : Wing a b {-penA a b c / penB a b c} (convexHull ℝ {pt a b κ, pt a b κ', c}) := by
      have val : ∀ z ∈ convexHull ℝ {pt a b κ, pt a b κ', c}, ∃ γ, 0 ≤ γ ∧
          penA a b z = γ * penA a b c ∧ penB a b z = γ * penB a b c := by
        intro z hz
        obtain ⟨α, β, γ, g1, g2, g3, g4, rfl⟩ := mem_tri.1 hz
        refine ⟨γ, g3, ?_, ?_⟩
        · obtain rfl : α = 1 - β - γ := by linarith
          simp only [penA, pt, det₃, Pi.sub_apply, Pi.neg_apply, Pi.add_apply, Pi.smul_apply,
            smul_eq_mul]
          ring
        · obtain rfl : α = 1 - β - γ := by linarith
          simp only [penB, pt, Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
          ring
      refine ⟨finite_singleton _, ?_, fun z hz => ?_, fun z hz => ⟨_, rfl, ?_⟩⟩
      · exact (Set.Finite.isCompact_convexHull (𝕜 := ℝ) (by simp)).isClosed
      · obtain ⟨γ, g1, -, g3⟩ := val z hz
        rw [g3]; exact mul_nonneg g1 hB.le
      · obtain ⟨γ, g1, g2, g3⟩ := val z hz
        rw [g2, g3]; linear_combination γ * div_mul_cancel₀ (-penA a b c) hB.ne'
    exact ⟨_, hT.union hH⟩

/-! ## Obstacles in a link -/

/-- The points of all other edges. -/
def rest (L : PolygonalLink ℝ (Fin 3 → ℝ)) (a b : Fin 3 → ℝ) : Set (Fin 3 → ℝ) :=
  ⋃ e ∈ L.dedges \ {(a, b)}, segment ℝ e.1 e.2

lemma mem_rest : z ∈ rest L a b ↔ ∃ e ∈ L.dedges, e ≠ (a, b) ∧ z ∈ segment ℝ e.1 e.2 := by
  simp [rest, and_assoc]

lemma rest_inter (h : (a, b) ∈ L.dedges) : rest L a b ∩ segment ℝ a b ⊆ {a, b} := by
  rintro z ⟨hz, hz'⟩
  obtain ⟨e, he, hne, hze⟩ := mem_rest.1 hz
  rcases dedges_meet he h hne hze hz' with h1 | h1
  · exact Or.inl h1.2
  · exact Or.inr h1.2

/-- Two different edges have at most one common point, an end of both. -/
lemma meet_unique {e f : (Fin 3 → ℝ) × (Fin 3 → ℝ)} (he : e ∈ L.dedges) (hf : f ∈ L.dedges)
    (hne : e ≠ f) (hp : p ∈ segment ℝ e.1 e.2) (hp' : p ∈ segment ℝ f.1 f.2)
    (hz : z ∈ segment ℝ e.1 e.2) (hz' : z ∈ segment ℝ f.1 f.2) : z = p := by
  have key : ∀ {z}, z ∈ segment ℝ e.1 e.2 → z ∈ segment ℝ f.1 f.2 → e.2 = f.1 → e.1 = f.2 →
      z = e.2 ∨ z = e.1 := fun hz hz' _ _ => (dedges_meet he hf hne hz hz').imp And.left And.left
  have two : ¬(e.2 = f.1 ∧ e.1 = f.2) := by
    rintro ⟨h1, h2⟩
    have hd : e.1 ≠ e.2 := dedges_ne (a := e.1) (b := e.2) he
    have hm : midpoint ℝ e.1 e.2 ∈ segment ℝ e.1 e.2 := midpoint_mem_segment _ _
    have hm' : midpoint ℝ e.1 e.2 ∈ segment ℝ f.1 f.2 := by
      rw [← h1, ← h2, segment_symm]; exact hm
    rcases key hm hm' h1 h2 with h | h
    · exact hd ((midpoint_eq_right_iff (R := ℝ)).1 h)
    · exact hd ((midpoint_eq_left_iff (R := ℝ)).1 h)
  rcases dedges_meet he hf hne hp hp' with h | h <;>
    rcases dedges_meet he hf hne hz hz' with h' | h'
  · exact h'.1.trans h.1.symm
  · exact absurd ⟨h.1.symm.trans h.2, h'.1.symm.trans h'.2⟩ two
  · exact absurd ⟨h'.1.symm.trans h'.2, h.1.symm.trans h.2⟩ two
  · exact h'.1.trans h.1.symm

/-- **One other edge blocks at most one height.** -/
lemma clear_edge (hab : (a, b) ∈ L.dedges) (h0 : turn a b ≠ 0)
    {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)} (he : e ∈ L.dedges) (hne : e ≠ (a, b)) (ht : turn e.1 e.2 ≠ 0)
    (hp : p ∈ segment ℝ a b) : ∃ d₀, ∀ d₁ ≠ d₀, Clear (segment ℝ e.1 e.2) a b d₁ p := by
  by_cases hpe : p ∈ segment ℝ e.1 e.2
  · obtain ⟨w, hw⟩ : ∃ w, segment ℝ e.1 e.2 = segment ℝ p w := by
      rcases dedges_meet he hab hne hpe hp with h | h
      · exact ⟨e.1, by rw [h.1, segment_symm]⟩
      · exact ⟨e.2, by rw [h.1]⟩
    obtain ⟨d₀, h⟩ := edge_touch h0 hp (z := w) (by
      rw [← hw]; exact fun z hz => meet_unique he hab hne hpe hp hz.1 hz.2)
    refine ⟨d₀, fun d₁ hd => ⟨|d₁ - d₀|, abs_pos.2 (sub_ne_zero.2 hd),
      fun d s t m η hd' hs ht hm _ _ _ hη _ => ?_⟩⟩
    rw [hw]
    refine (h d ?_ s hs t ht m hm η hη).trans (singleton_subset_iff.2 hp)
    rintro rfl
    rw [abs_sub_comm] at hd'
    exact lt_irrefl _ hd'
  · obtain ⟨d₀, h⟩ := segment_free ht hpe
    refine ⟨d₀, fun d₁ hd => clear_of_disjoint ?_ (h d₁ hd)⟩
    rw [← convexHull_pair]
    exact (Set.Finite.isCompact_convexHull (𝕜 := ℝ) (by simp)).isClosed

/-- No edge of the link has turn `0`. -/
def NoFlat (L : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop := ∀ e ∈ L.dedges, turn e.1 e.2 ≠ 0

/-- **The other edges block finitely many heights.** -/
theorem clear_rest (hL : NoFlat L) (hab : (a, b) ∈ L.dedges) (hp : p ∈ segment ℝ a b) :
    ∃ X : Set ℝ, X.Finite ∧ ∀ d₁ ∉ X, Clear (rest L a b) a b d₁ p := by
  have key : ∀ D : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ)), D.Finite → D ⊆ L.dedges \ {(a, b)} →
      ∃ X : Set ℝ, X.Finite ∧ ∀ d₁ ∉ X, Clear (⋃ e ∈ D, segment ℝ e.1 e.2) a b d₁ p := by
    intro D hD
    induction D, hD using Set.Finite.induction_on with
    | empty => exact fun _ => ⟨∅, finite_empty, fun d₁ _ => ⟨1, one_pos, by simp⟩⟩
    | @insert e D _ _ ih =>
      intro hs
      obtain ⟨X, hX, h⟩ := ih ((subset_insert _ _).trans hs)
      have he := hs (mem_insert _ _)
      obtain ⟨d₀, h'⟩ := clear_edge hab (hL _ hab) he.1 he.2 (hL _ he.1) hp
      refine ⟨insert d₀ X, hX.insert _, fun d₁ hd => ?_⟩
      rw [mem_insert_iff, not_or] at hd
      rw [biUnion_insert]
      exact (h' d₁ hd.1).union (h d₁ hd.2)
  exact key _ (L.dedges_finite.subset diff_subset) subset_rfl

/-- From every point of `[a, b]` a whole interval of heights is clear of `O`. -/
def Leaves (O : Set (Fin 3 → ℝ)) (a b : Fin 3 → ℝ) : Prop :=
  ∀ p ∈ segment ℝ a b, ∃ u v : ℝ, u < v ∧ ∀ d₁ ∈ Ioo u v, Clear O a b d₁ p

lemma leaves_empty : Leaves ∅ a b := fun _ _ => ⟨0, 1, one_pos, fun _ _ => ⟨1, one_pos, by simp⟩⟩

/-- **Every negatively turning edge can be thrown**, avoiding an obstacle that leaves heights
clear. -/
theorem exists_throw (hL : NoFlat L) (hab : (a, b) ∈ L.dedges) (h : turn a b < 0)
    (hO : Leaves O a b) (hW : W.Finite) (hY : Y.Finite) (hZ : Z.Finite) (hWY : Disjoint W Y)
    (hX : X.Finite) : ∃ l L', Throw L a b l L' ∧ GoodFan a b (O ∪ rest L a b) W Y Z X 0 1 l := by
  obtain ⟨l, hl⟩ := exists_goodFan (O := O ∪ rest L a b) h (fun p hp => by
    obtain ⟨u, v, huv, h1⟩ := hO p hp
    obtain ⟨X, hX, h2⟩ := clear_rest hL hab hp
    obtain ⟨d₁, hd, hd'⟩ := ((Ioo_infinite huv).diff hX).nonempty
    exact ⟨d₁, (h1 d₁ hd).union (h2 d₁ hd')⟩) hW hY hZ hWY hX
  have hok := hl.ok
  have hoff := hl.off
  rw [pt_one] at hok
  obtain ⟨L', hL'⟩ := Throw.exists_link (L := L) hab h (l := l) (by rwa [pt_zero] at hok)
    (fun e he hne => by
      have := hok.off_of_ends (S := segment ℝ e.1 e.2) h le_rfl zero_le_one (by
        rintro z ⟨hz, hz'⟩
        have hr : z ∈ rest L a b := mem_rest.2 ⟨e, he, hne, hz'⟩
        exact rest_inter hab ⟨hr, hoff ⟨hz, Or.inr hr⟩⟩)
      rwa [pt_zero] at this)
  exact ⟨l, L', hL', hl⟩

/-- **A fan leaves heights clear on every other edge.** -/
theorem Throw.leaves (h : Throw L a' b' l L₁) (h' : Throw L a' b' l' L₂) (hab : (a, b) ∈ L.dedges)
    (hne : (a, b) ≠ (a', b')) : Leaves (fanSet a' l ∪ fanSet a' l') a b := by
  obtain ⟨H, hH⟩ := fan_wing h.bad (l := l) (κ := 0) zero_le_one (by rw [pt_zero]; exact h.ok)
  obtain ⟨H', hH'⟩ := fan_wing h.bad (l := l') (κ := 0) zero_le_one (by rw [pt_zero]; exact h'.ok)
  rw [pt_zero] at hH hH'
  intro p hp
  refine (hH.union hH').clear h.bad ?_
  by_cases hpO : p ∈ fanSet a' l ∪ fanSet a' l'
  · right
    have hp' : p ∈ segment ℝ a' b' := by
      rcases hpO with hz | hz
      · exact (h.off _ hab hne).inter_sub h.ok ⟨hz, hp⟩
      · exact (h'.off _ hab hne).inter_sub h'.ok ⟨hz, hp⟩
    refine ⟨?_, ?_⟩
    · exact (dedges_meet hab h.mem hne hp hp').elim (fun h => Or.inr h.1) fun h => Or.inl h.1
    · obtain ⟨κ, -, -, e⟩ := eq_line hp'
      exact ⟨κ, e⟩
  · exact Or.inl hpO

/-- **Throws on different edges commute** when their fans meet only in the first edge. -/
theorem Throw.comm (h₁ : Throw L a b l₁ L₁) (h₂ : Throw L a' b' l₂ L₂) (hne : (a, b) ≠ (a', b'))
    (hd : fanSet a l₁ ∩ fanSet a' l₂ ⊆ segment ℝ a b) :
    ∃ M, Throw L₁ a' b' l₂ M ∧ Throw L₂ a b l₁ M := by
  have hd' : fanSet a l₁ ∩ fanSet a' l₂ ⊆ segment ℝ a' b' := fun z hz =>
    (h₂.off _ h₁.mem hne).inter_sub h₂.ok ⟨hz.2, hd hz⟩
  have n1 : (a, b) ∉ fanEdges a' l₂ := fun h => by
    have := h₂.ok.edge_pos _ h; simp only at this; linarith [h₁.bad]
  have n2 : (a', b') ∉ fanEdges a l₁ := fun h => by
    have := h₁.ok.edge_pos _ h; simp only at this; linarith [h₂.bad]
  have m2 : (a', b') ∈ L₁.dedges := by rw [h₁.eq]; exact Or.inl ⟨h₂.mem, hne.symm⟩
  obtain ⟨M, hM⟩ := Throw.exists_link m2 h₂.bad h₂.ok (fun e he hne' => by
    rw [h₁.eq] at he
    rcases he with he | he
    · exact h₂.off e he.1 hne'
    · exact (h₂.off _ h₁.mem hne).of_inter fun z hz => hd ⟨fanEdges_sub e he hz.2, hz.1⟩)
  refine ⟨M, hM, ⟨by rw [h₂.eq]; exact Or.inl ⟨h₁.mem, hne⟩, h₁.bad, h₁.ok, fun e he hne' => ?_, ?_⟩⟩
  · rw [h₂.eq] at he
    rcases he with he | he
    · exact h₁.off e he.1 hne'
    · exact (h₁.off _ h₂.mem hne.symm).of_inter fun z hz => hd' ⟨hz.1, fanEdges_sub e he hz.2⟩
  · rw [hM.eq, h₁.eq, h₂.eq]
    ext e
    simp only [mem_union, mem_diff, mem_singleton_iff]
    constructor
    · rintro (⟨⟨h1, h2⟩ | h1, h3⟩ | h1)
      · exact Or.inl ⟨Or.inl ⟨h1, h3⟩, h2⟩
      · exact Or.inr h1
      · exact Or.inl ⟨Or.inr h1, fun h => n1 (h ▸ h1)⟩
    · rintro (⟨⟨h1, h2⟩ | h1, h3⟩ | h1)
      · exact Or.inl ⟨Or.inl ⟨h1, h3⟩, h2⟩
      · exact Or.inr h1
      · exact Or.inl ⟨Or.inr h1, fun h => n2 (h ▸ h1)⟩

/-! ## The triangle of a Δ-move as an obstacle -/

lemma leaves_of_top (h : ∃ M : ℝ, ∀ d₁, M < d₁ → Clear O a b d₁ p) :
    ∃ u v : ℝ, u < v ∧ ∀ d₁ ∈ Ioo u v, Clear O a b d₁ p := by
  obtain ⟨M, hM⟩ := h
  exact ⟨M, M + 1, by linarith, fun d hd => hM d hd.1⟩

lemma leaves_of_bot (h : ∃ M : ℝ, ∀ d₁, d₁ < M → Clear O a b d₁ p) :
    ∃ u v : ℝ, u < v ∧ ∀ d₁ ∈ Ioo u v, Clear O a b d₁ p := by
  obtain ⟨M, hM⟩ := h
  exact ⟨M - 1, M, by linarith, fun d hd => hM d hd.2⟩

/-- **A triangle that meets the edge at most in one corner leaves heights clear.** -/
theorem leaves_triangle (h0 : turn a b ≠ 0) (hF : Frame ℝ a' b' x)
    (h : ∀ p ∈ segment ℝ a b, p ∈ convexHull ℝ {a', b', x} →
      (p = a' ∨ p = b') ∧ convexHull ℝ {a', b', x} ∩ segment ℝ a b ⊆ {p}) :
    Leaves (convexHull ℝ {a', b', x}) a b := by
  intro p hp
  have hcomp := (Set.toFinite {a', b', x}).isCompact_convexHull (𝕜 := ℝ)
  by_cases hpT : p ∈ convexHull ℝ {a', b', x}
  · obtain ⟨h1, h2⟩ := h p hp hpT
    obtain ⟨u₁, u₂, hF', e⟩ : ∃ u₁ u₂, Frame ℝ p u₁ u₂ ∧
        convexHull ℝ {a', b', x} = convexHull ℝ {p, u₁, u₂} := by
      rcases h1 with rfl | rfl
      · exact ⟨b', x, hF, rfl⟩
      · refine ⟨x, a', hF.rot, ?_⟩
        congr 1; ext z; simp only [mem_insert_iff, mem_singleton_iff]; tauto
    rw [e] at h2 ⊢
    have key : ∀ {d}, (∀ s ∈ segment ℝ a b, ∀ t ∈ segment ℝ a b, ∀ m ∈ segment ℝ a b, ∀ η > 0,
        convexHull ℝ {s, t, beyond d m η} ∩ convexHull ℝ {p, u₁, u₂} ⊆ {p}) →
        ∀ s ∈ segment ℝ a b, ∀ t ∈ segment ℝ a b, ∀ m ∈ segment ℝ a b, ∀ η > 0,
        convexHull ℝ {s, t, beyond d m η} ∩ convexHull ℝ {p, u₁, u₂} ⊆ segment ℝ a b :=
      fun h s hs t ht m hm η hη => (h s hs t ht m hm η hη).trans (singleton_subset_iff.2 hp)
    rcases triangle_touch h0 hp hF' h2 with h3 | h3
    · obtain ⟨M, hM⟩ := h3
      refine ⟨M, M + 1, by linarith, fun d₁ hd => ⟨d₁ - M, by linarith [hd.1],
        fun d s t m η hd' hs ht hm _ _ _ hη _ => ?_⟩⟩
      exact key (hM d (by linarith [(abs_lt.1 hd').1])) s hs t ht m hm η hη
    · obtain ⟨M, hM⟩ := h3
      refine ⟨M - 1, M, by linarith, fun d₁ hd => ⟨M - d₁, by linarith [hd.2],
        fun d s t m η hd' hs ht hm _ _ _ hη _ => ?_⟩⟩
      exact key (hM d (by linarith [(abs_lt.1 hd').2])) s hs t ht m hm η hη
  · rcases convex_free (convex_convexHull ℝ _) hcomp hpT with h3 | h3
    · exact leaves_of_top (h3.imp fun _ h3 d hd => clear_of_disjoint hcomp.isClosed (h3 d hd))
    · exact leaves_of_bot (h3.imp fun _ h3 d hd => clear_of_disjoint hcomp.isClosed (h3 d hd))

end QOU.MathlibExt.PL
