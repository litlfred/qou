/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.CornerOf
import BraidKnotOctonion.Topology.PL.Markov.StabData

set_option autoImplicit false

/-!
# Cutting a closed braid and its stabilisation at the same points

`TP L L' S a b u v` says that `L = S ∪ {(a, b)}` is a closed braid, that
`L' = S ∪ {(a, u), (u, v), (v, b)}` is its stabilisation in a tetrahedron, and that the edge `(a, b)` is
innermost. Such a pair stays such a pair when a point is inserted in an edge of `L` (`TP.step`): in an
edge of `S`, which `L'` has too, or in `(a, b)`, and then the tetrahedron gets smaller. So it can follow
`L` through any subdivision (`TP.subdivide`), and in particular to the vertices of an angular closed braid
(`StabStep.exists_pair`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {a b u v x y : Fin 3 → ℝ} {S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))}
  {L L' M K : PolygonalLink ℝ (Fin 3 → ℝ)} {τ κ : ℝ}

/-- **The edge `(a, b)` is innermost**: a point of `S` in the same half-plane as a point of `(a, b)` is this
point or is further away from the axis. -/
def Inner (S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (a b : Fin 3 → ℝ) : Prop :=
  ∀ τ : ℝ, 0 ≤ τ → τ ≤ 1 → ∀ e ∈ S, ∀ y ∈ segment ℝ e.1 e.2, ∀ c : ℝ, 0 < c →
    y 0 = c * pt a b τ 0 → y 1 = c * pt a b τ 1 → y = pt a b τ ∨ 1 < c

/-- **A closed braid and its stabilisation in a tetrahedron**, with an innermost edge. -/
structure TP (L L' : PolygonalLink ℝ (Fin 3 → ℝ)) (S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ)))
    (a b u v : Fin 3 → ℝ) : Prop where
  hL : L.IsBraided
  hL' : L'.IsBraided
  tet : Tet S a b u v
  eq : L.dedges = insert (a, b) S
  eq' : L'.dedges = insert (a, u) (insert (u, v) (insert (v, b) S))
  inner : Inner S a b

/-! ## Cutting the innermost edge -/

section coords
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable (h0 : 0 < τ) (h1 : τ < 1)
include h0 h1

/-- The coordinates of the cut. -/
local notation "Y" => (![1 - τ, τ, 0, 0] : Fin 4 → ℝ)

lemma ty0 : TS e0 e2 Y e2 e3 := by
  intro x y w δ η hx hy hw hd he hs hs' K
  have k0 := K 0
  simp only [e0, e2, e3, Matrix.cons_val_zero, mul_zero, mul_one, add_zero, zero_add] at k0
  have := mul_nonneg hw (show 0 ≤ 1 - τ by linarith)
  have := zero_of_mul (show 0 < 1 - τ by linarith) (x := w) (by linarith)
  right; constructor <;> linarith

lemma ty1 : TS e0 e2 Y e3 e1 := by
  intro x y w δ η hx hy hw hd he hs hs' K
  have k0 := K 0; have k2 := K 2
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val, mul_zero, mul_one, add_zero,
    zero_add] at k0 k2
  have := mul_nonneg hw (show 0 ≤ 1 - τ by linarith)
  have := zero_of_mul (show 0 < 1 - τ by linarith) (x := w) (by linarith)
  exfalso; linarith

lemma ty2 : TS e0 e2 Y e0 e0 := by
  coords
  have := zero_of_mul h0 k1
  left; exact ⟨by linarith, this⟩

lemma ty3 : TS e0 e2 Y e1 e1 := by
  intro x y w δ η hx hy hw hd he hs hs' K
  have k0 := K 0; have k2 := K 2
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val, mul_zero, mul_one, add_zero,
    zero_add] at k0 k2
  have := mul_nonneg hw (show 0 ≤ 1 - τ by linarith)
  have := zero_of_mul (show 0 < 1 - τ by linarith) (x := w) (by linarith)
  exfalso; linarith

lemma ty4 : TE Y e1 e0 Y := by
  coords4
  have h3 : w 1 * (1 - τ) + (1 - η) * τ = 0 := by
    have e1 : w 0 = 1 - w 1 := by linarith
    rw [e1] at k1; linarith
  have p1 := mul_nonneg n1 (show 0 ≤ 1 - τ by linarith)
  have p2 := mul_nonneg (show 0 ≤ 1 - η by linarith) h0.le
  left; exact ⟨zero_of_mul (show 0 < 1 - τ by linarith) (by linarith), k2, k3⟩

end coords

/-- **The tetrahedron can be cut** at an inner point `y` of its edge `(a, b)`. -/
theorem Tet.cut (h : Tet S a b u v) (h0 : 0 < τ) (h1 : τ < 1) (hL' : L'.IsBraided)
    (e' : L'.dedges = insert (a, u) (insert (u, v) (insert (v, b) S))) :
    Tet (insert (a, pt a b τ) S) (pt a b τ) b u v ∧ ∃ M, GoodEquiv L' M ∧ M.dedges =
      insert (pt a b τ, u) (insert (u, v) (insert (v, b) (insert (a, pt a b τ) S))) := by
  have hI := h.ind
  have eY : bc a b u v ![1 - τ, τ, 0, 0] = pt a b τ := bc_P τ
  have bY : Bary ![1 - τ, τ, 0, 0] := ⟨fun i => by fin_cases i <;> simp <;> linarith, by simp⟩
  have t1 := mul_pos h0 h.ab
  have t2 := mul_pos (sub_pos.2 h1) h.ab
  have t3 := mul_pos h0 h.bu
  have t4 := mul_pos (sub_pos.2 h1) h.au
  have t5 := mul_pos h0 h.vb
  have t6 := mul_pos (sub_pos.2 h1) h.va
  have r1 : 0 < turn a (pt a b τ) := by rw [frame_right, turn_self]; linarith
  have r2 : 0 < turn (pt a b τ) b := by rw [frame_left, turn_self]; linarith
  have r3 : 0 < turn (pt a b τ) u := by rw [frame_left]; linarith
  have r4 : 0 < turn v (pt a b τ) := by rw [frame_right]; linarith
  refine ⟨⟨?_, ?_, r2, r3, h.uv, h.vb, r4, h.bu⟩, ?_⟩
  · intro w hs K
    have K' : bc (bc a b u v ![1 - τ, τ, 0, 0]) (bc a b u v e1) u v w = 0 := by
      rw [bc1, eY]; exact K
    rw [bc_two] at K'
    have key := hI _ (by
      simp only [e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
      linear_combination hs) K'
    have k0 := key 0; have k1 := key 1; have k2 := key 2; have k3 := key 3
    simp only [e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero, mul_one,
      add_zero, zero_add] at k0 k1 k2 k3
    have e6 := zero_of_mul (sub_pos.2 h1) k0
    rw [e6] at k1
    intro i; fin_cases i
    · exact e6
    · show w 1 = 0
      linarith
    · exact k2
    · exact k3
  · rintro f (rfl | hf) w hw hy
    · have := (ty4 h0 h1).meet hI bY.sum bary1.sum bary0.sum bY.sum hw (by
        rw [bc0, bc1, eY]; exact hy)
      rwa [bc1, eY] at this
    · have e1 : bc (pt a b τ) b u v w = bc a b u v ![w 0 * (1 - τ), w 0 * τ + w 1, w 2, w 3] := by
        rw [← eY]
        simp only [bc, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]; module
      have p1 := mul_nonneg (hw.nonneg 0) (sub_pos.2 h1).le
      have p2 := mul_nonneg (hw.nonneg 0) h0.le
      have bw : Bary ![w 0 * (1 - τ), w 0 * τ + w 1, w 2, w 3] := by
        refine ⟨fun i => ?_, by simp; linarith [hw.sum]⟩
        fin_cases i
        exacts [p1, add_nonneg p2 (hw.nonneg 1), hw.nonneg 2, hw.nonneg 3]
      rw [e1] at hy
      rcases h.clean f hf _ bw hy with h7 | h7
      · exfalso
        have key := hI.eq (bw.sum.trans bary0.sum.symm) (h7.trans bc0.symm)
        have k0 := key 0; have k1 := key 1
        simp only [e0, Matrix.cons_val_zero, Matrix.cons_val_one] at k0 k1
        have := zero_of_mul h0 (x := w 0) (by linarith [hw.nonneg 1])
        rw [this] at k0; norm_num at k0
      · right; rw [e1]; exact h7
  · suffices H : ∃ M, GoodEquiv L' M ∧ M.dedges =
        insert (a, pt a b τ) (insert (pt a b τ, u) (insert (u, v) (insert (v, b) S))) by
      obtain ⟨M, hg, hM⟩ := H
      refine ⟨M, hg, ?_⟩
      rw [hM]
      generalize pt a b τ = z
      ext f; simp only [mem_insert_iff]; tauto
    refine good_insert hL' e' ?_ (.insert ?_ (.insert ?_ ?_)) r1 r3
    · have := sharp_of hI bary0 bary2 bY fun y w K => by
        have k1 := K 1; have k2 := K 2
        simp only [e0, e2, Matrix.cons_val_one, Matrix.cons_val, mul_zero, sub_zero, mul_one,
          zero_add, add_zero] at k1 k2
        exact ⟨k2, zero_of_mul h0 k1⟩
      rwa [bc0, bc2, eY] at this
    · have := (ty0 h0 h1).meet hI bary0 bary2 bY bary2 bary3
      rwa [bc0, bc2, bc3, eY] at this
    · have := (ty1 h0 h1).meet hI bary0 bary2 bY bary3 bary1
      rwa [bc0, bc1, bc2, bc3, eY] at this
    · have := h.cleanS bary0 bary2 bY (ty2 h0 h1) (ty3 h0 h1)
      rwa [bc0, bc2, eY] at this

/-- The edge that is left is innermost against the edge that is cut off. -/
lemma inner_cut (hab : 0 < turn a b) (h1 : τ < 1)
    (H : ∀ s : ℝ, τ ≤ s → s ≤ 1 → ∀ e ∈ S, ∀ y ∈ segment ℝ e.1 e.2, ∀ c : ℝ, 0 < c →
      y 0 = c * pt a b s 0 → y 1 = c * pt a b s 1 → y = pt a b s ∨ 1 < c) :
    Inner (insert (a, pt a b τ) S) (pt a b τ) b := by
  intro s hs hs' e he y hy c hc y0 y1
  have e1 : pt (pt a b τ) b s = pt a b (τ + s * (1 - τ)) := by unfold pt; module
  have p := mul_nonneg hs (sub_pos.2 h1).le
  have p' := mul_le_mul_of_nonneg_right hs' (sub_pos.2 h1).le
  rw [e1] at y0 y1 ⊢
  rcases he with rfl | he
  · left
    obtain ⟨α, β, g1, g2, g3, rfl⟩ := hy
    obtain rfl : α = 1 - β := by linarith
    have e2 : (1 - β) • a + β • pt a b τ = pt a b (β * τ) := by unfold pt; module
    simp only at y0 y1 ⊢
    rw [e2] at y0 y1 ⊢
    have hz : turn (pt a b (β * τ)) (pt a b (τ + s * (1 - τ))) = 0 := by
      unfold turn; rw [y0, y1]; ring
    rw [turn_pt] at hz
    rw [sub_eq_zero.1 (zero_of_mul hab hz)]
  · exact H _ (by linarith) (by linarith) e he y hy c hc y0 y1

/-! ## Cutting the pair -/

lemma TP.step (h : TP L L' S a b u v) {p q : Fin 3 → ℝ} (h0 : 0 < κ) (h1 : κ < 1)
    (hd : IsDelta L M p q (pt p q κ)) (hM : M.IsBraided) :
    ∃ S₁ a₁ M', TP M M' S₁ a₁ b u v ∧ GoodEquiv L' M' ∧ a₁ ∈ segment ℝ a b := by
  have hn : (a, b) ∉ S := fun hs => by
    have := h.tet.clean _ hs ![1 / 2, 1 / 2, 0, 0]
      ⟨fun i => by fin_cases i <;> simp, by simp; norm_num⟩
      ⟨1 / 2, 1 / 2, by norm_num, by norm_num, by norm_num, by simp [bc]⟩
    have hab := h.tet.ab
    have e : bc a b u v ![1 / 2, 1 / 2, 0, 0] = pt a b (1 / 2) := by
      rw [← bc_P (a := a) (b := b) (u := u) (v := v)]; norm_num
    rw [e] at this
    rcases this with h | h
    · have := pt_inj hab.ne' (h.trans pt_zero.symm); norm_num at this
    · have := pt_inj hab.ne' (h.trans pt_one.symm); norm_num at this
  by_cases hpq : (p, q) = (a, b)
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj hpq
    obtain ⟨hT, M', hg, hM'⟩ := h.tet.cut h0 h1 h.hL' h.eq'
    refine ⟨insert (p, pt p q κ) S, pt p q κ, M', ⟨hM, hg.2.1, hT, ?_, hM', inner_cut h.tet.ab h1
      fun s hs hs' => h.inner s (h0.le.trans hs) hs'⟩, hg, pt_mem h0.le h1.le⟩
    rw [hd.eq, h.eq]
    ext f
    simp only [mem_union, mem_diff, mem_insert_iff, mem_singleton_iff]
    constructor
    · tauto
    · rintro (h | h | h)
      · tauto
      · tauto
      · exact Or.inl ⟨Or.inr h, fun h' => hn (h' ▸ h)⟩
  · have hS : (p, q) ∈ S := by
      have := hd.mem; rw [h.eq] at this; exact this.resolve_left hpq
    have hL'S : (p, q) ∈ L'.dedges := by rw [h.eq']; exact Or.inr (Or.inr (Or.inr hS))
    obtain ⟨M', hd', hg⟩ := exists_isDelta_pt h.hL' hL'S h0 h1
    set S₁ := (S \ {(p, q)}) ∪ {(p, pt p q κ), (pt p q κ, q)} with hS₁
    have sub : ∀ e ∈ S₁, ∃ f ∈ S, segment ℝ e.1 e.2 ⊆ segment ℝ f.1 f.2 := by
      rintro e (he | rfl | rfl)
      · exact ⟨e, he.1, subset_rfl⟩
      · exact ⟨_, hS, (convex_segment _ _).segment_subset (left_mem_segment ℝ _ _) (pt_mem h0.le h1.le)⟩
      · exact ⟨_, hS, (convex_segment _ _).segment_subset (pt_mem h0.le h1.le) (right_mem_segment ℝ _ _)⟩
    -- the three new edges are not in `S`
    have clean : ∀ f ∈ S, ∀ w, Bary w → ∀ z, bc a b u v w = z → z ∈ segment ℝ f.1 f.2 → z = a ∨ z = b := by
      rintro f hf w hw _ rfl hz; exact h.tet.clean f hf w hw hz
    have ne1 : (a, u) ≠ (p, q) := fun e => by
      have := clean _ hS _ bary2 u bc2 (by rw [← e]; exact right_mem_segment ℝ _ _)
      rcases this with h' | h'
      · have := h.tet.au; rw [h', turn_self] at this; exact lt_irrefl _ this
      · have := h.tet.bu; rw [h', turn_self] at this; exact lt_irrefl _ this
    have ne2 : (u, v) ≠ (p, q) := fun e => by
      have := clean _ hS _ bary2 u bc2 (by rw [← e]; exact left_mem_segment ℝ _ _)
      rcases this with h' | h'
      · have := h.tet.au; rw [h', turn_self] at this; exact lt_irrefl _ this
      · have := h.tet.bu; rw [h', turn_self] at this; exact lt_irrefl _ this
    have ne3 : (v, b) ≠ (p, q) := fun e => by
      have := clean _ hS _ bary3 v bc3 (by rw [← e]; exact left_mem_segment ℝ _ _)
      rcases this with h' | h'
      · have := h.tet.va; rw [h', turn_self] at this; exact lt_irrefl _ this
      · have := h.tet.vb; rw [h', turn_self] at this; exact lt_irrefl _ this
    refine ⟨S₁, a, M', ⟨hM, hg.2.1, { h.tet with
      clean := fun e he w hw hz => by
        obtain ⟨f, hf, hs⟩ := sub e he
        exact h.tet.clean f hf w hw (hs hz) }, ?_, ?_, ?_⟩, hg, left_mem_segment ℝ _ _⟩
    · rw [hd.eq, h.eq, insert_diff_of_notMem _ (fun e => hpq (mem_singleton_iff.1 e).symm), insert_union]
    · rw [hd'.eq, h.eq', insert_diff_of_notMem _ (fun e => ne1 (mem_singleton_iff.1 e)),
        insert_diff_of_notMem _ (fun e => ne2 (mem_singleton_iff.1 e)),
        insert_diff_of_notMem _ (fun e => ne3 (mem_singleton_iff.1 e)), insert_union, insert_union,
        insert_union]
    · intro s hs hs' e he y hy c hc y0 y1
      obtain ⟨f, hf, hs1⟩ := sub e he
      exact h.inner s hs hs' f hf y (hs1 hy) c hc y0 y1

/-- **The stabilisation follows any subdivision of the closed braid.** -/
theorem TP.subdivide (h : TP L L' S a b u v) (hs : SubdividedBy L K) :
    ∃ S₁ a₁ K', TP K K' S₁ a₁ b u v ∧ GoodEquiv L' K' ∧ a₁ ∈ segment ℝ a b := by
  obtain ⟨n, hn⟩ : ∃ n, (vset K \ vset L).ncard = n := ⟨_, rfl⟩
  induction n generalizing L L' S a with
  | zero =>
    have hf : (vset K \ vset L).Finite := (vset_finite K).diff
    have e := hs.eq_of_vset h.hL (diff_eq_empty.1 ((ncard_eq_zero hf).1 hn))
    exact ⟨S, a, L', { h with
      hL := by rw [isBraided_iff, ← e]; exact isBraided_iff.1 h.hL
      eq := e ▸ h.eq }, ⟨h.hL', h.hL', .refl _⟩, left_mem_segment ℝ _ _⟩
  | succ n ih =>
    obtain ⟨y, hy, hy'⟩ : (vset K \ vset L).Nonempty := by
      rw [nonempty_iff_ne_empty]; intro e; rw [e, ncard_empty] at hn; omega
    obtain ⟨p, q, κ, hpq, k0, k1, rfl⟩ := hs.exists_edge hy hy'
    obtain ⟨M, hM, hg⟩ := exists_isDelta_pt h.hL hpq k0 k1
    obtain ⟨h2, h3⟩ := hs.step h.hL hpq k0 k1 hy hM
    obtain ⟨S₁, a₁, M', h4, h5, h6⟩ := h.step k0 k1 hM hg.2.1
    obtain ⟨S₂, a₂, K', h7, h8, h9⟩ := ih h4 h2 (by have := ncard_step hy hy' h3; omega)
    exact ⟨S₂, a₂, K', h7, h5.trans h8,
      (convex_segment _ _).segment_subset h6 (right_mem_segment ℝ _ _) h9⟩

end QOU.MathlibExt.PL
