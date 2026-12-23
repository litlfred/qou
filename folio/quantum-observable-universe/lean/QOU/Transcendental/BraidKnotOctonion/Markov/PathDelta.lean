/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.Markov.PathDeltaGeom
import QOU.Transcendental.BraidKnotOctonion.Markov.PathAssembly

set_option autoImplicit false

/-!
# Transport of angular structures across a positive-turn Δ-move

Let `L'` come from `L` by a Δ-move across the triangle `a b x`, the three edges turning positively.
Take an angular structure of `L'`. Every vertex of it on the two new edges, other than `a` and `b`,
slides along its half-plane, with straight-line data, to the point of `[a, b]` on that half-plane.
All the way the data are those of a closed braid (`angData_collapse`): within one sector the pieces
on the new edges are the only ones that move, they meet each half-plane once (`chain_inj`), and the
other pieces meet the triangle only at `a` or `b` (`IsDelta.meet`). At the end the data are an
angular structure of `L`. So the class does not change (`locClass_segment`), and with independence
(`Independent`) this is `DeltaTransport`.

The setting is real: the turns are signed areas, positivity is an order condition, and the data are
projective coordinates on each half-plane (division). So the statement needs an ordered field and
is false over a general commutative ring.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink AngRead

variable {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} {a b x : Fin 3 → ℝ} {m M : ℕ}
  {σ : Equiv.Perm (Fin (m + 1))} {d : ℕ → ℝ × ℝ} {D T : Fin (m + 1) → ℕ → ℝ × ℝ}

/-- A point of the triangle other than `a` and `b`: a vertex that moves. -/
def Aff (a b x y : Fin 3 → ℝ) : Prop := y ∈ convexHull ℝ {a, b, x} ∧ y ≠ a ∧ y ≠ b

lemma next_idx (p : Fin (m + 1)) {k : ℕ} (hk : k < M) : ∃ q j, j < M ∧
    (∀ D : Fin (m + 1) → ℕ → ℝ × ℝ, angDataNext M σ D p k = D q j) ∧ angDirNext M d k = d j := by
  unfold angDataNext angDirNext
  by_cases h : k + 1 < M
  · exact ⟨p, k + 1, h, fun _ => by rw [if_pos h], by rw [if_pos h]⟩
  · exact ⟨σ p, 0, by omega, fun _ => by rw [if_neg h], by rw [if_neg h]⟩

lemma passNext_eq (p : Fin (m + 1)) (k : ℕ) :
    passNext M σ (angVert d D) p k = angPt (angDirNext M d k) (angDataNext M σ D p k) := by
  rw [angVert_passNext]; rfl

lemma piece_turn {u u' X X' : ℝ × ℝ} (h : 0 < X.1) (h' : 0 < X'.1) (hd : 0 < det2 u u') :
    0 < turn (angPt u X) (angPt u' X') := by
  rw [turn_eq_det2, hor_angPt, hor_angPt, det2_smul_left, det2_smul_right]
  exact mul_pos (inv_pos.2 h) (mul_pos (inv_pos.2 h') hd)

lemma seg_pt {y : Fin 3 → ℝ} (hy : y ∈ segment ℝ a b) : ∃ τ, 0 ≤ τ ∧ τ ≤ 1 ∧ y = pt a b τ := by
  obtain ⟨α, β, hα, hβ, hαβ, rfl⟩ := hy
  refine ⟨β, hβ, by linarith, ?_⟩
  unfold pt; rw [show α = 1 - β by linarith]; module

lemma pt_seg_subset {u v : Fin 3 → ℝ} {τ τ' : ℝ} (h0 : 0 ≤ τ) (h1 : τ ≤ 1) (h0' : 0 ≤ τ')
    (h1' : τ' ≤ 1) : segment ℝ (pt u v τ) (pt u v τ') ⊆ segment ℝ u v :=
  (convex_segment u v).segment_subset (pt_mem h0 h1) (pt_mem h0' h1')

section Collapse

variable (L a b x M σ d) in
/-- A piece on an old edge other than `[a, b]`. -/
def Un (D : Fin (m + 1) → ℕ → ℝ × ℝ) (p : Fin (m + 1)) (k : ℕ) : Prop :=
  ∃ e ∈ L.dedges, e ≠ (a, b) ∧ ∃ τ τ', 0 ≤ τ ∧ τ < τ' ∧ τ' ≤ 1 ∧
    angVert d D p k = pt e.1 e.2 τ ∧ passNext M σ (angVert d D) p k = pt e.1 e.2 τ'

variable (a b x M σ d) in
/-- A piece on one of the two new edges. -/
def Ch (D : Fin (m + 1) → ℕ → ℝ × ℝ) (p : Fin (m + 1)) (k : ℕ) : Prop :=
  (angVert d D p k ∈ segment ℝ a x ∧ passNext M σ (angVert d D) p k ∈ segment ℝ a x) ∨
    (angVert d D p k ∈ segment ℝ x b ∧ passNext M σ (angVert d D) p k ∈ segment ℝ x b)

lemma piece_cases (hΔ : IsDelta L L' a b x) (h : AngData M σ d D) (sub : SubdividedBy L' h.link)
    (p : Fin (m + 1)) {k : ℕ} (hk : k < M) : Un L a b M σ d D p k ∨ Ch a b x M σ d D p k := by
  have hm : (angVert d D p k, passNext M σ (angVert d D) p k) ∈ h.link.dedges := by
    rw [h.link_dedges]; exact ⟨p, k, hk, rfl⟩
  obtain ⟨a₁, b₁, he, τ, τ', h0, h1, h2, e1, e2⟩ := sub.edge _ hm
  simp only at e1 e2
  rw [hΔ.eq] at he
  rcases he with ⟨he, hne⟩ | he
  · exact Or.inl ⟨(a₁, b₁), he, hne, τ, τ', h0, h1, h2, e1, e2⟩
  · right
    rcases he with he | he
    · simp only [Prod.mk.injEq] at he; obtain ⟨rfl, rfl⟩ := he
      exact Or.inl ⟨e1 ▸ pt_mem h0 (h1.le.trans h2), e2 ▸ pt_mem (h0.trans h1.le) h2⟩
    · simp only [mem_singleton_iff, Prod.mk.injEq] at he; obtain ⟨rfl, rfl⟩ := he
      exact Or.inr ⟨e1 ▸ pt_mem h0 (h1.le.trans h2), e2 ▸ pt_mem (h0.trans h1.le) h2⟩

lemma un_not_aff (hΔ : IsDelta L L' a b x) {p : Fin (m + 1)} {k : ℕ} (hu : Un L a b M σ d D p k) :
    ¬ Aff a b x (angVert d D p k) ∧ ¬ Aff a b x (passNext M σ (angVert d D) p k) := by
  obtain ⟨e, he, hne, τ, τ', h0, h1, h2, e1, e2⟩ := hu
  constructor
  · rintro ⟨hP, ha, hb⟩
    rcases hΔ.meet he hne hP (e1 ▸ pt_mem h0 (h1.le.trans h2)) with h3 | h3
    exacts [ha h3, hb h3]
  · rintro ⟨hP, ha, hb⟩
    rcases hΔ.meet he hne hP (e2 ▸ pt_mem (h0.trans h1.le) h2) with h3 | h3
    exacts [ha h3, hb h3]

lemma not_aff_ab {y : Fin 3 → ℝ} (hy : y ∈ chain a b x) (hn : ¬ Aff a b x y) : y = a ∨ y = b := by
  by_contra hc'
  push_neg at hc'
  exact hn ⟨chain_subset hy, hc'.1, hc'.2⟩

lemma ch_aff (hax : 0 < turn a x) (hxb : 0 < turn x b) (h : AngData M σ d D) {p : Fin (m + 1)}
    {k : ℕ} (hk : k < M) (hc : Ch a b x M σ d D p k)
    (h1 : ¬ Aff a b x (angVert d D p k)) (h2 : ¬ Aff a b x (passNext M σ (angVert d D) p k)) :
    False := by
  have ht : 0 < turn (angVert d D p k) (passNext M σ (angVert d D) p k) := by
    rw [passNext_eq]
    exact piece_turn (h.pos p k hk) (next_pos h.pos p hk) (h.det k hk)
  have hz : ∀ y : Fin 3 → ℝ, turn y y = 0 := fun y => by unfold turn; ring
  rcases hc with ⟨g1, g2⟩ | ⟨g1, g2⟩
  · have r : ∀ y ∈ segment ℝ a x, ¬ Aff a b x y → y = a := fun y hy hn =>
      (not_aff_ab (Or.inl hy) hn).resolve_right (fun e => b_not_mem hax hxb (e ▸ hy))
    rw [r _ g1 h1, r _ g2 h2, hz] at ht; exact lt_irrefl _ ht
  · have r : ∀ y ∈ segment ℝ x b, ¬ Aff a b x y → y = b := fun y hy hn =>
      (not_aff_ab (Or.inr hy) hn).resolve_left (fun e => a_not_mem hax hxb (e ▸ hy))
    rw [r _ g1 h1, r _ g2 h2, hz] at ht; exact lt_irrefl _ ht

lemma ch_subset {p : Fin (m + 1)} {k : ℕ} (hc : Ch a b x M σ d D p k) :
    segment ℝ (angVert d D p k) (passNext M σ (angVert d D) p k) ⊆ chain a b x := by
  rcases hc with ⟨g1, g2⟩ | ⟨g1, g2⟩
  · exact ((convex_segment _ _).segment_subset g1 g2).trans subset_union_left
  · exact ((convex_segment _ _).segment_subset g1 g2).trans subset_union_right

/-- The specification of the collapsed data. -/
def CollapseSpec (a b x : Fin 3 → ℝ) (M : ℕ) (d : ℕ → ℝ × ℝ) (D T : Fin (m + 1) → ℕ → ℝ × ℝ) :
    Prop :=
  ∀ q j, j < M → (Aff a b x (angVert d D q j) → T q j = wdat a b (d j)) ∧
    (¬ Aff a b x (angVert d D q j) → T q j = D q j)

/-- **A moving vertex lies on a new edge, and its target is on `[a, b]`.** -/
lemma aff_vert (hΔ : IsDelta L L' a b x) (hab : 0 < turn a b) (hax : 0 < turn a x)
    (hxb : 0 < turn x b) (h : AngData M σ d D) (sub : SubdividedBy L' h.link)
    (hT : CollapseSpec a b x M d D T) {q : Fin (m + 1)} {j : ℕ} (hj : j < M)
    (hA : Aff a b x (angVert d D q j)) :
    angVert d D q j ∈ chain a b x ∧ 0 < (T q j).1 ∧ angPt (d j) (T q j) ∈ segment ℝ a b := by
  have hc : Ch a b x M σ d D q j := by
    rcases piece_cases hΔ h sub q hj with hu | hc
    · exact absurd hA (un_not_aff hΔ hu).1
    · exact hc
  have hv : angVert d D q j ∈ chain a b x := ch_subset hc (left_mem_segment ℝ _ _)
  refine ⟨hv, ?_⟩
  rw [(hT q j hj).1 hA]
  obtain ⟨c1, c2, c3⟩ := chain_cone hax hxb hab hv
  have hY := h.pos q j hj
  have e1 : turn a (angVert d D q j) = (D q j).1⁻¹ * det2 (hor a) (d j) := by
    rw [turn_eq_det2]; show det2 (hor a) ((D q j).1⁻¹ • d j) = _; rw [det2_smul_right]
  have e2 : turn (angVert d D q j) b = (D q j).1⁻¹ * det2 (d j) (hor b) := by
    rw [turn_eq_det2]; show det2 ((D q j).1⁻¹ • d j) (hor b) = _; rw [det2_smul_left]
  rw [e1] at c1; rw [e2] at c2; rw [e1, e2, ← mul_add] at c3
  have hi := inv_pos.2 hY
  exact angPt_wdat hab (nonneg_of_mul_nonneg_right c1 hi)
    (nonneg_of_mul_nonneg_right c2 hi) (pos_of_mul_pos_right c3 hi.le)

lemma pos_T (hΔ : IsDelta L L' a b x) (hab : 0 < turn a b) (hax : 0 < turn a x)
    (hxb : 0 < turn x b) (h : AngData M σ d D) (sub : SubdividedBy L' h.link)
    (hT : CollapseSpec a b x M d D T) (q : Fin (m + 1)) {j : ℕ} (hj : j < M) : 0 < (T q j).1 := by
  by_cases hA : Aff a b x (angVert d D q j)
  · exact (aff_vert hΔ hab hax hxb h sub hT hj hA).2.1
  · rw [(hT q j hj).2 hA]; exact h.pos q j hj

/-- A vertex on the new edges ends on `[a, b]`. -/
lemma vert_end (hΔ : IsDelta L L' a b x) (hab : 0 < turn a b) (hax : 0 < turn a x)
    (hxb : 0 < turn x b) (h : AngData M σ d D) (sub : SubdividedBy L' h.link)
    (hT : CollapseSpec a b x M d D T) {q : Fin (m + 1)} {j : ℕ} (hj : j < M)
    (hv : angVert d D q j ∈ chain a b x) : angPt (d j) (T q j) ∈ segment ℝ a b := by
  by_cases hA : Aff a b x (angVert d D q j)
  · exact (aff_vert hΔ hab hax hxb h sub hT hj hA).2.2
  · rw [(hT q j hj).2 hA]
    show angVert d D q j ∈ _
    rcases not_aff_ab hv hA with e | e <;> rw [e]
    exacts [left_mem_segment ℝ _ _, right_mem_segment ℝ _ _]

lemma angDataNext_mix (D T : Fin (m + 1) → ℕ → ℝ × ℝ) (s : ℝ) (p : Fin (m + 1)) (k : ℕ) :
    angDataNext M σ (fun q j => (1 - s) • D q j + s • T q j) p k =
      (1 - s) • angDataNext M σ D p k + s • angDataNext M σ T p k := by
  unfold angDataNext; split_ifs <;> rfl

lemma passNext_idx {p : Fin (m + 1)} {k : ℕ} {q : Fin (m + 1)} {j : ℕ}
    (hD : ∀ D : Fin (m + 1) → ℕ → ℝ × ℝ, angDataNext M σ D p k = D q j)
    (hd : angDirNext M d k = d j) (D : Fin (m + 1) → ℕ → ℝ × ℝ) :
    passNext M σ (angVert d D) p k = angVert d D q j := by
  rw [passNext_eq, hD, hd]; rfl

/-- **A piece on an old edge does not move.** -/
lemma un_T (hΔ : IsDelta L L' a b x) (hT : CollapseSpec a b x M d D T) {p : Fin (m + 1)} {k : ℕ}
    (hk : k < M) (hu : Un L a b M σ d D p k) :
    T p k = D p k ∧ angDataNext M σ T p k = angDataNext M σ D p k := by
  obtain ⟨n1, n2⟩ := un_not_aff hΔ hu
  obtain ⟨q, j, hj, hD, hd⟩ := next_idx (σ := σ) (d := d) p hk
  rw [passNext_idx hD hd] at n2
  exact ⟨(hT p k hk).2 n1, by rw [hD, hD]; exact (hT q j hj).2 n2⟩

lemma pos_mix {q : Fin (m + 1)} {j : ℕ} (hD : 0 < (D q j).1) (hT : 0 < (T q j).1) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    0 < ((1 - s) • D q j + s • T q j).1 := by
  simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul]
  rcases hs.1.eq_or_lt with rfl | h0
  · simpa using hD
  · nlinarith [mul_pos h0 hT, mul_nonneg (sub_nonneg.2 hs.2) hD.le]

/-- A vertex on the new edges stays in the triangle all the way. -/
lemma vert_mix_mem (hΔ : IsDelta L L' a b x) (hab : 0 < turn a b) (hax : 0 < turn a x)
    (hxb : 0 < turn x b) (h : AngData M σ d D) (sub : SubdividedBy L' h.link)
    (hT : CollapseSpec a b x M d D T) {q : Fin (m + 1)} {j : ℕ} (hj : j < M)
    (hv : angVert d D q j ∈ chain a b x) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    angPt (d j) ((1 - s) • D q j + s • T q j) ∈ convexHull ℝ {a, b, x} :=
  (convex_convexHull ℝ _).segment_subset (chain_subset hv)
    (seg_ab_subset (vert_end hΔ hab hax hxb h sub hT hj hv))
    (angPt_mix_mem (h.pos q j hj) (pos_T hΔ hab hax hxb h sub hT q hj) hs)

/-- **The collapse is a path of closed braids**: the slab condition holds all the way. -/
theorem slab_mix (hΔ : IsDelta L L' a b x) (hab : 0 < turn a b) (hax : 0 < turn a x)
    (hxb : 0 < turn x b) (h : AngData M σ d D) (sub : SubdividedBy L' h.link)
    (hT : CollapseSpec a b x M d D T) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    SlabDistinct M σ (fun q j => (1 - s) • D q j + s • T q j) := by
  set Ds : Fin (m + 1) → ℕ → ℝ × ℝ := fun q j => (1 - s) • D q j + s • T q j with hDs
  have hpos : ∀ q j, j < M → 0 < (Ds q j).1 := fun q j hj =>
    pos_mix (h.pos q j hj) (pos_T hΔ hab hax hxb h sub hT q hj) hs
  intro k hk t ht p p' e
  have e' : datAt M σ Ds p k t = datAt M σ Ds p' k t := e
  set δ := dirAt M d k t with hδd
  have hδ : δ ≠ 0 := dirAt_ne (h.det k hk) ht
  set c : Fin (m + 1) → Fin 3 → ℝ := fun r => angPt δ (datAt M σ D r k t) with hc
  have mem0 : ∀ r, c r ∈ segment ℝ (angVert d D r k) (passNext M σ (angVert d D) r k) :=
    fun r => angPt_mem h.pos r hk ht
  have eqc : ∀ {r r'}, c r = c r' → r = r' := fun {r r'} hrr =>
    h.slab k hk t ht r r' (angPt_inj hδ (datAt_pos h.pos r hk ht.1 ht.2)
      (datAt_pos h.pos r' hk ht.1 ht.2) hrr)
  have unDat : ∀ {r}, Un L a b M σ d D r k → datAt M σ Ds r k t = datAt M σ D r k t := by
    intro r hu
    obtain ⟨e1, e2⟩ := un_T hΔ hT hk hu
    unfold datAt
    rw [angDataNext_mix, hDs]
    simp only
    rw [e1, e2]; module
  have chP : ∀ {r}, Ch a b x M σ d D r k → angPt δ (datAt M σ Ds r k t) ∈ convexHull ℝ {a, b, x} := by
    intro r hch
    have hm := angPt_mem (σ := σ) (d := d) hpos r hk ht
    obtain ⟨q, j, hj, hD, hd⟩ := next_idx (σ := σ) (d := d) r hk
    rw [passNext_idx hD hd] at hm
    have v1 : angVert d D r k ∈ chain a b x := ch_subset hch (left_mem_segment ℝ _ _)
    have v2 : angVert d D q j ∈ chain a b x := by
      rw [← passNext_idx hD hd]; exact ch_subset hch (right_mem_segment ℝ _ _)
    exact (convex_convexHull ℝ _).segment_subset (vert_mix_mem hΔ hab hax hxb h sub hT hk v1 hs)
      (vert_mix_mem hΔ hab hax hxb h sub hT hj v2 hs) hm
  have unAB : ∀ {r} {y : Fin 3 → ℝ}, Un L a b M σ d D r k → y ∈ convexHull ℝ {a, b, x} →
      y ∈ segment ℝ (angVert d D r k) (passNext M σ (angVert d D) r k) → y = a ∨ y = b := by
    intro r y hu hP hy
    obtain ⟨f, hf, hne, τ, τ', h0, h1, h2, e1, e2⟩ := hu
    rw [e1, e2] at hy
    exact hΔ.meet hf hne hP (pt_seg_subset h0 (h1.le.trans h2) (h0.trans h1.le) h2 hy)
  have abC : ∀ {y : Fin 3 → ℝ}, y = a ∨ y = b → y ∈ chain a b x := by
    rintro y (rfl | rfl)
    exacts [Or.inl (left_mem_segment ℝ _ _), Or.inr (right_mem_segment ℝ _ _)]
  have mixed : ∀ {r r'}, Ch a b x M σ d D r k → Un L a b M σ d D r' k →
      datAt M σ Ds r k t = datAt M σ Ds r' k t → r = r' := by
    intro r r' hch hu er
    have hz := chP hch
    rw [er, unDat hu] at hz
    have hz' : c r' = a ∨ c r' = b := unAB hu hz (mem0 r')
    exact eqc (chain_inj hax hxb hab (ch_subset hch (mem0 r)) (abC hz') (turn_angPt _ _ _))
  rcases piece_cases hΔ h sub p hk with hu | hch <;>
    rcases piece_cases hΔ h sub p' hk with hu' | hch'
  · rw [unDat hu, unDat hu'] at e'
    exact h.slab k hk t ht p p' e'
  · exact (mixed hch' hu e'.symm).symm
  · exact mixed hch hu' e'
  · exact eqc (chain_inj hax hxb hab (ch_subset hch (mem0 p)) (ch_subset hch' (mem0 p'))
      (turn_angPt _ _ _))

/-- **At the end the data are an angular structure of `L`.** -/
theorem sub_collapse (hΔ : IsDelta L L' a b x) (hab : 0 < turn a b) (hax : 0 < turn a x)
    (hxb : 0 < turn x b) (h : AngData M σ d D) (sub : SubdividedBy L' h.link)
    (hT : CollapseSpec a b x M d D T) (hA1 : AngData M σ d T) : SubdividedBy L hA1.link := by
  refine ⟨fun e he => ?_, fun f hf => ?_⟩
  · have : ∃ f ∈ L'.dedges, f.1 = e.1 ∧ ¬ Aff a b x e.1 := by
      by_cases hne : e = (a, b)
      · subst hne; exact ⟨(a, x), hΔ.ac, rfl, fun hA => hA.2.1 rfl⟩
      · refine ⟨e, by rw [hΔ.eq]; exact Or.inl ⟨he, hne⟩, rfl, fun hA => ?_⟩
        rcases hΔ.meet he hne hA.1 (left_mem_segment ℝ _ _) with h3 | h3
        exacts [hA.2.1 h3, hA.2.2 h3]
    obtain ⟨f, hf, hf1, hn⟩ := this
    obtain ⟨q', hq'⟩ := sub.vtx f hf
    rw [h.link_dedges] at hq'
    obtain ⟨p, k, hk, he'⟩ := hq'
    have hv : angVert d D p k = e.1 := by rw [← hf1]; exact (congrArg Prod.fst he').symm
    refine ⟨passNext M σ (angVert d T) p k, ?_⟩
    rw [hA1.link_dedges]
    refine ⟨p, k, hk, ?_⟩
    have e2 : angVert d T p k = angVert d D p k := by
      show angPt (d k) (T p k) = angPt (d k) (D p k)
      rw [(hT p k hk).2 (hv ▸ hn)]
    rw [e2, hv]
  · rw [hA1.link_dedges] at hf
    obtain ⟨p, k, hk, rfl⟩ := hf
    rcases piece_cases hΔ h sub p hk with hu | hch
    · obtain ⟨e1, e2⟩ := un_T hΔ hT hk hu
      obtain ⟨e, he, -, τ, τ', h0, h1, h2, g1, g2⟩ := hu
      refine ⟨e.1, e.2, he, τ, τ', h0, h1, h2, ?_, ?_⟩
      · show angPt (d k) (T p k) = _; rw [e1]; exact g1
      · simp only; rw [passNext_eq, e2, ← passNext_eq]; exact g2
    · obtain ⟨q, j, hj, hD, hd⟩ := next_idx (σ := σ) (d := d) p hk
      have w1 : angVert d T p k ∈ segment ℝ a b :=
        vert_end hΔ hab hax hxb h sub hT hk (ch_subset hch (left_mem_segment ℝ _ _))
      have w2 : passNext M σ (angVert d T) p k ∈ segment ℝ a b := by
        rw [passNext_idx hD hd]
        exact vert_end hΔ hab hax hxb h sub hT hj
          (by rw [← passNext_idx hD hd]; exact ch_subset hch (right_mem_segment ℝ _ _))
      obtain ⟨τ, h0, h1, g1⟩ := seg_pt w1
      obtain ⟨τ', h0', h1', g2⟩ := seg_pt w2
      have ht : 0 < turn (angVert d T p k) (passNext M σ (angVert d T) p k) := by
        rw [passNext_eq]
        exact piece_turn (hA1.pos p k hk) (next_pos hA1.pos p hk) (hA1.det k hk)
      rw [g1, g2, turn_pt] at ht
      have hlt : τ < τ' := by
        have := (pos_iff_pos_of_mul_pos ht).2 hab; linarith
      exact ⟨a, b, hΔ.mem, τ, τ', h0, hlt, h1', g1, g2⟩

/-- **Collapsing across a Δ-move keeps the class.** -/
theorem AngStruct.collapse (hMV : MoveVertexAll) (hΔ : IsDelta L L' a b x) (hab : 0 < turn a b)
    (hax : 0 < turn a x) (hxb : 0 < turn x b) (S' : AngStruct L') :
    ∃ S : AngStruct L, S.cls hMV = S'.cls hMV := by
  have ex : ∀ (q : Fin (S'.m + 1)) (j : ℕ), ∃ v : ℝ × ℝ,
      (Aff a b x (angVert S'.d S'.D q j) → v = wdat a b (S'.d j)) ∧
        (¬ Aff a b x (angVert S'.d S'.D q j) → v = S'.D q j) := by
    intro q j
    by_cases hA : Aff a b x (angVert S'.d S'.D q j)
    · exact ⟨_, fun _ => rfl, fun hn => absurd hA hn⟩
    · exact ⟨_, fun h' => absurd h' hA, fun _ => rfl⟩
  choose T hT using ex
  have hspec : CollapseSpec a b x S'.M S'.d S'.D T := fun q j _ => hT q j
  have hA : ∀ s ∈ Icc (0 : ℝ) 1,
      AngData S'.M S'.σ S'.d (fun q j => (1 - s) • S'.D q j + s • T q j) := fun s hs =>
    ⟨S'.ang.three, fun q j hj => pos_mix (S'.ang.pos q j hj)
      (pos_T hΔ hab hax hxb S'.ang S'.sub hspec q hj) hs, S'.ang.det, S'.ang.sec,
      slab_mix hΔ hab hax hxb S'.ang S'.sub hspec hs⟩
  have hA1 : AngData S'.M S'.σ S'.d T := by simpa using hA 1 ⟨zero_le_one, le_rfl⟩
  let S : AngStruct L :=
    ⟨S'.m, S'.M, S'.σ, S'.d, T, hA1, sub_collapse hΔ hab hax hxb S'.ang S'.sub hspec hA1⟩
  exact ⟨S, (locClass_segment (hMV S'.m S'.M S'.σ S'.d) hA (S'.locClass_cls hMV)
    (S.locClass_cls hMV)).symm⟩

/-- **Transport across a positive-turn Δ-move**, from independence. -/
theorem deltaTransport (hMV : MoveVertexAll) (hI : Independent hMV) : DeltaTransport hMV := by
  intro L L' a b x _ hL' hΔ hab hax hxb
  have hk : 0 < L'.k := by
    obtain ⟨i, -⟩ := hΔ.ac
    exact i.pos
  obtain ⟨m, M, σ, d, D, h, hs⟩ := hL'.exists_angData hk
  let S₀ : AngStruct L' := ⟨m, M, σ, d, D, h, hs⟩
  refine ⟨fun S => ?_, fun S' => AngStruct.collapse hMV hΔ hab hax hxb S'⟩
  obtain ⟨T, hT⟩ := AngStruct.collapse hMV hΔ hab hax hxb S₀
  exact ⟨S₀, hT.symm.trans (hI L T S)⟩

end Collapse

end QOU.MathlibExt.PL
