/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.PlanePath

set_option autoImplicit false

/-!
# The plane of a connected sum in general position

The plane `φ = c` splits `M` into `M₁` and `M₂` at the vertices `p` and `q`. It is moved a little to `φ = c'`.

* `Through K φ c p q` : the link `K` goes through the plane `φ = c` exactly twice, down at `p` and up at `q`,
* `SplitAt.exists_shift` : let `c'` be a little larger than `c`, and let `K` subdivide `M` with no edge across `φ = c'`. **Then `K` goes through
  `φ = c'` exactly twice. The part of `K` below this plane, closed up by two segments above the plane, has the type of `M₁`, and the part
  above, closed up below, has the type of `M₂`.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c c' : ℝ} {p q : Fin 3 → ℝ} {M M₁ M₂ N K : PolygonalLink ℝ (Fin 3 → ℝ)}

/-- **The link goes through the plane down at `p` and up at `q`, and nowhere else.** -/
structure Through (K : PolygonalLink ℝ (Fin 3 → ℝ)) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) (p q : Fin 3 → ℝ) : Prop where
  hne : p ≠ q
  hp : φ p = c
  hq : φ q = c
  side : ∀ e ∈ K.dedges, (φ e.1 ≤ c ∧ φ e.2 ≤ c) ∨ (c ≤ φ e.1 ∧ c ≤ φ e.2)
  fst : ∀ e ∈ K.dedges, φ e.1 = c → e.1 = p ∨ e.1 = q
  snd : ∀ e ∈ K.dedges, φ e.2 = c → e.2 = p ∨ e.2 = q
  pout : ∃ y, (p, y) ∈ K.dedges ∧ φ y < c
  pin : ∃ x, (x, p) ∈ K.dedges ∧ c < φ x
  qin : ∃ y, (y, q) ∈ K.dedges ∧ φ y < c
  qout : ∃ x, (q, x) ∈ K.dedges ∧ c < φ x

/-- The edges below the plane. -/
def lowEdges (K : PolygonalLink ℝ (Fin 3 → ℝ)) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ)) :=
  {e ∈ K.dedges | φ e.1 < c ∨ φ e.2 < c}

namespace Through

lemma neg (h : Through K φ c p q) : Through K (-φ) (-c) q p where
  hne := h.hne.symm
  hp := by simpa using h.hq
  hq := by simpa using h.hp
  side e he := by simpa using (h.side e he).symm
  fst e he h' := (h.fst e he (by simpa using h')).symm
  snd e he h' := (h.snd e he (by simpa using h')).symm
  pout := by obtain ⟨x, h1, h2⟩ := h.qout; exact ⟨x, h1, by simpa using h2⟩
  pin := by obtain ⟨x, h1, h2⟩ := h.qin; exact ⟨x, h1, by simpa using h2⟩
  qin := by obtain ⟨x, h1, h2⟩ := h.pin; exact ⟨x, h1, by simpa using h2⟩
  qout := by obtain ⟨x, h1, h2⟩ := h.pout; exact ⟨x, h1, by simpa using h2⟩

/-- No edge is in the plane. -/
lemma nplane (h : Through K φ c p q) {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)} (he : e ∈ K.dedges) (h1 : φ e.1 = c) : φ e.2 ≠ c := by
  obtain ⟨a, b⟩ := e
  rcases h.fst _ he h1 with rfl | rfl
  · obtain ⟨y, h2, h3⟩ := h.pout
    rw [show b = y from dedges_fst_unique he h2]; exact h3.ne
  · obtain ⟨y, h2, h3⟩ := h.qout
    rw [show b = y from dedges_fst_unique he h2]; exact h3.ne'

lemma low_le (h : Through K φ c p q) {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)} (he : e ∈ lowEdges K φ c) : φ e.1 ≤ c ∧ φ e.2 ≤ c := by
  rcases h.side e he.1 with h1 | h1
  · exact h1
  · rcases he.2 with h2 | h2 <;> [exact absurd h1.1 (not_le.2 h2); exact absurd h1.2 (not_le.2 h2)]

lemma low_fst (h : Through K φ c p q) {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)} (he : e ∈ lowEdges K φ c) (h1 : φ e.1 = c) : e.1 = p := by
  refine (h.fst e he.1 h1).resolve_right fun h2 => ?_
  obtain ⟨y, h3, h4⟩ := h.qout
  obtain ⟨a, b⟩ := e
  obtain rfl : a = q := h2
  have := (h.low_le he).2
  rw [show b = y from dedges_fst_unique he.1 h3] at this
  exact absurd this (not_le.2 h4)

end Through

/-! ## Subdivisions -/

lemma map_pt (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (a b : Fin 3 → ℝ) (τ : ℝ) : φ (pt a b τ) = φ a + τ * (φ b - φ a) := by
  unfold pt; rw [map_add, map_smul, map_sub, smul_eq_mul]

/-- The first piece of an edge. -/
lemma SubdividedBy.of_fst (h : SubdividedBy N K) {v w : Fin 3 → ℝ} (hv : (v, w) ∈ N.dedges) {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)} (he : e ∈ K.dedges) (h1 : e.1 = v) :
    ∃ τ, 0 < τ ∧ e.2 = pt v w τ := by
  obtain ⟨a, b, hab, τ, τ', h0, h1', h2, h3, h4⟩ := h.edge e he
  have hne := dedges_ne hab
  have key : (a, b) = (v, w) := by
    by_contra hcon
    rcases dedges_meet hab hv hcon (x := v) (by rw [← h1, h3]; exact pt_mem h0 (by linarith)) (left_mem_segment ℝ _ _) with ⟨g, -⟩ | ⟨-, g⟩
    · have := pt_injective hne ((h3.symm.trans (h1.trans g)).trans pt_one.symm); linarith
    · exact dedges_ne hv g
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj key
  exact ⟨τ', by linarith, h4⟩

/-- The last piece of an edge. -/
lemma SubdividedBy.of_snd (h : SubdividedBy N K) {v w : Fin 3 → ℝ} (hv : (w, v) ∈ N.dedges) {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)} (he : e ∈ K.dedges) (h1 : e.2 = v) :
    ∃ τ, τ < 1 ∧ e.1 = pt w v τ := by
  obtain ⟨a, b, hab, τ, τ', h0, h1', h2, h3, h4⟩ := h.edge e he
  have hne := dedges_ne hab
  have key : (a, b) = (w, v) := by
    by_contra hcon
    rcases dedges_meet hab hv hcon (x := v) (by rw [← h1, h4]; exact pt_mem (by linarith) h2) (right_mem_segment ℝ _ _) with ⟨-, g⟩ | ⟨g, -⟩
    · exact dedges_ne hv g.symm
    · have := pt_injective hne ((h4.symm.trans (h1.trans g)).trans pt_zero.symm); linarith
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj key
  exact ⟨τ, by linarith, h3⟩

/-- A point where an edge crosses the plane is a vertex of a subdivision without edges across the plane. -/
lemma SubdividedBy.mem_vset (h : SubdividedBy N K) (hside : ∀ e ∈ K.dedges, (φ e.1 ≤ c ∧ φ e.2 ≤ c) ∨ (c ≤ φ e.1 ∧ c ≤ φ e.2)) {a b : Fin 3 → ℝ}
    (hab : (a, b) ∈ N.dedges) {κ : ℝ} (k0 : 0 ≤ κ) (k1 : κ < 1) (hκ : φ (pt a b κ) = c) (hne : φ a ≠ φ b) : pt a b κ ∈ vset K := by
  obtain ⟨τ, τ', h0, h1, h2, h3, h4⟩ := h.exists_piece hab k0 k1
  rcases h1.eq_or_lt with rfl | h1
  · exact ⟨_, h4, rfl⟩
  exfalso
  have := hside _ h4
  simp only [map_pt] at this hκ
  have e1 : φ a + τ * (φ b - φ a) - c = (τ - κ) * (φ b - φ a) := by linarith
  have e2 : φ a + τ' * (φ b - φ a) - c = (τ' - κ) * (φ b - φ a) := by linarith
  rcases lt_or_gt_of_ne hne with g | g
  · have f1 : (τ - κ) * (φ b - φ a) < 0 := mul_neg_of_neg_of_pos (by linarith) (by linarith)
    have f2 : 0 < (τ' - κ) * (φ b - φ a) := mul_pos (by linarith) (by linarith)
    rcases this with ⟨g1, g2⟩ | ⟨g1, g2⟩ <;> linarith
  · have f1 : 0 < (τ - κ) * (φ b - φ a) := mul_pos_of_neg_of_neg (by linarith) (by linarith)
    have f2 : (τ' - κ) * (φ b - φ a) < 0 := mul_neg_of_pos_of_neg (by linarith) (by linarith)
    rcases this with ⟨g1, g2⟩ | ⟨g1, g2⟩ <;> linarith

/-- **A subdivision goes through the plane at the same points.** -/
theorem SubdividedBy.through (h : SubdividedBy N K) (T : Through N φ c p q) : Through K φ c p q := by
  have str : ∀ {a b : Fin 3 → ℝ}, (a, b) ∈ N.dedges → ∀ {τ}, 0 ≤ τ → τ ≤ 1 → φ (pt a b τ) = c → τ = 0 ∨ τ = 1 := fun {a b} hab {τ} t0 t1 e => by
    by_contra hcon
    push_neg at hcon
    have p0 : 0 < τ := lt_of_le_of_ne t0 hcon.1.symm
    have p1 : τ < 1 := lt_of_le_of_ne t1 hcon.2
    rw [map_pt] at e
    have np := T.nplane hab
    simp only at np
    have e' : (1 - τ) * (φ a - c) + τ * (φ b - c) = 0 := by linarith
    rcases T.side _ hab with ⟨g1, g2⟩ | ⟨g1, g2⟩
    · simp only at g1 g2
      have f1 : (1 - τ) * (φ a - c) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) (by linarith)
      have f2 : τ * (φ b - c) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) (by linarith)
      have f3 : φ a - c = 0 := (mul_eq_zero.1 (by linarith : (1 - τ) * (φ a - c) = 0)).resolve_left (by linarith)
      have f4 : φ b - c = 0 := (mul_eq_zero.1 (by linarith : τ * (φ b - c) = 0)).resolve_left (by linarith)
      exact np (by linarith) (by linarith)
    · simp only at g1 g2
      have f1 : 0 ≤ (1 - τ) * (φ a - c) := mul_nonneg (by linarith) (by linarith)
      have f2 : 0 ≤ τ * (φ b - c) := mul_nonneg (by linarith) (by linarith)
      have f3 : φ a - c = 0 := (mul_eq_zero.1 (by linarith : (1 - τ) * (φ a - c) = 0)).resolve_left (by linarith)
      have f4 : φ b - c = 0 := (mul_eq_zero.1 (by linarith : τ * (φ b - c) = 0)).resolve_left (by linarith)
      exact np (by linarith) (by linarith)
  refine ⟨T.hne, T.hp, T.hq, fun e he => ?_, fun e he h1 => ?_, fun e he h1 => ?_, ?_, ?_, ?_, ?_⟩
  · obtain ⟨a, b, hab, τ, τ', h0, h1, h2, h3, h4⟩ := h.edge e he
    rw [h3, h4]
    refine (T.side _ hab).imp (fun g => ⟨?_, ?_⟩) fun g => ⟨?_, ?_⟩
    · exact (convex_halfSpace_le φ.isLinear c).segment_subset g.1 g.2 (pt_mem h0 (by linarith))
    · exact (convex_halfSpace_le φ.isLinear c).segment_subset g.1 g.2 (pt_mem (by linarith) h2)
    · exact (convex_halfSpace_ge φ.isLinear c).segment_subset g.1 g.2 (pt_mem h0 (by linarith))
    · exact (convex_halfSpace_ge φ.isLinear c).segment_subset g.1 g.2 (pt_mem (by linarith) h2)
  · obtain ⟨a, b, hab, τ, τ', h0, h1', h2, h3, h4⟩ := h.edge e he
    have h5 : τ = 0 := (str hab h0 (by linarith) (h3 ▸ h1)).resolve_right (by linarith)
    rw [h5, pt_zero] at h3
    rw [h3] at h1 ⊢; exact T.fst _ hab h1
  · obtain ⟨a, b, hab, τ, τ', h0, h1', h2, h3, h4⟩ := h.edge e he
    have h5 : τ' = 1 := (str hab (by linarith) h2 (h4 ▸ h1)).resolve_left (by linarith)
    rw [h5, pt_one] at h4
    rw [h4] at h1 ⊢; exact T.snd _ hab h1
  · obtain ⟨y, h1, h2⟩ := T.pout
    obtain ⟨u, hu⟩ := h.vtx _ h1
    obtain ⟨τ, h3, h4⟩ := h.of_fst h1 hu rfl
    refine ⟨u, hu, ?_⟩
    simp only at h4
    rw [h4, map_pt, T.hp]; nlinarith
  · obtain ⟨x, h1, h2⟩ := T.pin
    obtain ⟨u, hu⟩ := h.vtx _ T.pout.choose_spec.1
    obtain ⟨⟨⟨w, v⟩, hw⟩, h5⟩ := K.edgeSystem.starts ⟨_, hu⟩
    obtain rfl : v = p := h5
    obtain ⟨τ, h3, h4⟩ := h.of_snd h1 hw rfl
    refine ⟨w, hw, ?_⟩
    simp only at h4
    rw [h4, map_pt, T.hp]; nlinarith
  · obtain ⟨x, h1, h2⟩ := T.qin
    obtain ⟨u, hu⟩ := h.vtx _ T.qout.choose_spec.1
    obtain ⟨⟨⟨w, v⟩, hw⟩, h5⟩ := K.edgeSystem.starts ⟨_, hu⟩
    obtain rfl : v = q := h5
    obtain ⟨τ, h3, h4⟩ := h.of_snd h1 hw rfl
    refine ⟨w, hw, ?_⟩
    simp only at h4
    rw [h4, map_pt, T.hq]; nlinarith
  · obtain ⟨y, h1, h2⟩ := T.qout
    obtain ⟨u, hu⟩ := h.vtx _ h1
    obtain ⟨τ, h3, h4⟩ := h.of_fst h1 hu rfl
    refine ⟨u, hu, ?_⟩
    simp only at h4
    rw [h4, map_pt, T.hq]; nlinarith

/-- **The pieces of the lower edges are the lower edges.** -/
lemma SubdividedBy.onEdges_low (h : SubdividedBy N K) (T : Through N φ c p q) {A : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} (hA : A = lowEdges N φ c) :
    onEdges K A = lowEdges K φ c := by
  have TK := h.through T
  subst hA
  ext e
  constructor
  · rintro ⟨he, f, hf, h1, h2⟩
    have g := T.low_le hf
    have g1 : φ e.1 ≤ c := (convex_halfSpace_le φ.isLinear c).segment_subset g.1 g.2 h1
    have g2 : φ e.2 ≤ c := (convex_halfSpace_le φ.isLinear c).segment_subset g.1 g.2 h2
    refine ⟨he, ?_⟩
    by_contra hcon
    push_neg at hcon
    exact TK.nplane he (le_antisymm g1 hcon.1) (le_antisymm g2 hcon.2)
  · rintro ⟨he, hlt⟩
    obtain ⟨a, b, hab, τ, τ', h0, h1, h2, h3, h4⟩ := h.edge e he
    have m1 : e.1 ∈ segment ℝ a b := h3 ▸ pt_mem h0 (by linarith)
    have m2 : e.2 ∈ segment ℝ a b := h4 ▸ pt_mem (by linarith) h2
    refine ⟨he, (a, b), ⟨hab, ?_⟩, m1, m2⟩
    by_contra hcon
    push_neg at hcon
    have g1 : c ≤ φ e.1 := (convex_halfSpace_ge φ.isLinear c).segment_subset hcon.1 hcon.2 m1
    have g2 : c ≤ φ e.2 := (convex_halfSpace_ge φ.isLinear c).segment_subset hcon.1 hcon.2 m2
    rcases hlt with h | h <;> linarith

/-! ## The shift -/

/-- A point of an edge at a given level between its ends. -/
lemma exists_level {a b : Fin 3 → ℝ} (h : φ a < c' ∧ c' < φ b ∨ φ b < c' ∧ c' < φ a) : ∃ κ, 0 < κ ∧ κ < 1 ∧ φ (pt a b κ) = c' := by
  have hd : φ b - φ a ≠ 0 := fun e => by rcases h with h | h <;> linarith
  have e : (c' - φ a) / (φ b - φ a) * (φ b - φ a) = c' - φ a := div_mul_cancel₀ _ hd
  refine ⟨(c' - φ a) / (φ b - φ a), ?_, ?_, by rw [map_pt, e]; ring⟩
  · rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact div_pos (by linarith) (by linarith)
    · exact div_pos_of_neg_of_neg (by linarith) (by linarith)
  · rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · rw [div_lt_one (by linarith)]; linarith
    · rw [div_lt_one_of_neg (by linarith)]; linarith

/-- The two edges of `M` at `p` and at `q` above the plane, and the others. -/
structure Upper (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) (p q x y : Fin 3 → ℝ) (A B : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) : Prop where
  hne : p ≠ q
  hp : φ p = c
  hq : φ q = c
  hx : c < φ x
  hy : c < φ y
  hxB : (x, p) ∈ B
  hyB : (q, y) ∈ B
  low : ∀ e ∈ A, φ e.1 ≤ c ∧ φ e.2 ≤ c
  high : ∀ e ∈ B, c ≤ φ e.1 ∧ c ≤ φ e.2
  fst : ∀ e ∈ B, φ e.1 = c → e = (q, y)
  snd : ∀ e ∈ B, φ e.2 = c → e = (x, p)

lemma SplitAt.exists_upper (h : SplitAt φ c p q M M₁ M₂) :
    ∃ x y A B, Upper φ c p q x y A B ∧ M.dedges = A ∪ B ∧ M₁.dedges = insert (q, p) A ∧ M₂.dedges = insert (p, q) B ∧
      (q, p) ∉ A ∧ (p, q) ∉ B := by
  obtain ⟨A, B, hne, hp, hq, hA, hB, e, e₁, e₂⟩ := h
  -- no edge of `B` is in the plane
  have flat : ∀ f ∈ M₂.dedges, f ∈ B → ¬(φ f.1 = c ∧ φ f.2 = c) := fun f hf hfB ⟨g1, g2⟩ => by
    have hfne : f.1 ≠ f.2 := dedges_ne (a := f.1) (b := f.2) hf
    have hm := (hB f hfB (pt f.1 f.2 (1 / 2)) (pt_mem (by norm_num) (by norm_num))).2 (by rw [map_pt, g1, g2]; ring)
    have k1 := (hB f hfB f.1 (left_mem_segment ℝ _ _)).2 g1
    have k2 := (hB f hfB f.2 (right_mem_segment ℝ _ _)).2 g2
    have n1 : pt f.1 f.2 (1 / 2) ≠ f.1 := fun q => by have := pt_injective hfne (q.trans pt_zero.symm); norm_num at this
    have n2 : pt f.1 f.2 (1 / 2) ≠ f.2 := fun q => by have := pt_injective hfne (q.trans pt_one.symm); norm_num at this
    rcases hm with hm | hm <;> rcases k1 with k1 | k1 <;> rcases k2 with k2 | k2
    all_goals first
      | exact n1 (hm.trans k1.symm)
      | exact n2 (hm.trans k2.symm)
      | exact hfne (k1.trans k2.symm)
  have hpqM : (p, q) ∈ M₂.dedges := by rw [e₂]; exact Or.inl rfl
  have hBM : ∀ f ∈ B, f ∈ M₂.dedges := fun f hf => by rw [e₂]; exact Or.inr hf
  have hpqB : (p, q) ∉ B := fun h => flat _ hpqM h ⟨hp, hq⟩
  obtain ⟨⟨⟨x, p'⟩, hx⟩, h1⟩ := M₂.edgeSystem.starts ⟨_, hpqM⟩
  obtain rfl : p' = p := h1
  obtain ⟨⟨⟨q', y⟩, hy⟩, h1⟩ := M₂.edgeSystem.ends ⟨_, hpqM⟩
  obtain rfl : q' = q := h1
  have hxB : (x, p') ∈ B := by
    have := hx; rw [e₂] at this
    exact this.resolve_left fun h => hne (congrArg Prod.snd h)
  have hyB : (q', y) ∈ B := by
    have := hy; rw [e₂] at this
    exact this.resolve_left fun h => hne (congrArg Prod.fst h).symm
  have hi : ∀ f ∈ B, c ≤ φ f.1 ∧ c ≤ φ f.2 := fun f hf => ⟨(hB f hf _ (left_mem_segment ℝ _ _)).1, (hB f hf _ (right_mem_segment ℝ _ _)).1⟩
  refine ⟨x, y, A, B, ⟨hne, hp, hq, ?_, ?_, hxB, hyB, fun f hf => ⟨(hA f hf _ (left_mem_segment ℝ _ _)).1, (hA f hf _ (right_mem_segment ℝ _ _)).1⟩, hi,
    ?_, ?_⟩, e, e₁, e₂, fun h => ?_, hpqB⟩
  · exact lt_of_le_of_ne (hi _ hxB).1 fun h => flat _ hx hxB ⟨h.symm, hp⟩
  · exact lt_of_le_of_ne (hi _ hyB).2 fun h => flat _ hy hyB ⟨hq, h.symm⟩
  · rintro ⟨a, b⟩ hf h1
    rcases (hB _ hf a (left_mem_segment ℝ _ _)).2 h1 with rfl | rfl
    · exact (hpqB (by rwa [dedges_fst_unique hpqM (hBM _ hf)])).elim
    · rw [dedges_fst_unique hy (hBM _ hf)]
  · rintro ⟨a, b⟩ hf h1
    rcases (hB _ hf b (right_mem_segment ℝ _ _)).2 h1 with rfl | rfl
    · rw [dedges_snd_unique hx (hBM _ hf)]
    · exact (hpqB (by rwa [dedges_snd_unique hpqM (hBM _ hf)])).elim
  · have hm := (hA _ h (pt q' p' (1 / 2)) (pt_mem (by norm_num) (by norm_num))).2 (by rw [map_pt, hp, hq]; ring)
    rcases hm with hm | hm
    · have := pt_injective hne.symm (hm.trans pt_one.symm); norm_num at this
    · have := pt_injective hne.symm (hm.trans pt_zero.symm); norm_num at this

section shift

variable {x y p' q' : Fin 3 → ℝ} {A B : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))}

/-- The link `M` with the points `p'` and `q'`. -/
lemma shift_through (U : Upper φ c p q x y A B) (hN : N.dedges = A ∪ {(q, q'), (p', p)} ∪ (B \ {(q, y), (x, p)} ∪ {(q', y), (x, p')})) (hcc : c < c')
    (hp' : φ p' = c') (hq' : φ q' = c') (hne : p' ≠ q') (hv1 : ∀ e ∈ B, c < φ e.1 → c' < φ e.1) (hv2 : ∀ e ∈ B, c < φ e.2 → c' < φ e.2) :
    Through N φ c' p' q' ∧ lowEdges N φ c' = A ∪ {(q, q'), (p', p)} ∧
      lowEdges N (-φ) (-c') = B \ {(q, y), (x, p)} ∪ {(q', y), (x, p')} := by
  have hxc := hv1 _ U.hxB U.hx
  have hyc := hv2 _ U.hyB U.hy
  have hB : ∀ e ∈ B \ {(q, y), (x, p)}, c' < φ e.1 ∧ c' < φ e.2 := fun e ⟨he, hne⟩ =>
    ⟨hv1 e he (lt_of_le_of_ne (U.high e he).1 fun h => hne (Or.inl (U.fst e he h.symm))),
      hv2 e he (lt_of_le_of_ne (U.high e he).2 fun h => hne (Or.inr (U.snd e he h.symm)))⟩
  simp only at hxc hyc
  refine ⟨?_, ?_, ?_⟩
  · refine ⟨hne, hp', hq', fun e he => ?_, fun e he h => ?_, fun e he h => ?_, ⟨p, ?_, U.hp ▸ hcc⟩, ⟨x, ?_, hxc⟩, ⟨q, ?_, U.hq ▸ hcc⟩, ⟨y, ?_, hyc⟩⟩
    · rw [hN] at he
      rcases he with (he | rfl | rfl) | (he | rfl | rfl)
      · have := U.low e he; exact Or.inl ⟨by linarith, by linarith⟩
      · exact Or.inl ⟨by simp only [U.hq]; exact hcc.le, hq'.le⟩
      · exact Or.inl ⟨hp'.le, by simp only [U.hp]; exact hcc.le⟩
      · have := hB e he; exact Or.inr ⟨this.1.le, this.2.le⟩
      · exact Or.inr ⟨hq'.ge, hyc.le⟩
      · exact Or.inr ⟨hxc.le, hp'.ge⟩
    · rw [hN] at he
      rcases he with (he | rfl | rfl) | (he | rfl | rfl)
      · have := U.low e he; linarith
      · simp only [U.hq] at h; linarith
      · exact Or.inl rfl
      · have := hB e he; linarith
      · exact Or.inr rfl
      · simp only at h; linarith
    · rw [hN] at he
      rcases he with (he | rfl | rfl) | (he | rfl | rfl)
      · have := U.low e he; linarith
      · exact Or.inr rfl
      · simp only [U.hp] at h; linarith
      · have := hB e he; linarith
      · simp only at h; linarith
      · exact Or.inl rfl
    all_goals rw [hN]
    exacts [Or.inl (Or.inr (Or.inr rfl)), Or.inr (Or.inr (Or.inr rfl)), Or.inl (Or.inr (Or.inl rfl)), Or.inr (Or.inr (Or.inl rfl))]
  · ext e
    constructor
    · rintro ⟨he, hlt⟩
      rw [hN] at he
      refine he.resolve_right ?_
      rintro (he | rfl | rfl)
      · have := hB e he; rcases hlt with h | h <;> linarith
      · simp only at hlt; rcases hlt with h | h <;> linarith
      · simp only at hlt; rcases hlt with h | h <;> linarith
    · intro he
      refine ⟨hN ▸ Or.inl he, ?_⟩
      rcases he with he | rfl | rfl
      · have := U.low e he; exact Or.inl (by linarith)
      · exact Or.inl (U.hq ▸ hcc)
      · exact Or.inr (U.hp ▸ hcc)
  · ext e
    constructor
    · rintro ⟨he, hlt⟩
      simp only [LinearMap.neg_apply, neg_lt_neg_iff] at hlt
      rw [hN] at he
      refine he.resolve_left ?_
      rintro (he | rfl | rfl)
      · have := U.low e he; rcases hlt with h | h <;> linarith
      · simp only [U.hq] at hlt; rcases hlt with h | h <;> linarith
      · simp only [U.hp] at hlt; rcases hlt with h | h <;> linarith
    · intro he
      refine ⟨hN ▸ Or.inr he, ?_⟩
      simp only [LinearMap.neg_apply, neg_lt_neg_iff]
      rcases he with he | rfl | rfl
      exacts [Or.inl (hB e he).1, Or.inr hyc, Or.inl hxc]

/-- **The lower summand**, closed up above the new plane. -/
lemma shift_low (hne : p ≠ q) (hp : φ p = c) (hq : φ q = c) (low : ∀ e ∈ A, φ e.1 ≤ c ∧ φ e.2 ≤ c) (hM : M₁.dedges = insert (q, p) A) (hA : (q, p) ∉ A) (hcc : c < c')
    (hp' : φ p' = c') (hq' : φ q' = c') (hne' : p' ≠ q') (hd : Disjoint (segment ℝ q q') (segment ℝ p p')) {z : Fin 3 → ℝ} (hz : c' < φ z) :
    ∃ G : PolygonalLink ℝ (Fin 3 → ℝ), DeltaEquiv M₁ G ∧ G.dedges = {(q', z), (z, p')} ∪ (A ∪ {(q, q'), (p', p)}) := by
  have lo : ∀ e ∈ A, ∀ u ∈ segment ℝ e.1 e.2, φ u ≤ c := fun e he u hu => (convex_halfSpace_le φ.isLinear c).segment_subset (low e he).1 (low e he).2 hu
  -- the first triangle
  obtain ⟨P₁, a1, a2⟩ := M₁.exists_isDelta (a := q) (b := p) (c := q') (by rw [hM]; exact Or.inl rfl) (fun h => by rw [h] at hq'; linarith) (fun h => by rw [h] at hq'; linarith)
    (sides_meet hq hp (hq' ▸ hcc) hne.symm) (by
      rintro e he u ⟨hu, hu'⟩
      rw [hM] at he
      rcases he with rfl | he
      · exact hu'
      · exact tri_level hq hp (hq' ▸ hcc) hu (lo e he u hu'))
  -- the point `p` alone is at the level `c`
  have bot : ∀ u ∈ convexHull ℝ {q', p, p'}, φ u ≤ c → u = p := fun u hu h => by
    obtain ⟨α, β, γ, h1, h2, h3, h4, rfl⟩ := exists_bary hu
    simp only [map_add, map_smul, smul_eq_mul, hp, hp', hq'] at h
    have h5 : (α + γ) * (c' - c) ≤ 0 := by
      obtain rfl : β = 1 - α - γ := by linarith
      linarith
    have h6 : α + γ ≤ 0 := by by_contra hcon; push_neg at hcon; have := mul_pos hcon (sub_pos.2 hcc); linarith
    rw [show α = 0 by linarith, show γ = 0 by linarith, show β = 1 by linarith]; module
  have m2 : (q', p) ∈ P₁.dedges := a2.cb
  obtain ⟨P₂, b1, b2⟩ := P₁.exists_isDelta (a := q') (b := p) (c := p') m2 hne' (fun h => by rw [h] at hp'; linarith) (by
      rintro u ⟨hu, hu'⟩
      have h1 : c' ≤ φ u := (convex_halfSpace_ge φ.isLinear c').segment_subset hq'.ge hp'.ge hu
      obtain ⟨s, t, s0, t0, st, rfl⟩ := hu'
      simp only [map_add, map_smul, smul_eq_mul, hp, hp'] at h1
      have h2 : t * (c' - c) ≤ 0 := by
        obtain rfl : s = 1 - t := by linarith
        linarith
      have h3 : t ≤ 0 := by by_contra hcon; push_neg at hcon; have := mul_pos hcon (sub_pos.2 hcc); linarith
      rw [mem_singleton_iff, show t = 0 by linarith, show s = 1 by linarith]; module) (by
      rintro e he u ⟨hu, hu'⟩
      rcases a2.cases he with ⟨he, hne⟩ | rfl | rfl
      · rw [hM] at he
        rw [bot u hu (lo e (he.resolve_left hne) u hu')]; exact right_mem_segment ℝ _ _
      · rw [slab_triangle hcc.ne hp hq hp' hq' hd hu hu']; exact left_mem_segment ℝ _ _
      · exact hu')
  have e2 : P₂.dedges ⊆ insert (q', p') (A ∪ {(q, q'), (p', p)}) := by
    rw [b2.eq, a2.eq, hM]
    rintro e (⟨⟨h | h, h'⟩ | h | h, h''⟩ | h | h)
    exacts [(h' h).elim, Or.inr (Or.inl h), Or.inr (Or.inr (Or.inl h)), (h'' h).elim, Or.inl h, Or.inr (Or.inr (Or.inr h))]
  have hle : ∀ e ∈ A ∪ {(q, q'), (p', p)}, φ e.1 ≤ c' ∧ φ e.2 ≤ c' := by
    rintro e (he | rfl | rfl)
    · have := low e he; exact ⟨by linarith, by linarith⟩
    · exact ⟨by simp only [hq]; exact hcc.le, hq'.le⟩
    · exact ⟨hp'.le, by simp only [hp]; exact hcc.le⟩
  obtain ⟨P₃, d1, d2⟩ := P₂.exists_isDelta (a := q') (b := p') (c := z) b2.ac (fun h => by rw [h] at hz; linarith) (fun h => by rw [h] at hz; linarith)
    (sides_meet hq' hp' hz hne'.symm) (by
      rintro e he u ⟨hu, hu'⟩
      rcases e2 he with rfl | he
      · exact hu'
      · exact tri_level hq' hp' hz hu ((convex_halfSpace_le φ.isLinear c').segment_subset (hle e he).1 (hle e he).2 hu'))
  refine ⟨P₃, Relation.EqvGen.trans _ _ _ a1 (Relation.EqvGen.trans _ _ _ b1 d1), ?_⟩
  -- the edges of the three links
  have stay : ∀ {e}, e ∈ P₁.dedges → e ≠ (q', p) → e ∈ P₂.dedges := fun h h' => by rw [b2.eq]; exact Or.inl ⟨h, h'⟩
  have e3 : A ∪ {(q, q'), (p', p)} ⊆ P₂.dedges := by
    rintro e (he | rfl | rfl)
    · refine stay (by rw [a2.eq, hM]; exact Or.inl ⟨Or.inr he, fun h => hA (h ▸ he)⟩) ?_
      rintro rfl
      have := (low _ he).1; simp only at this; linarith
    · exact stay a2.ac fun h => by have := congrArg φ (congrArg Prod.fst h); simp only at this; linarith
    · exact b2.cb
  rw [d2.eq]
  ext e
  constructor
  · rintro (⟨h, h'⟩ | h)
    exacts [Or.inr ((e2 h).resolve_left h'), Or.inl h]
  · rintro (h | h)
    · exact Or.inr h
    · refine Or.inl ⟨e3 h, ?_⟩
      rintro rfl
      rcases h with h | h | h
      · have := (low _ h).1; simp only at this; linarith
      · have := congrArg φ (congrArg Prod.fst h); simp only at this; linarith
      · exact hne'.symm (congrArg Prod.fst h)

/-- **The upper summand**, closed up below the new plane. -/
lemma shift_high (U : Upper φ c p q x y A B) (hM : M₂.dedges = insert (p, q) B) (hcc : c < c') (hp' : φ p' = c') (hq' : φ q' = c')
    (hd : Disjoint (segment ℝ q q') (segment ℝ p p')) (hqy : q' ∈ openSegment ℝ q y) (hxp : p' ∈ openSegment ℝ x p)
    (hv1 : ∀ e ∈ B, c < φ e.1 → c' < φ e.1) (hv2 : ∀ e ∈ B, c < φ e.2 → c' < φ e.2) :
    ∃ G : PolygonalLink ℝ (Fin 3 → ℝ), DeltaEquiv M₂ G ∧ G.dedges = {(p', p), (p, q')} ∪ (B \ {(q, y), (x, p)} ∪ {(q', y), (x, p')}) := by
  have hxc := hv1 _ U.hxB U.hx
  have hyc := hv2 _ U.hyB U.hy
  simp only at hxc hyc
  have hx := U.hx
  have hy := U.hy
  have hp := U.hp
  have hq := U.hq
  have lev : ∀ {a b : Fin 3 → ℝ}, φ a ≠ φ b → a ≠ b := fun h h' => h (congrArg φ h')
  obtain ⟨Q₁, a1⟩ := exists_isDelta_flat (L := M₂) (by rw [hM]; exact Or.inr U.hyB) hqy
  have hxq : (x, p) ≠ (q, y) := fun h => lev (by rw [hq]; exact hx.ne') (congrArg Prod.fst h)
  obtain ⟨Q₂, a2⟩ := exists_isDelta_flat (L := Q₁) (by rw [a1.eq, hM]; exact Or.inl ⟨Or.inr U.hxB, hxq⟩) hxp
  have e1 : ∀ e, e ∈ Q₂.dedges ↔ e ∈ (B \ {(q, y), (x, p)} ∪ {(q', y), (x, p')}) ∨ e = (p', p) ∨ e = (p, q) ∨ e = (q, q') := fun e => by
    rw [a2.eq, a1.eq, hM]
    constructor
    · rintro (⟨⟨h | h, h1⟩ | h | h, h2⟩ | h | h)
      exacts [Or.inr (Or.inr (Or.inl h)), Or.inl (Or.inl ⟨h, fun h' => h'.elim h1 h2⟩), Or.inr (Or.inr (Or.inr h)), Or.inl (Or.inr (Or.inl h)),
        Or.inl (Or.inr (Or.inr h)), Or.inr (Or.inl h)]
    · have k1 : (p, q) ≠ (x, p) := fun h => U.hne (congrArg Prod.snd h).symm
      have k2 : (p, q) ≠ (q, y) := fun h => U.hne (congrArg Prod.fst h)
      have k3 : (q, q') ≠ (x, p) := fun h => lev (by rw [hq]; exact hx.ne) (congrArg Prod.fst h)
      have k4 : (q', y) ≠ (x, p) := fun h => lev (by rw [hp]; exact hy.ne') (congrArg Prod.snd h)
      rintro ((⟨h, h'⟩ | h | h) | h | h | h)
      · exact Or.inl ⟨Or.inl ⟨Or.inr h, fun g => h' (Or.inl g)⟩, fun g => h' (Or.inr g)⟩
      · exact Or.inl ⟨Or.inr (Or.inr h), h ▸ k4⟩
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr h)
      · exact Or.inl ⟨Or.inl ⟨Or.inl h, h ▸ k2⟩, h ▸ k1⟩
      · exact Or.inl ⟨Or.inr (Or.inl h), h ▸ k3⟩
  have m1 : (p, q) ∈ Q₂.dedges := (e1 _).2 (Or.inr (Or.inr (Or.inl rfl)))
  have m2 : (q, q') ∈ Q₂.dedges := (e1 _).2 (Or.inr (Or.inr (Or.inr rfl)))
  have hhi : ∀ e ∈ (B \ {(q, y), (x, p)} ∪ {(q', y), (x, p')}), c' ≤ φ e.1 ∧ c' ≤ φ e.2 := by
    rintro e (⟨he, hne⟩ | rfl | rfl)
    · exact ⟨(hv1 e he (lt_of_le_of_ne (U.high e he).1 fun h => hne (Or.inl (U.fst e he h.symm)))).le,
        (hv2 e he (lt_of_le_of_ne (U.high e he).2 fun h => hne (Or.inr (U.snd e he h.symm)))).le⟩
    · exact ⟨hq'.ge, hyc.le⟩
    · exact ⟨hxc.le, hp'.ge⟩
  obtain ⟨G, hG⟩ := exists_unvertex m1 m2 (lev (by rw [hp, hq']; exact hcc.ne)) (by
    rintro ⟨e, he, he1, he2⟩ u hu hu'
    rcases (e1 e).1 he with h | rfl | rfl | rfl
    · right
      have hc := (convex_halfSpace_ge φ.isLinear c').segment_subset (hhi e h).1 (hhi e h).2 hu'
      have hu2 : u = q' := by
        obtain ⟨α, β, γ, h1, h2, h3, h4, rfl⟩ := exists_bary hu
        simp only [mem_setOf_eq, map_add, map_smul, smul_eq_mul, hp, hq, hq'] at hc
        have h5 : (α + γ) * (c' - c) ≤ 0 := by
          obtain rfl : β = 1 - α - γ := by linarith
          linarith
        have h6 : α + γ ≤ 0 := by by_contra hcon; push_neg at hcon; have := mul_pos hcon (sub_pos.2 hcc); linarith
        rw [show α = 0 by linarith, show γ = 0 by linarith, show β = 1 by linarith]; module
      rcases dedges_meet m2 he (Ne.symm he2) (right_mem_segment ℝ _ _) (hu2 ▸ hu') with g | g
      · exact ⟨hu2, hu2.trans g.2⟩
      · exact (lev (by rw [hq, hq']; exact hcc.ne') g.1).elim
    · left
      have := slab_triangle (c := c') (c' := c) (p := q') (q := p') (p' := q) (q' := p) hcc.ne' hq' hp' hq hp
        (by rw [segment_symm ℝ p' p, segment_symm ℝ q' q]; exact hd.symm) hu hu'
      exact ⟨this, this⟩
    · exact (he1 rfl).elim
    · exact (he2 rfl).elim)
  refine ⟨G, Relation.EqvGen.trans _ _ _ a1.deltaEquiv (Relation.EqvGen.trans _ _ _ a2.deltaEquiv (Relation.EqvGen.symm _ _ hG.deltaEquiv)), ?_⟩
  rw [hG.eq_small]
  ext e
  constructor
  · rintro (h | ⟨h, h'⟩)
    · exact Or.inl (Or.inr h)
    · rcases (e1 e).1 h with h | h | h | h
      exacts [Or.inr h, Or.inl (Or.inl h), (h' (Or.inl h)).elim, (h' (Or.inr h)).elim]
  · rintro ((h | h) | h)
    · refine Or.inr ⟨(e1 e).2 (Or.inr (Or.inl h)), ?_⟩
      rintro (h' | h') <;> rw [h] at h'
      · exact lev (by rw [hp', hp]; exact hcc.ne') (congrArg Prod.fst h')
      · exact lev (by rw [hp', hq]; exact hcc.ne') (congrArg Prod.fst h')
    · exact Or.inl h
    · refine Or.inr ⟨(e1 e).2 (Or.inl h), ?_⟩
      have := hhi e h
      rintro (h' | h') <;> rw [h'] at this <;> simp only [hp, hq] at this <;> linarith

end shift

/-- **The splitting plane is moved a little.** Let `c'` be larger than `c`, with no vertex of `M` at a level in `(c, c']`, and let `K`
subdivide `M` with no edge across `φ = c'`. Then `K` goes through `φ = c'` exactly twice, and the two parts, each closed up by two segments on the
other side, have the types of `M₁` and `M₂`. -/
theorem SplitAt.exists_shift (h : SplitAt φ c p q M M₁ M₂) (hcc : c < c') (hv : ∀ v ∈ vset M, c < φ v → c' < φ v) (hs : SubdividedBy M K)
    (hside : ∀ e ∈ K.dedges, (φ e.1 ≤ c' ∧ φ e.2 ≤ c') ∨ (c' ≤ φ e.1 ∧ c' ≤ φ e.2)) :
    ∃ p' q', Through K φ c' p' q' ∧
      (∃ (G : PolygonalLink ℝ (Fin 3 → ℝ)) (z : Fin 3 → ℝ), c' < φ z ∧ DeltaEquiv M₁ G ∧ G.dedges = {(q', z), (z, p')} ∪ lowEdges K φ c') ∧
      ∃ (G : PolygonalLink ℝ (Fin 3 → ℝ)) (z : Fin 3 → ℝ), φ z < c' ∧ DeltaEquiv M₂ G ∧ G.dedges = {(p', z), (z, q')} ∪ lowEdges K (-φ) (-c') := by
  obtain ⟨x, y, A, B, U, e, e₁, e₂, hA, -⟩ := h.exists_upper
  have hv1 : ∀ f ∈ B, c < φ f.1 → c' < φ f.1 := fun f hf => hv _ ⟨f, e ▸ Or.inr hf, rfl⟩
  have hv2 : ∀ f ∈ B, c < φ f.2 → c' < φ f.2 := fun f hf => hv _ (end_mem_vset (a := f.1) (b := f.2) (e ▸ Or.inr hf))
  have hx := hv1 _ U.hxB U.hx
  have hy := hv2 _ U.hyB U.hy
  simp only at hx hy
  have hxM : (x, p) ∈ M.dedges := e ▸ Or.inr U.hxB
  have hyM : (q, y) ∈ M.dedges := e ▸ Or.inr U.hyB
  obtain ⟨κ, k0, k1, k2⟩ := exists_level (φ := φ) (a := q) (b := y) (Or.inl ⟨U.hq ▸ hcc, hy⟩)
  obtain ⟨τ, t0, t1, t2⟩ := exists_level (φ := φ) (a := x) (b := p) (Or.inr ⟨U.hp ▸ hcc, hx⟩)
  have lev : ∀ {a b : Fin 3 → ℝ}, φ a ≠ φ b → a ≠ b := fun h h' => h (congrArg φ h')
  have hxq : (x, p) ≠ (q, y) := fun h => lev (by rw [U.hq]; exact U.hx.ne') (congrArg Prod.fst h)
  have open' : ∀ {a b : Fin 3 → ℝ} {s : ℝ}, 0 < s → s < 1 → pt a b s ∈ openSegment ℝ a b := fun {a b s} h h' => by
    have := pt_mem_openSegment (a := a) (b := b) h h'; rwa [pt_zero, pt_one] at this
  have hne : pt x p τ ≠ pt q y κ := fun g => by
    rcases dedges_meet hxM hyM hxq (x := pt x p τ) (pt_mem t0.le t1.le) (g ▸ pt_mem k0.le k1.le) with ⟨g1, -⟩ | ⟨g1, -⟩
    · have := pt_injective (dedges_ne hxM) (g1.trans pt_one.symm); linarith
    · have := pt_injective (dedges_ne hxM) (g1.trans pt_zero.symm); linarith
  obtain ⟨N₀, n1⟩ := exists_isDelta_flat hyM (open' k0 k1)
  have s0 : SubdividedBy N₀ K := (hs.insert_step hyM k0 k1 (hs.mem_vset hside hyM k0.le k1 k2 (by rw [U.hq]; exact U.hy.ne)) n1).1
  have hxN : (x, p) ∈ N₀.dedges := by rw [n1.eq]; exact Or.inl ⟨hxM, hxq⟩
  obtain ⟨N, n2⟩ := exists_isDelta_flat hxN (open' t0 t1)
  have s1 : SubdividedBy N K := (s0.insert_step hxN t0 t1 (s0.mem_vset hside hxN t0.le t1 t2 (by rw [U.hp]; exact U.hx.ne')) n2).1
  generalize hq'def : pt q y κ = q' at *
  generalize hp'def : pt x p τ = p' at *
  have hN : N.dedges = A ∪ {(q, q'), (p', p)} ∪ (B \ {(q, y), (x, p)} ∪ {(q', y), (x, p')}) := by
    have a1 : (q, y) ∉ A := fun h => by have := (U.low _ h).2; have := U.hy; simp only at *; linarith
    have a2 : (x, p) ∉ A := fun h => by have := (U.low _ h).1; have := U.hx; simp only at *; linarith
    have a3 : (q, q') ≠ (x, p) := fun h => lev (by rw [U.hq]; exact U.hx.ne) (congrArg Prod.fst h)
    have a4 : (q', y) ≠ (x, p) := fun h => lev (by rw [U.hp]; exact U.hy.ne') (congrArg Prod.snd h)
    rw [n2.eq, n1.eq, e]
    ext f
    constructor
    · rintro (⟨⟨h | h, h1⟩ | h | h, h2⟩ | h | h)
      exacts [Or.inl (Or.inl h), Or.inr (Or.inl ⟨h, fun h' => h'.elim h1 h2⟩), Or.inl (Or.inr (Or.inl h)), Or.inr (Or.inr (Or.inl h)),
        Or.inr (Or.inr (Or.inr h)), Or.inl (Or.inr (Or.inr h))]
    · rintro ((h | h | h) | (⟨h, h'⟩ | h | h))
      · exact Or.inl ⟨Or.inl ⟨Or.inl h, fun g => a1 (g ▸ h)⟩, fun g => a2 (g ▸ h)⟩
      · exact Or.inl ⟨Or.inr (Or.inl h), h ▸ a3⟩
      · exact Or.inr (Or.inr h)
      · exact Or.inl ⟨Or.inl ⟨Or.inr h, fun g => h' (Or.inl g)⟩, fun g => h' (Or.inr g)⟩
      · exact Or.inl ⟨Or.inr (Or.inr h), h ▸ a4⟩
      · exact Or.inr (Or.inl h)
  have hd : Disjoint (segment ℝ q q') (segment ℝ p p') := by
    rw [Set.disjoint_left]
    intro u hu hu'
    have g1 : (q, q') ∈ N.dedges := hN ▸ Or.inl (Or.inr (Or.inl rfl))
    have g2 : (p', p) ∈ N.dedges := hN ▸ Or.inl (Or.inr (Or.inr rfl))
    rcases dedges_meet g1 g2 (fun h => lev (by rw [U.hq, t2]; exact hcc.ne) (congrArg Prod.fst h)) hu (by rw [segment_symm]; exact hu') with ⟨g, g'⟩ | ⟨g, g'⟩
    · exact hne (g'.symm.trans g)
    · exact U.hne (g'.symm.trans g)
  obtain ⟨T, l1, l2⟩ := shift_through U hN hcc t2 k2 hne hv1 hv2
  have hdis : Disjoint (lowEdges N φ c') (lowEdges N (-φ) (-c')) := by
    rw [Set.disjoint_left]
    intro f h1 h2
    have g1 := T.low_le h1
    have g2 := T.neg.low_le h2
    simp only [LinearMap.neg_apply, neg_le_neg_iff] at g2
    exact T.nplane h1.1 (le_antisymm g1.1 g2.1) (le_antisymm g1.2 g2.2)
  obtain ⟨G₁, a1, a2⟩ := shift_low U.hne U.hp U.hq U.low e₁ hA hcc t2 k2 hne hd hx
  obtain ⟨G₂, b1, b2⟩ := shift_high U e₂ hcc t2 k2 hd (hq'def ▸ open' k0 k1) (hp'def ▸ open' t0 t1) hv1 hv2
  rw [← l1] at a2
  rw [← l2] at b2
  rw [← l1, ← l2] at hN
  refine ⟨p', q', s1.through T, ?_, ?_⟩
  · obtain ⟨G, g1, g2⟩ := s1.exists_sync hN hdis a2 (by
      rw [Set.disjoint_left]
      rintro f (rfl | rfl) hf
      · have := (T.low_le hf).2; simp only at this; linarith
      · have := (T.low_le hf).1; simp only at this; linarith)
    exact ⟨G, x, hx, Relation.EqvGen.trans _ _ _ a1 g1, by rw [g2, s1.onEdges_low T rfl]⟩
  · obtain ⟨G, g1, g2⟩ := s1.exists_sync (hN.trans (union_comm _ _)) hdis.symm b2 (by
      rw [Set.disjoint_left]
      have hpc := U.hp
      rintro f (rfl | rfl) hf
      · have := (T.neg.low_le hf).2; simp only [LinearMap.neg_apply, neg_le_neg_iff] at this; linarith
      · have := (T.neg.low_le hf).1; simp only [LinearMap.neg_apply, neg_le_neg_iff] at this; linarith)
    exact ⟨G, p, U.hp ▸ hcc, Relation.EqvGen.trans _ _ _ b1 g1, by rw [g2, s1.onEdges_low T.neg rfl]⟩

end QOU.MathlibExt.PL
