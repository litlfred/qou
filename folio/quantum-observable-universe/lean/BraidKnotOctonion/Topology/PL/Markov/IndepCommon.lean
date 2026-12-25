/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.IndepSame
import BraidKnotOctonion.Topology.PL.Markov.IndepInsert

set_option autoImplicit false

/-!
# Two cuttings of one closed braid have the same class

`OnDir M d v` says that `v` lies on one of the half-planes. Given any finitely many directions, half-planes
can be inserted until all of them are half-planes (`exists_common`), and the class does not change. Two
cuttings of one closed braid can so be given the same half-planes, and then they have the same edges
(`edges_of_onDir`): the vertices are the points of the closed braid on the half-planes. So their classes are
equal: **`independent`**.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set AngRead QOU.LinkCarrier Bridge

variable {m m' M M' : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {σ' : Equiv.Perm (Fin (m' + 1))}
  {d d' : ℕ → ℝ × ℝ} {D : Fin (m + 1) → ℕ → ℝ × ℝ} {D' : Fin (m' + 1) → ℕ → ℝ × ℝ} {β β' : BraidClosure}
  {L : PolygonalLink ℝ (Fin 3 → ℝ)}

/-- The direction `v` lies on one of the half-planes. -/
def OnDir (M : ℕ) (d : ℕ → ℝ × ℝ) (v : ℝ × ℝ) : Prop := ∃ j < M, ∃ l : ℝ, 0 < l ∧ v = l • d j

lemma OnDir.smul {v : ℝ × ℝ} (h : OnDir M d v) {c : ℝ} (hc : 0 < c) : OnDir M d (c • v) := by
  obtain ⟨j, hj, l, hl, rfl⟩ := h
  exact ⟨j, hj, c * l, mul_pos hc hl, smul_smul _ _ _⟩

lemma onDir_next (hM : 0 < M) {k : ℕ} : OnDir M d (angDirNext M d k) := by
  unfold angDirNext; split_ifs with h
  · exact ⟨_, h, 1, one_pos, (one_smul _ _).symm⟩
  · exact ⟨0, hM, 1, one_pos, (one_smul _ _).symm⟩

/-! ## Inserting given directions -/

/-- **One direction can be made a half-plane.** -/
theorem exists_insert_dir (h : AngData M σ d D) {w : ℝ × ℝ} (hw : w ≠ 0) :
    ∃ (M₁ : ℕ) (d₁ : ℕ → ℝ × ℝ) (D₁ : Fin (m + 1) → ℕ → ℝ × ℝ) (h₁ : AngData M₁ σ d₁ D₁),
      SubdividedBy h.link h₁.link ∧
      (∀ β β', LocClass M σ D β → LocClass M₁ σ D₁ β' → β = β') ∧
      ∀ v, OnDir M₁ d₁ v ↔ OnDir M d v ∨ ∃ l : ℝ, 0 < l ∧ v = l • w := by
  obtain ⟨k, hk, h1, h2⟩ := h.exists_sector hw
  obtain ⟨α, γ, hα, hγ, e⟩ := (mem_cone_iff (h.det k hk)).2 ⟨h1, h2⟩
  rcases hγ.eq_or_lt with rfl | hγ
  · refine ⟨M, d, D, h, AngStruct.subdividedBy_of_eq rfl, fun β β' a b => locClass_unique h.three a b,
      fun v => ⟨Or.inl, fun hv => hv.elim id ?_⟩⟩
    rintro ⟨l, hl, rfl⟩
    exact ⟨k, hk, l * α, mul_pos hl hα, by rw [e, zero_smul, add_zero, smul_smul]⟩
  have hs : 0 < α + γ := add_pos hα hγ
  have ht0 : 0 < γ / (α + γ) := div_pos hγ hs
  have ht1 : γ / (α + γ) < 1 := by rw [div_lt_one hs]; linarith
  refine ⟨M + 1, _, _, h.insert hk ht0 ht1, h.insert_sub hk ht0 ht1,
    fun β β' a b => locClass_insert h.three hk ht0 ht1 a b, fun v => ?_⟩
  have emid : (α + γ) • insdir M k (γ / (α + γ)) d (k + 1) = w := by
    have : γ / (α + γ) * (α + γ) = γ := div_mul_cancel₀ _ hs.ne'
    generalize γ / (α + γ) = t at this ⊢
    have ed : insdir M k t d (k + 1) = (1 - t) • d k + t • angDirNext M d k := ins_mid _
    have ha : (α + γ) * (1 - t) = α := by linear_combination -this
    have hb : (α + γ) * t = γ := by linear_combination this
    rw [ed, e, smul_add, smul_smul, smul_smul, ha, hb]
  constructor
  · rintro ⟨j, hj, l, hl, rfl⟩
    rcases eq_or_ne j (k + 1) with rfl | hne
    · refine Or.inr ⟨l * (α + γ)⁻¹, mul_pos hl (inv_pos.2 hs), ?_⟩
      rw [← emid, smul_smul, mul_assoc, inv_mul_cancel₀ hs.ne', mul_one]
    · refine Or.inl ⟨oldS k j, oldS_lt hk hj, l, hl, ?_⟩
      rw [(insdir_ends hk hj).1, show loS k _ j = 0 from if_neg hne]; simp
  · rintro (⟨j, hj, l, hl, rfl⟩ | ⟨l, hl, rfl⟩)
    · rcases Nat.lt_or_ge k j with hjk | hjk
      · refine ⟨j + 1, by omega, l, hl, ?_⟩
        rw [(insdir_ends hk (show j + 1 < M + 1 by omega)).1, show loS k _ (j + 1) = 0 from if_neg (by omega),
          show oldS k (j + 1) = j by unfold oldS; rw [if_neg (by omega)]; omega]
        simp
      · refine ⟨j, by omega, l, hl, ?_⟩
        rw [(insdir_ends hk (show j < M + 1 by omega)).1, show loS k _ j = 0 from if_neg (by omega),
          show oldS k j = j from if_pos hjk]
        simp
    · exact ⟨k + 1, by omega, l * (α + γ), mul_pos hl hs, by rw [mul_smul, emid]⟩

/-- **Finitely many directions can be made half-planes.** -/
theorem exists_common (hMV : MoveVertexAll) (h : AngData M σ d D) (w : ℕ → ℝ × ℝ) (n : ℕ)
    (hw : ∀ i < n, w i ≠ 0) :
    ∃ (M₁ : ℕ) (d₁ : ℕ → ℝ × ℝ) (D₁ : Fin (m + 1) → ℕ → ℝ × ℝ) (h₁ : AngData M₁ σ d₁ D₁),
      SubdividedBy h.link h₁.link ∧
      (∀ β β', LocClass M σ D β → LocClass M₁ σ D₁ β' → β = β') ∧
      ∀ v, OnDir M₁ d₁ v ↔ OnDir M d v ∨ OnDir n w v := by
  induction n with
  | zero => exact ⟨M, d, D, h, AngStruct.subdividedBy_of_eq rfl, fun β β' a b => locClass_unique h.three a b,
      fun v => ⟨Or.inl, fun hv => hv.elim id fun ⟨j, hj, _⟩ => absurd hj (Nat.not_lt_zero _)⟩⟩
  | succ n ih =>
    obtain ⟨M₁, d₁, D₁, h₁, s₁, c₁, o₁⟩ := ih fun i hi => hw i (by omega)
    obtain ⟨M₂, d₂, D₂, h₂, s₂, c₂, o₂⟩ := exists_insert_dir h₁ (hw n (by omega))
    refine ⟨M₂, d₂, D₂, h₂, s₁.trans s₂, fun β β' a b => ?_, fun v => ?_⟩
    · obtain ⟨β₁, k₁⟩ := box_class (hMV _ _ _ _) h₁
      exact (c₁ _ _ a k₁).trans (c₂ _ _ k₁ b)
    · rw [o₂, o₁, or_assoc]
      refine or_congr_right ⟨?_, ?_⟩
      · rintro (⟨j, hj, r⟩ | ⟨l, hl, r⟩)
        · exact ⟨j, by omega, r⟩
        · exact ⟨n, by omega, l, hl, r⟩
      · rintro ⟨j, hj, l, hl, r⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 hj with hj | rfl
        · exact Or.inl ⟨j, hj, l, hl, r⟩
        · exact Or.inr ⟨l, hl, r⟩

/-! ## The vertices are the points on the half-planes -/

lemma AngData.edge_onDir (h : AngData M σ d D) {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)} (he : e ∈ h.link.dedges) :
    OnDir M d (hor e.1) ∧ OnDir M d (hor e.2) := by
  rw [h.link_dedges] at he
  obtain ⟨p, k, hk, rfl⟩ := he
  refine ⟨⟨k, hk, _, inv_pos.2 (h.pos p k hk), hor_angVert p k⟩, ?_⟩
  simp only
  rw [hor_passNext]
  exact (onDir_next (by have := h.three; omega)).smul (inv_pos.2 (next_pos (σ := σ) h.pos p hk))

/-- **No half-plane meets the inside of an edge.** -/
lemma AngData.not_onDir (h : AngData M σ d D) {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)} (he : e ∈ h.link.dedges)
    {κ : ℝ} (k0 : 0 < κ) (k1 : κ < 1) : ¬ OnDir M d (hor (pt e.1 e.2 κ)) := by
  rw [h.link_dedges] at he
  obtain ⟨p, k, hk, rfl⟩ := he
  rintro ⟨j, hj, l, hl, e⟩
  have x0 := inv_pos.2 (h.pos p k hk)
  have y0 := inv_pos.2 (next_pos (σ := σ) h.pos p hk)
  have e' : hor (pt (angVert d D p k) (passNext M σ (angVert d D) p k) κ) =
      (1 - κ) • hor (angVert d D p k) + κ • hor (passNext M σ (angVert d D) p k) := by
    ext <;> simp only [hor, pt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, Prod.smul_mk,
      Prod.mk_add_mk] <;> ring
  simp only at e
  rw [e', hor_angVert, hor_passNext, smul_smul, smul_smul] at e
  have a1 := mul_pos (sub_pos.2 k1) x0
  have a2 := mul_pos k0 y0
  obtain rfl := h.sec k j hk hj _ _ l 0 a1 a2.le hl le_rfl (by rw [e]; module)
  have := congrArg (det2 (d k)) e
  rw [det2_add_right, det2_smul_right, det2_smul_right, det2_smul_right, det2_self] at this
  have := mul_pos a2 (h.det k hk)
  linarith

/-- The edges of a subdivision cover the edges of the link. -/
lemma SubdividedBy.cover {K : PolygonalLink ℝ (Fin 3 → ℝ)} (h : SubdividedBy L K) {a b : Fin 3 → ℝ}
    (hab : (a, b) ∈ L.dedges) (ht : 0 < turn a b) {s : ℝ} (s0 : 0 ≤ s) (s1 : s < 1) :
    ∃ τ τ', 0 ≤ τ ∧ τ ≤ s ∧ s < τ' ∧ τ' ≤ 1 ∧ (pt a b τ, pt a b τ') ∈ K.dedges := by
  have inj : ∀ {τ τ' : ℝ}, pt a b τ = pt a b τ' → τ = τ' := fun {τ τ'} e => by
    have h1 := turn_pt a b τ τ'
    rw [e] at h1
    have : turn (pt a b τ') (pt a b τ') = 0 := by unfold turn; ring
    rw [this] at h1
    have := (mul_eq_zero.1 h1.symm).resolve_right ht.ne'
    linarith
  -- an edge of the subdivision from a point of `[a, b)`
  have next : ∀ {τ : ℝ}, 0 ≤ τ → τ < 1 → pt a b τ ∈ vset K →
      ∃ τ', τ < τ' ∧ τ' ≤ 1 ∧ (pt a b τ, pt a b τ') ∈ K.dedges := by
    rintro τ t0 t1 ⟨⟨x, y⟩, hxy, rfl⟩
    obtain ⟨a', b', hab', κ, κ', h0, h1, h2, e1, e2⟩ := h.edge _ hxy
    simp only at e1 e2
    have hee : (a, b) = (a', b') := by
      by_contra hne
      have ta : turn a a = 0 := by unfold turn; ring
      rcases L.dedges_meet hab hab' hne (pt_mem t0 t1.le) (e1 ▸ pt_mem h0 (by linarith)) with
        ⟨h3, -⟩ | ⟨-, h3⟩
      · have := inj (h3.trans pt_one.symm); linarith
      · have h4 : pt a' b' κ = b' := e1.symm.trans h3
        have h5 : (1 - κ) • (b' - a') = 0 := by
          have : b' - pt a' b' κ = (1 - κ) • (b' - a') := by unfold pt; module
          rw [← this, h4, sub_self]
        have h6 : b' = a' := sub_eq_zero.1 ((eq_zero_or_eq_zero_of_smul_eq_zero h5).resolve_left (by linarith))
        exact PolygonalLink.dedges_ne hab' h6.symm
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hee
    exact ⟨κ', by rw [inj e1]; exact h1, h2, e2 ▸ hxy⟩
  -- the last vertex of the subdivision before the point
  have hfin : {τ : ℝ | 0 ≤ τ ∧ τ ≤ s ∧ pt a b τ ∈ vset K}.Finite :=
    ((vset_finite K).preimage fun x _ y _ e => inj e).subset fun τ hτ => hτ.2.2
  obtain ⟨q, hq⟩ := h.vtx _ hab
  obtain ⟨τ, ⟨t0, t1, t2⟩, hmax⟩ := hfin.exists_maximal
    ⟨0, le_rfl, s0, by rw [pt_zero]; exact ⟨_, hq, rfl⟩⟩
  obtain ⟨τ', h1, h2, h3⟩ := next t0 (by linarith) t2
  refine ⟨τ, τ', t0, t1, ?_, h2, h3⟩
  by_contra hc; push_neg at hc
  have := hmax ⟨by linarith, hc, end_mem_vset h3⟩ h1.le
  linarith

/-- **The edges are given by the half-planes.** -/
theorem edges_subset (h : AngData M σ d D) (h' : AngData M' σ' d' D') (s : SubdividedBy L h.link)
    (s' : SubdividedBy L h'.link) (hd : ∀ v, OnDir M d v ↔ OnDir M' d' v) :
    h.link.dedges ⊆ h'.link.dedges := by
  rintro ⟨x, y⟩ he
  obtain ⟨a, b, hab, κ, κ', h0, h1, h2, e1, e2⟩ := s.edge _ he
  simp only at e1 e2
  subst e1; subst e2
  have ht : 0 < turn a b := by
    have := PolygonalLink.isBraided_iff.1 h.braided _ he
    simp only [turn_pt] at this
    exact pos_of_mul_pos_right this (by linarith)
  obtain ⟨τ, τ', t0, t1, t2, t3, he'⟩ := s'.cover hab ht h0 (h1.trans_le h2)
  -- a vertex of one is not inside an edge of the other
  have inside : ∀ {u v w : ℝ}, u < w → w < v → ∃ κ, 0 < κ ∧ κ < 1 ∧
      pt (pt a b u) (pt a b v) κ = pt a b w := fun {u v w} h1 h2 => by
    refine ⟨(w - u) / (v - u), div_pos (by linarith) (by linarith), by rw [div_lt_one] <;> linarith, ?_⟩
    have : (w - u) / (v - u) * (v - u) = w - u := div_mul_cancel₀ _ (by linarith)
    generalize (w - u) / (v - u) = r at this ⊢
    obtain rfl : w = u + r * (v - u) := by linarith
    unfold pt; module
  have o := h.edge_onDir he
  have o' := h'.edge_onDir he'
  have n' : ∀ {w : ℝ}, τ < w → w < τ' → ¬ OnDir M d (hor (pt a b w)) := fun {w} h1 h2 hw => by
    obtain ⟨r, r0, r1, er⟩ := inside h1 h2
    exact h'.not_onDir he' r0 r1 (by simp only; rw [er]; exact (hd _).1 hw)
  have n : ∀ {w : ℝ}, κ < w → w < κ' → ¬ OnDir M' d' (hor (pt a b w)) := fun {w} h1 h2 hw => by
    obtain ⟨r, r0, r1, er⟩ := inside h1 h2
    exact h.not_onDir he r0 r1 (by simp only; rw [er]; exact (hd _).2 hw)
  obtain rfl : τ = κ := by
    by_contra hne
    exact n' (lt_of_le_of_ne t1 hne) t2 o.1
  obtain rfl : τ' = κ' := by
    rcases lt_trichotomy τ' κ' with hl | hl | hl
    · exact absurd o'.2 (n t2 hl)
    · exact hl
    · exact absurd o.2 (n' h1 hl)
  exact he'

theorem edges_of_onDir (h : AngData M σ d D) (h' : AngData M' σ' d' D') (s : SubdividedBy L h.link)
    (s' : SubdividedBy L h'.link) (hd : ∀ v, OnDir M d v ↔ OnDir M' d' v) :
    angEdges M σ d D = angEdges M' σ' d' D' := by
  rw [← h.link_dedges, ← h'.link_dedges]
  exact (edges_subset h h' s s' hd).antisymm (edges_subset h' h s' s fun v => (hd v).symm)

/-! ## Independence -/

lemma AngData.dir_ne (h : AngData M σ d D) {k : ℕ} (hk : k < M) : d k ≠ 0 :=
  ne_zero_of_det2_pos (h.det k hk)

/-- **Two cuttings of one closed braid by half-planes have the same class.** -/
theorem independent (hMV : MoveVertexAll) : Independent hMV := by
  intro L S S'
  obtain ⟨M₁, d₁, D₁, h₁, s₁, c₁, o₁⟩ := exists_common hMV S.ang S'.d S'.M fun i hi => S'.ang.dir_ne hi
  obtain ⟨M₂, d₂, D₂, h₂, s₂, c₂, o₂⟩ := exists_common hMV S'.ang S.d S.M fun i hi => S.ang.dir_ne hi
  obtain ⟨β₁, k₁⟩ := box_class (hMV _ _ _ _) h₁
  obtain ⟨β₂, k₂⟩ := box_class (hMV _ _ _ _) h₂
  rw [c₁ _ _ (S.locClass_cls hMV) k₁, c₂ _ _ (S'.locClass_cls hMV) k₂]
  exact locClass_of_edges hMV h₁ h₂ (edges_of_onDir h₁ h₂ (S.sub.trans s₁) (S'.sub.trans s₂) fun v => by
    rw [o₁, o₂, or_comm]) k₁ k₂

end QOU.MathlibExt.PL
