/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Reduce
import BraidKnotOctonion.Topology.PL.Markov.Induction

set_option autoImplicit false

/-!
# The closed braid of a link under a triangle move, I

Let `L'` be `L` with the edge `(a, b)` replaced by `(a, x), (x, b)` across a triangle. This file proves
that the links have the same closed braid in the cases where `(a, b)` turns positively, or both new
edges do:

* `cls_all_good` : all three edges turn positively;
* `cls_right`, `cls_left` : `(a, b)` and one new edge turn positively, the other one negatively;
* `cls_throw` : `(a, b)` turns negatively and both new edges positively;
* `cls_over` : `(a, b)` turns positively and both new edges negatively. The axis passes through the
  triangle; cut it from `x` to a point `y` of `[a, b]`, and use the cases above.

First all other negatively turning edges are thrown, with fans that avoid the triangle
(`cls_of_others`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {a b c p q r x z : Fin 3 → ℝ} {l l' l₁ l₂ : List ((Fin 3 → ℝ) × (Fin 3 → ℝ))}
  {L L' M M' L₁ L₂ : PolygonalLink ℝ (Fin 3 → ℝ)}

lemma noFlat_delta (h : IsDelta L L' a b x) (hL : NoFlat L) (h1 : turn a x ≠ 0)
    (h2 : turn x b ≠ 0) : NoFlat L' := by
  intro e he
  rcases h.cases he with he | rfl | rfl
  · exact hL e he.1
  · exact h1
  · exact h2

/-- An edge other than `(a, b)` meets the triangle in one point at most, `a` or `b`. -/
lemma delta_touch (h : IsDelta L L' a b x) {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)} (he : e ∈ L.dedges)
    (hne : e ≠ (a, b)) (hp : p ∈ segment ℝ e.1 e.2) (hpT : p ∈ convexHull ℝ {a, b, x}) :
    (p = a ∨ p = b) ∧ convexHull ℝ {a, b, x} ∩ segment ℝ e.1 e.2 ⊆ {p} := by
  have key : ∀ {z}, z ∈ convexHull ℝ {a, b, x} → z ∈ segment ℝ e.1 e.2 → z ∈ segment ℝ a b :=
    fun hz hz' => h.tri e he ⟨hz, hz'⟩
  exact ⟨h.meet he hne hpT hp, fun z hz =>
    meet_unique he h.mem hne hp (key hpT hp) hz.2 (key hz.1 hz.2)⟩

/-- A fan on another negatively turning edge that avoids the triangle. -/
lemma exists_avoiding (hL : NoFlat L) (h : IsDelta L L' a b x) {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)}
    (he : e ∈ badSet L) (hne : e ≠ (a, b)) : ∃ l L₁, Throw L e.1 e.2 l L₁ ∧
      fanSet e.1 l ∩ convexHull ℝ {a, b, x} ⊆ segment ℝ e.1 e.2 := by
  rcases h.flat_or_frame with hx | hF
  · obtain ⟨l, L₁, h1, hg⟩ := exists_throw (O := ∅) (W := ∅) (Y := ∅) (Z := ∅) (X := ∅) hL he.1 he.2
      leaves_empty finite_empty finite_empty finite_empty (by simp) finite_empty
    refine ⟨l, L₁, h1, fun z hz => ?_⟩
    have := hg.off
    rw [pt_zero] at this
    refine this ⟨hz.1, Or.inr (mem_rest.2 ⟨(a, b), h.mem, fun e' => hne e'.symm, ?_⟩)⟩
    refine convexHull_min ?_ (convex_segment a b) hz.2
    rintro y (rfl | rfl | rfl)
    · exact left_mem_segment ℝ _ _
    · exact right_mem_segment ℝ _ _
    · exact openSegment_subset_segment ℝ _ _ hx
  · obtain ⟨l, L₁, h1, hg⟩ := exists_throw (W := ∅) (Y := ∅) (Z := ∅) (X := ∅) hL he.1 he.2
      (leaves_triangle he.2.ne hF fun p hp hpT => delta_touch h he.1 hne hp hpT)
      finite_empty finite_empty finite_empty (by simp) finite_empty
    have := hg.off
    rw [pt_zero] at this
    exact ⟨l, L₁, h1, fun z hz => this ⟨hz.1, Or.inl hz.2⟩⟩

lemma tri_ax : segment ℝ a x ⊆ convexHull ℝ {a, b, x} := seg_hull₁₃
lemma tri_xb : segment ℝ x b ⊆ convexHull ℝ {a, b, x} := seg_hull₃₂
lemma tri_ab : segment ℝ a b ⊆ convexHull ℝ {a, b, x} :=
  (convex_convexHull ℝ _).segment_subset hull₁ hull₂

/-- **The other negatively turning edges can be thrown first.** -/
theorem cls_of_others (hL : NoFlat L) (h : IsDelta L L' a b x) (h1 : turn a x ≠ 0)
    (h2 : turn x b ≠ 0)
    (main : ∀ M M', IsDelta M M' a b x → NoFlat M → Good (M.dedges \ {(a, b)}) → Cls M M') :
    Cls L L' := by
  induction hn : (badSet L).ncard using Nat.strong_induction_on generalizing L L' with
  | _ n ih =>
    by_cases hb : ∃ e ∈ badSet L, e ≠ (a, b)
    · obtain ⟨⟨u, v⟩, hb, hne⟩ := hb
      obtain ⟨l, L₁, hl, hd⟩ := exists_avoiding hL h hb hne
      simp only at hl hd
      have huv := h.not_mem_ax (u, v) hb.1 hne
      -- the fan meets the triangle at most in `[a, b]`
      have hd' : fanSet u l ∩ convexHull ℝ {a, b, x} ⊆ segment ℝ a b := fun z hz =>
        h.tri _ hb.1 ⟨hz.2, hd hz⟩
      have hmem : (u, v) ∈ L'.dedges := by rw [h.eq]; exact Or.inl ⟨hb.1, hne⟩
      have offab := hl.off (a, b) h.mem (fun e => hne e.symm)
      obtain ⟨L₂, hl'⟩ := Throw.exists_link hmem hl.bad hl.ok (fun e he hne' => by
        rcases h.cases he with he | rfl | rfl
        · exact hl.off e he.1 hne'
        · exact offab.of_inter fun z hz => hd' ⟨hz.1, tri_ax hz.2⟩
        · exact offab.of_inter fun z hz => hd' ⟨hz.1, tri_xb hz.2⟩)
      have nab : (a, b) ∉ fanEdges u l := fun hm => by
        have s1 := fanEdges_sub _ hm
        have ha := hd ⟨s1 (left_mem_segment ℝ _ _), hull₁⟩
        have hb' := hd ⟨s1 (right_mem_segment ℝ _ _), hull₂⟩
        exact h.ab (meet_unique (e := (u, v)) (f := (a, b)) hb.1 h.mem hne hb'
          (right_mem_segment ℝ _ _) ha (left_mem_segment ℝ _ _))
      have hδ : IsDelta L₁ L₂ a b x := by
        refine ⟨by rw [hl.eq]; exact Or.inl ⟨h.mem, fun e => hne e.symm⟩, fun e he => ?_, ?_⟩
        · rw [hl.eq] at he
          rcases he with he | he
          · exact h.tri e he.1
          · exact fun z hz => hd' ⟨fanEdges_sub e he hz.2, hz.1⟩
        · rw [hl'.eq, h.eq, hl.eq]
          have n1 : (a, x) ≠ (u, v) := fun e => huv.1 (congrArg Prod.fst e).symm
          have n2 : (x, b) ≠ (u, v) := fun e => huv.2 (congrArg Prod.snd e).symm
          ext e
          simp only [mem_union, mem_diff, mem_insert_iff, mem_singleton_iff]
          constructor
          · rintro (⟨⟨h3, h4⟩ | h3, h5⟩ | h3)
            · exact Or.inl ⟨Or.inl ⟨h3, h5⟩, h4⟩
            · exact Or.inr h3
            · exact Or.inl ⟨Or.inr h3, fun h => nab (h ▸ h3)⟩
          · rintro (⟨⟨h3, h4⟩ | h3, h5⟩ | h3)
            · exact Or.inl ⟨Or.inl ⟨h3, h5⟩, h4⟩
            · exact Or.inr h3
            · refine Or.inl ⟨Or.inr h3, ?_⟩
              rcases h3 with rfl | rfl
              · exact n1
              · exact n2
      have hc := hl.card
      exact ((hl.cls hL).trans (ih _ (by omega) (hl.noFlat hL) hδ rfl)).trans
        (hl'.cls (noFlat_delta h hL h1 h2)).symm
    · push_neg at hb
      exact main L L' h hL fun e he => lt_of_le_of_ne
        (not_lt.1 fun h => he.2 (hb e ⟨he.1, h⟩)) (hL e he.1).symm

/-- **All three edges turn positively.** -/
theorem cls_all_good (hL : NoFlat L) (h : IsDelta L L' a b x) (h0 : 0 < turn a b)
    (h1 : 0 < turn a x) (h2 : 0 < turn x b) : Cls L L' := by
  refine cls_of_others hL h h1.ne' h2.ne' fun M M' hM _ hG => Mk.cls ?_
  refine Mk.good ?_ ?_ (GoodStep.delta a b x hM h0 h1 h2)
  · refine (hG.insert h0).braided ?_
    rw [insert_diff_singleton, insert_eq_of_mem hM.mem]
  · refine (hG.union ?_).braided hM.eq
    rintro e (rfl | rfl)
    · exact h1
    · exact h2

/-- A triangle on the edge `[a, b]` itself leaves all heights but one clear. -/
lemma leaves_own (h0 : turn a b ≠ 0) (hF : Frame ℝ a b c) :
    Leaves (convexHull ℝ {a, b, c}) a b := by
  intro p _
  rcases exists_height h0 c with ⟨κ, h⟩ | ⟨d₀, h⟩
  · exact absurd h (hF.not_mem_line κ)
  · refine ⟨d₀, d₀ + 1, by linarith, fun d₁ hd => ⟨d₁ - d₀, by linarith [hd.1],
      fun d s t m η hd' hs ht hm _ _ _ _ _ => ?_⟩⟩
    rintro z ⟨hz, hz'⟩
    have hdd : d ≠ d₀ := by
      rintro rfl; have := (abs_lt.1 hd').1; linarith
    have h1 := det_beyond hs ht hm hz
    obtain ⟨α, β, γ, h2, h3, h4, h5, rfl⟩ := mem_tri.1 hz'
    obtain rfl : α = 1 - β - γ := by linarith
    have h6 : γ * det₃ (b - a) (axisPt d - a) (c - a) = 0 := by
      rw [← h1]
      simp only [det₃, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring
    have h7 := (mul_eq_zero.1 h6).resolve_right (h d hdd)
    subst h7
    exact ⟨1 - β - 0, β, h2, h3, by ring, by module⟩

/-- A fan on the edge `(a, b)` that meets a given triangle on this edge only in the edge. -/
lemma exists_throw_own (hL : NoFlat L) (hab : (a, b) ∈ badSet L) (hF : Frame ℝ a b c) :
    ∃ l L₁, Throw L a b l L₁ ∧ fanSet a l ∩ convexHull ℝ {a, b, c} ⊆ segment ℝ a b := by
  obtain ⟨l, L₁, h1, hg⟩ := exists_throw (W := ∅) (Y := ∅) (Z := ∅) (X := ∅) hL hab.1 hab.2
    (leaves_own hab.2.ne hF) finite_empty finite_empty finite_empty (by simp) finite_empty
  have := hg.off
  rw [pt_zero] at this
  exact ⟨l, L₁, h1, fun z hz => this ⟨hz.1, Or.inl hz.2⟩⟩

lemma dedges_insert (h : IsDelta L L' a b x) :
    L.dedges = insert (a, b) (L.dedges \ {(a, b)}) := by
  rw [insert_diff_singleton, insert_eq_of_mem h.mem]

lemma delta_ends (h : IsDelta L L' a b x) : ∀ e ∈ L.dedges \ {(a, b)},
    convexHull ℝ {a, b, x} ∩ segment ℝ e.1 e.2 ⊆ {a, b} := fun _ he _ hz =>
  h.meet he.1 he.2 hz.1 hz.2

/-- **The second new edge turns negatively.** -/
theorem cls_right (hL : NoFlat L) (h : IsDelta L L' a b x) (h0 : 0 < turn a b)
    (h1 : 0 < turn a x) (h2 : turn x b < 0) : Cls L L' := by
  have hF : Frame ℝ a b x := h.flat_or_frame.resolve_left fun hx => by
    obtain ⟨κ, k0, k1, rfl⟩ := pt_of_seg (openSegment_subset_segment ℝ _ _ hx)
    have := turn_pt a b κ 1
    rw [pt_one] at this; rw [this] at h2; nlinarith
  refine cls_of_others hL h h1.ne' h2.ne fun M M' hM nM hG => ?_
  have nM' := noFlat_delta hM nM h1.ne' h2.ne
  obtain ⟨l, B, hl, hd⟩ := exists_throw_own nM' ⟨hM.cb, h2⟩ (c := a) hF.rot.rot.swap
  have e1 : convexHull ℝ {x, b, a} = convexHull ℝ {a, b, x} := by
    congr 1; ext z; simp only [mem_insert_iff, mem_singleton_iff]; tauto
  obtain ⟨B', e, hB⟩ := stab_right (dedges_insert hM) (by simp) hG h0 h1 h2
    hF.rot.rot.swap (by rw [e1]; exact delta_ends hM) hl.ok (fun e he => by
      refine hl.off e (by rw [hM.eq]; exact Or.inl he) fun e' => ?_
      have := hM.not_mem_ax e he.1 he.2
      rw [e'] at this; exact this.2 rfl) hd
  refine (hB.cls.trans (cls_same ?_)).trans (hl.cls nM').symm
  rw [e, hl.eq, hM.eq]
  have n1 : ∀ e ∈ M.dedges \ {(a, b)}, e ≠ (x, b) := fun e he e' => by
    have := hM.not_mem_ax e he.1 he.2
    rw [e'] at this; exact this.2 rfl
  have n2 : (a, x) ≠ (x, b) := fun e => hM.ca (congrArg Prod.fst e).symm
  congr 1
  ext e
  constructor
  · rintro (rfl | he)
    · exact ⟨Or.inr (Or.inl rfl), n2⟩
    · exact ⟨Or.inl he, n1 e he⟩
  · rintro ⟨he | he | he, hne⟩
    · exact Or.inr he
    · exact Or.inl he
    · exact absurd he hne

/-- **The first new edge turns negatively.** -/
theorem cls_left (hL : NoFlat L) (h : IsDelta L L' a b x) (h0 : 0 < turn a b)
    (h1 : turn a x < 0) (h2 : 0 < turn x b) : Cls L L' := by
  have hF : Frame ℝ a b x := h.flat_or_frame.resolve_left fun hx => by
    obtain ⟨κ, k0, k1, rfl⟩ := pt_of_seg (openSegment_subset_segment ℝ _ _ hx)
    have := turn_pt a b 0 κ
    rw [pt_zero] at this; rw [this] at h1; nlinarith
  refine cls_of_others hL h h1.ne h2.ne' fun M M' hM nM hG => ?_
  have nM' := noFlat_delta hM nM h1.ne h2.ne'
  obtain ⟨l, B, hl, hd⟩ := exists_throw_own nM' ⟨hM.ac, h1⟩ (c := b) hF.swap
  have e1 : convexHull ℝ {a, x, b} = convexHull ℝ {a, b, x} := by
    congr 1; ext z; simp only [mem_insert_iff, mem_singleton_iff]; tauto
  obtain ⟨B', e, hB⟩ := stab_left (dedges_insert hM) (by simp) hG h0 h1 h2
    hF.swap (by rw [e1]; exact delta_ends hM) hl.ok (fun e he => by
      refine hl.off e (by rw [hM.eq]; exact Or.inl he) fun e' => ?_
      have := hM.not_mem_ax e he.1 he.2
      rw [e'] at this; exact this.1 rfl) hd
  refine (hB.cls.trans (cls_same ?_)).trans (hl.cls nM').symm
  rw [e, hl.eq, hM.eq]
  have n1 : ∀ e ∈ M.dedges \ {(a, b)}, e ≠ (a, x) := fun e he e' => by
    have := hM.not_mem_ax e he.1 he.2
    rw [e'] at this; exact this.1 rfl
  have n2 : (x, b) ≠ (a, x) := fun e => hM.ca (congrArg Prod.fst e)
  congr 1
  ext e
  constructor
  · rintro (rfl | he)
    · exact ⟨Or.inr (Or.inr rfl), n2⟩
    · exact ⟨Or.inl he, n1 e he⟩
  · rintro ⟨he | he | he, hne⟩
    · exact Or.inr he
    · exact absurd he hne
    · exact Or.inl he

/-- **One throw as a Δ-move.** -/
theorem cls_throw (hL : NoFlat L) (h : IsDelta L L' a b x) (h0 : turn a b < 0)
    (h1 : 0 < turn a x) (h2 : 0 < turn x b) : Cls L L' := by
  refine Throw.cls (l := [(x, b)]) ⟨h.mem, h0, ⟨h0, h1, h2, right_mem_segment ℝ _ _,
    by simp [fanSet], rfl⟩, fun e he hne => ⟨delta_ends h e ⟨he, hne⟩, trivial⟩, ?_⟩ hL
  rw [h.eq]; simp [fanEdges]

/-- **Both new edges turn negatively**, the old one positively. -/
theorem cls_over (hL : NoFlat L) (h : IsDelta L L' a b x) (h0 : 0 < turn a b)
    (h1 : turn a x < 0) (h2 : turn x b < 0) : Cls L L' := by
  have hF : Frame ℝ a b x := h.flat_or_frame.resolve_left fun hx => by
    obtain ⟨κ, k0, k1, rfl⟩ := pt_of_seg (openSegment_subset_segment ℝ _ _ hx)
    have := turn_pt a b 0 κ
    rw [pt_zero] at this; rw [this] at h1; nlinarith
  have nL' := noFlat_delta h hL h1.ne h2.ne
  -- a point `y` of `[a, b]` with `(x, y)` turning positively
  obtain ⟨s, s0, s1, hs⟩ : ∃ s : ℝ, 0 < s ∧ s < 1 ∧ 0 < (1 - s) * -turn a x + s * turn x b := by
    have k : 0 < 2 * (-turn a x - turn x b) := by linarith
    refine ⟨-turn a x / (2 * (-turn a x - turn x b)), div_pos (by linarith) k, ?_, ?_⟩
    · rw [div_lt_one k]; linarith
    · have e := div_mul_cancel₀ (-turn a x) k.ne'
      generalize -turn a x / (2 * (-turn a x - turn x b)) = s at e
      nlinarith
  obtain ⟨M, M', d1, d2, d3⟩ := h.cut_x hF s0 s1
  have ey : (1 - s) • a + s • b = pt a b s := (pt_eq a b s).symm
  rw [ey] at d1 d2 d3
  have t1 : 0 < turn a (pt a b s) := by
    have := turn_pt a b 0 s
    rw [pt_zero] at this; rw [this]; nlinarith
  have t2 : 0 < turn (pt a b s) b := by
    have := turn_pt a b s 1
    rw [pt_one] at this; rw [this]; nlinarith
  have t3 : 0 < turn x (pt a b s) := by
    rw [turn_pt_right, turn_swap a x]; exact hs
  exact ((cls_all_good hL d1 h0 t1 t2).trans
    (cls_left (noFlat_delta d1 hL t1.ne' t2.ne') d2 t1 h1 t3)).trans
    (cls_throw nL' d3 h2 t3 t2).symm

end QOU.MathlibExt.PL
