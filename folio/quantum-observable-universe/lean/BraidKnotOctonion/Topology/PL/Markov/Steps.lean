/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Perturb

set_option autoImplicit false

/-!
# Inserting and removing a vertex of a closed braid

A Δ-move can be made in both directions. If the triangle `a, b, x` meets the other edges `S` of a
closed braid only in `a` and `b` (`Clean`), and all three edges turn positively, then the closed braid
with the edges `S` and `(a, b)` is isotopic to the one with the edges `S`, `(a, x)` and `(x, b)`
(`good_insert`, `good_remove`). Each of the two links exists when the other one does.

The last part is a mirror image that keeps closed braids: reflect space in a plane through the axis
and turn all edges round (`Mir`). It takes isotopies to isotopies, and it exchanges the two kinds of
stabilisation.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {a b x : Fin 3 → ℝ} {S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {L L' K K' : PolygonalLink ℝ (Fin 3 → ℝ)}

/-- **The triangle `a, b, x` meets the edges `S` only in `a` and `b`.** -/
def Clean (a b x : Fin 3 → ℝ) (S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) : Prop :=
  ∀ e ∈ S, ∀ z ∈ convexHull ℝ {a, b, x}, z ∈ segment ℝ e.1 e.2 → z = a ∨ z = b

lemma Clean.insert {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)}
    (h : ∀ z ∈ convexHull ℝ {a, b, x}, z ∈ segment ℝ e.1 e.2 → z = a ∨ z = b) (h' : Clean a b x S) :
    Clean a b x (insert e S) := by
  rintro f (rfl | hf)
  · exact h
  · exact h' f hf

/-- The triangle is not degenerate, or `x` is a point inside of the edge. -/
def Sharp (a b x : Fin 3 → ℝ) : Prop := Frame ℝ a b x ∨ x ∈ openSegment ℝ a b

lemma mid_ne {a b : Fin 3 → ℝ} (h : a ≠ b) : ∃ z ∈ segment ℝ a b, z ≠ a ∧ z ≠ b := by
  refine ⟨(1 / 2 : ℝ) • a + (1 / 2 : ℝ) • b, ⟨1 / 2, 1 / 2, by norm_num, by norm_num, by norm_num, rfl⟩,
    fun e => h ?_, fun e => h ?_⟩
  · have : (1 / 2 : ℝ) • (b - a) = 0 := by rw [← sub_eq_zero.2 e]; module
    exact (sub_eq_zero.1 ((eq_zero_or_eq_zero_of_smul_eq_zero this).resolve_left (by norm_num))).symm
  · have : (1 / 2 : ℝ) • (a - b) = 0 := by rw [← sub_eq_zero.2 e]; module
    exact sub_eq_zero.1 ((eq_zero_or_eq_zero_of_smul_eq_zero this).resolve_left (by norm_num))

lemma Clean.not_mem (h : Clean a b x S) {p q : Fin 3 → ℝ} (hpq : p ≠ q)
    (hp : p ∈ convexHull ℝ {a, b, x}) (hq : q ∈ convexHull ℝ {a, b, x})
    (h' : (p = a ∨ p = x) ∧ (q = b ∨ q = x)) : (p, q) ∉ S := by
  intro hS
  obtain ⟨z, hz, h1, h2⟩ := mid_ne hpq
  have hz' := (convex_convexHull ℝ _).segment_subset hp hq hz
  have k0 := h _ hS z hz' hz
  have k1 := h _ hS p hp (left_mem_segment ℝ _ _)
  have k2 := h _ hS q hq (right_mem_segment ℝ _ _)
  have : (p = a ∨ p = b) ∧ (q = a ∨ q = b) := ⟨k1, k2⟩
  rcases this with ⟨rfl | rfl, rfl | rfl⟩
  · exact hpq rfl
  · exact k0.elim h1 h2
  · exact k0.elim h2 h1
  · exact hpq rfl

/-- **Insert a vertex.** -/
theorem exists_insert (hL : L.dedges = insert (a, b) S) (hx : Sharp a b x) (hS : Clean a b x S) :
    ∃ L', IsDelta L L' a b x ∧ L'.dedges = insert (a, x) (insert (x, b) S) := by
  have hab : (a, b) ∈ L.dedges := by rw [hL]; exact mem_insert _ _
  have hn : (a, b) ∉ S := hS.not_mem (dedges_ne hab) hull₁ hull₂ ⟨Or.inl rfl, Or.inl rfl⟩
  obtain ⟨L', h⟩ : ∃ L', IsDelta L L' a b x := by
    rcases hx with hx | hx
    · refine exists_isDelta_of_frame hab hx fun e he z hz => ?_
      rw [hL] at he
      rcases he with rfl | he
      · exact hz.2
      · rcases hS e he z hz.1 hz.2 with rfl | rfl
        · exact left_mem_segment ℝ _ _
        · exact right_mem_segment ℝ _ _
    · exact exists_isDelta_flat hab hx
  refine ⟨L', h, ?_⟩
  rw [h.eq, hL]
  ext e
  simp only [mem_union, mem_diff, mem_insert_iff, mem_singleton_iff]
  constructor
  · tauto
  · rintro (h | h | h)
    · tauto
    · tauto
    · exact Or.inl ⟨Or.inr h, fun h' => hn (h' ▸ h)⟩

/-- **Remove a vertex.** -/
theorem exists_remove (hL : L'.dedges = insert (a, x) (insert (x, b) S)) (hab : a ≠ b)
    (hS : Clean a b x S) : ∃ L, IsDelta L L' a b x ∧ L.dedges = insert (a, b) S := by
  have hax : (a, x) ∈ L'.dedges := by rw [hL]; exact mem_insert _ _
  have hxb : (x, b) ∈ L'.dedges := by rw [hL]; exact mem_insert_of_mem _ (mem_insert _ _)
  have hsub : S ⊆ L'.dedges := by
    rw [hL]; exact (subset_insert _ _).trans (subset_insert _ _)
  have hxa := dedges_ne hax
  have hxb' := dedges_ne hxb
  have hn : (a, b) ∉ S := hS.not_mem hab hull₁ hull₂ ⟨Or.inl rfl, Or.inl rfl⟩
  have hn1 : (a, x) ∉ S := hS.not_mem hxa hull₁ hull₃ ⟨Or.inl rfl, Or.inr rfl⟩
  have hn2 : (x, b) ∉ S := hS.not_mem hxb' hull₃ hull₂ ⟨Or.inr rfl, Or.inl rfl⟩
  have hx1 : ∀ e ∈ S, x ∉ segment ℝ e.1 e.2 := fun e he h =>
    (hS e he x hull₃ h).elim hxa.symm hxb'
  let T := insert (a, b) S
  have hfin : Finite T := by
    refine Set.Finite.to_subtype (Set.Finite.insert _ ?_)
    exact (Set.toFinite L'.dedges).subset hsub
  -- where `[a, b]` meets another edge
  have hm : ∀ e ∈ S, ∀ z ∈ segment ℝ a b, z ∈ segment ℝ e.1 e.2 →
      (z = b ∧ z = e.1) ∨ (z = a ∧ z = e.2) := by
    intro e he z hz hz'
    rcases hS e he z ((convex_convexHull ℝ _).segment_subset hull₁ hull₂ hz) hz' with rfl | rfl
    · rcases dedges_meet (hsub he) hax (fun h => hn1 (h ▸ he)) hz' (left_mem_segment ℝ _ _) with h | h
      · exact Or.inr ⟨rfl, h.1⟩
      · exact absurd h.2 hxa
    · rcases dedges_meet (hsub he) hxb (fun h => hn2 (h ▸ he)) hz' (right_mem_segment ℝ _ _) with h | h
      · exact absurd h.2.symm hxb'
      · exact Or.inl ⟨rfl, h.1⟩
  have hsys : EdgeSystem ℝ (fun e : T => e.1.1) (fun e : T => e.1.2) := by
    refine EdgeSystem.of_closed ?_ ?_ ?_ ?_
    · rintro ⟨e, rfl | he⟩
      · exact hab
      · exact dedges_ne (hsub he)
    · rintro ⟨e, he⟩ ⟨f, hf⟩ hne z hz hz'
      have hne' : e ≠ f := fun h => hne (Subtype.ext h)
      rcases he with rfl | he <;> rcases hf with rfl | hf
      · exact absurd rfl hne'
      · exact hm f hf z hz hz'
      · rcases hm e he z hz' hz with h | h
        · exact Or.inr ⟨h.2, h.1⟩
        · exact Or.inl ⟨h.2, h.1⟩
      · exact dedges_meet (hsub he) (hsub hf) hne' hz hz'
    · have key : ∀ y, y ≠ x → (∃ e ∈ L'.dedges, e.2 = y) → ∃ e : T, e.1.1 = y := by
        rintro y hy ⟨e, he, rfl⟩
        obtain ⟨⟨f, hf⟩, hf'⟩ := L'.edgeSystem.ends ⟨e, he⟩
        simp only at hf'
        rw [hL] at hf
        rcases hf with rfl | rfl | hf
        · exact ⟨⟨(a, b), mem_insert _ _⟩, hf'⟩
        · exact absurd hf'.symm hy
        · exact ⟨⟨f, mem_insert_of_mem _ hf⟩, hf'⟩
      rintro ⟨e, rfl | he⟩
      · exact key b hxb'.symm ⟨_, hxb, rfl⟩
      · exact key e.2 (fun h => hx1 e he (h ▸ right_mem_segment ℝ _ _)) ⟨_, hsub he, rfl⟩
    · have key : ∀ y, y ≠ x → (∃ e ∈ L'.dedges, e.1 = y) → ∃ e : T, e.1.2 = y := by
        rintro y hy ⟨e, he, rfl⟩
        obtain ⟨⟨f, hf⟩, hf'⟩ := L'.edgeSystem.starts ⟨e, he⟩
        simp only at hf'
        rw [hL] at hf
        rcases hf with rfl | rfl | hf
        · exact absurd hf'.symm hy
        · exact ⟨⟨(a, b), mem_insert _ _⟩, hf'⟩
        · exact ⟨⟨f, mem_insert_of_mem _ hf⟩, hf'⟩
      rintro ⟨e, rfl | he⟩
      · exact key a hxa ⟨_, hax, rfl⟩
      · exact key e.1 (fun h => hx1 e he (h ▸ left_mem_segment ℝ _ _)) ⟨_, hsub he, rfl⟩
  obtain ⟨L, hL1⟩ := hsys.exists_link
  have hL2 : L.dedges = T := by
    rw [hL1]; ext e
    exact ⟨fun ⟨y, hy⟩ => hy ▸ y.2, fun h => ⟨⟨e, h⟩, rfl⟩⟩
  refine ⟨L, ⟨by rw [hL2]; exact mem_insert _ _, ?_, ?_⟩, hL2⟩
  · rintro e he z ⟨hz, hz'⟩
    rw [hL2] at he
    rcases he with rfl | he
    · exact hz'
    · rcases hS e he z hz hz' with rfl | rfl
      · exact left_mem_segment ℝ _ _
      · exact right_mem_segment ℝ _ _
  · rw [hL, hL2]
    ext e
    simp only [T, mem_union, mem_diff, mem_insert_iff, mem_singleton_iff]
    constructor
    · rintro (h | h | h)
      · tauto
      · tauto
      · exact Or.inl ⟨Or.inr h, fun h' => hn (h' ▸ h)⟩
    · tauto

lemma braided_of_step (h : L.IsBraided) (hd : IsDelta L L' a b x) (h1 : 0 < turn a x)
    (h2 : 0 < turn x b) : L'.IsBraided := by
  rw [isBraided_iff] at h ⊢
  intro e he
  rcases hd.cases he with he | rfl | rfl
  · exact h e he.1
  · exact h1
  · exact h2

/-- **Inserting a vertex is an isotopy.** -/
theorem good_insert (h : L.IsBraided) (hL : L.dedges = insert (a, b) S) (hx : Sharp a b x)
    (hS : Clean a b x S) (h1 : 0 < turn a x) (h2 : 0 < turn x b) :
    ∃ L', GoodEquiv L L' ∧ L'.dedges = insert (a, x) (insert (x, b) S) := by
  obtain ⟨L', hd, hL'⟩ := exists_insert hL hx hS
  exact ⟨L', .step h (braided_of_step h hd h1 h2) (.delta a b x hd (isBraided_iff.1 h _ hd.mem) h1 h2),
    hL'⟩

/-- **Removing a vertex is an isotopy.** -/
theorem good_remove (h : L'.IsBraided) (hL : L'.dedges = insert (a, x) (insert (x, b) S))
    (hS : Clean a b x S) (h0 : 0 < turn a b) :
    ∃ L, GoodEquiv L' L ∧ L.dedges = insert (a, b) S := by
  have hab : a ≠ b := by rintro rfl; rw [turn_self] at h0; exact lt_irrefl _ h0
  obtain ⟨L, hd, hL'⟩ := exists_remove hL hab hS
  have h' := isBraided_iff.1 h
  have hb : L.IsBraided := isBraided_iff.2 fun e he => by
    rw [hL'] at he
    rcases he with rfl | he
    · exact h0
    · exact h' e (by rw [hL]; exact mem_insert_of_mem _ (mem_insert_of_mem _ he))
  exact ⟨L, (GoodEquiv.step hb h (.delta a b x hd h0 (h' _ hd.ac) (h' _ hd.cb))).symm, hL'⟩

/-! ## The mirror image -/

/-- The reflection in a plane through the axis. -/
def refl (v : Fin 3 → ℝ) : Fin 3 → ℝ := ![v 0, -v 1, v 2]

lemma refl_refl (v : Fin 3 → ℝ) : refl (refl v) = v := by
  funext i; fin_cases i <;> simp [refl]

lemma refl_comb (α β : ℝ) (v w : Fin 3 → ℝ) : refl (α • v + β • w) = α • refl v + β • refl w := by
  funext i; fin_cases i <;> simp [refl] <;> ring

lemma turn_refl (v w : Fin 3 → ℝ) : turn (refl w) (refl v) = turn v w := by
  simp [turn, refl]; ring

lemma refl_injective : Function.Injective refl := fun v w h => by
  rw [← refl_refl v, h, refl_refl]

lemma refl_seg {v w z : Fin 3 → ℝ} : refl z ∈ segment ℝ (refl w) (refl v) ↔ z ∈ segment ℝ v w := by
  rw [segment_symm]
  constructor
  · rintro ⟨α, β, h0, h1, h2, h3⟩
    rw [← refl_comb] at h3
    exact ⟨α, β, h0, h1, h2, refl_injective h3⟩
  · rintro ⟨α, β, h0, h1, h2, rfl⟩
    exact ⟨α, β, h0, h1, h2, (refl_comb _ _ _ _).symm⟩

/-- The mirror image of a directed edge, turned round. -/
def mir (e : (Fin 3 → ℝ) × (Fin 3 → ℝ)) : (Fin 3 → ℝ) × (Fin 3 → ℝ) := (refl e.2, refl e.1)

lemma mir_mir (e : (Fin 3 → ℝ) × (Fin 3 → ℝ)) : mir (mir e) = e := by simp [mir, refl_refl]

lemma mem_mir {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)} : e ∈ mir '' S ↔ mir e ∈ S :=
  ⟨fun ⟨f, hf, h⟩ => by rw [← h, mir_mir]; exact hf, fun h => ⟨_, h, mir_mir e⟩⟩

/-- `K` is the mirror image of `L`, with all edges turned round. -/
def Mir (L K : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop := K.dedges = mir '' L.dedges

lemma Mir.symm (h : Mir L K) : Mir K L := by
  unfold Mir; rw [h, ← image_comp]
  exact ((image_congr fun e _ => mir_mir e).trans (image_id _)).symm

lemma Mir.braided (h : Mir L K) (hL : L.IsBraided) : K.IsBraided := by
  rw [isBraided_iff] at hL ⊢
  intro e he
  rw [h] at he
  obtain ⟨f, hf, rfl⟩ := he
  exact (turn_refl _ _).symm ▸ hL f hf

theorem exists_mir (L : PolygonalLink ℝ (Fin 3 → ℝ)) : ∃ K, Mir L K := by
  have h := L.edgeSystem.swap
  have h' : EdgeSystem ℝ (fun e : L.dedges => refl e.1.2) (fun e : L.dedges => refl e.1.1) := by
    refine ⟨fun i j u u' hu hu' e => ?_, fun i => ?_, fun i => ?_⟩
    · rw [← refl_comb, ← refl_comb] at e
      exact h.inj i j u u' hu hu' (refl_injective e)
    · obtain ⟨j, hj⟩ := h.ends i; exact ⟨j, congrArg refl hj⟩
    · obtain ⟨j, hj⟩ := h.starts i; exact ⟨j, congrArg refl hj⟩
  obtain ⟨K, hK⟩ := h'.exists_link
  refine ⟨K, hK.trans ?_⟩
  ext e
  exact ⟨fun ⟨x, hx⟩ => ⟨x.1, x.2, hx⟩, fun ⟨x, hx, h⟩ => ⟨⟨x, hx⟩, h⟩⟩

lemma refl_hull {z : Fin 3 → ℝ} :
    refl z ∈ convexHull ℝ {refl b, refl a, refl x} ↔ z ∈ convexHull ℝ {a, b, x} := by
  have key : ∀ {a b x z : Fin 3 → ℝ}, z ∈ convexHull ℝ {a, b, x} →
      refl z ∈ convexHull ℝ {refl b, refl a, refl x} := by
    intro a b x z hz
    obtain ⟨α, β, γ, h1, h2, h3, h4, rfl⟩ := mem_tri.1 hz
    refine mem_tri.2 ⟨β, α, γ, h2, h1, h3, by linarith, ?_⟩
    funext i; fin_cases i <;> (simp [refl]; ring)
  refine ⟨fun h => ?_, key⟩
  have := key h
  simpa [refl_refl] using this

lemma Mir.isDelta (h : Mir L K) (h' : Mir L' K') (hd : IsDelta L L' a b x) :
    IsDelta K K' (refl b) (refl a) (refl x) := by
  refine ⟨by rw [h]; exact ⟨_, hd.mem, rfl⟩, ?_, ?_⟩
  · rintro e he z ⟨hz, hz'⟩
    rw [h] at he
    obtain ⟨f, hf, rfl⟩ := he
    rw [← refl_refl z] at hz hz' ⊢
    exact refl_seg.2 (hd.tri f hf ⟨refl_hull.1 hz, refl_seg.1 hz'⟩)
  · rw [h, h', hd.eq]
    ext e
    simp only [mem_union, mem_diff, mem_insert_iff, mem_singleton_iff, mem_mir]
    have hi : ∀ p q : Fin 3 → ℝ, mir e = (p, q) ↔ e = (refl q, refl p) := fun p q =>
      ⟨fun h => by rw [← mir_mir e, h]; rfl, fun h => by rw [h]; simp [mir, refl_refl]⟩
    rw [hi, hi, hi]
    tauto

/-- **The mirror image of an isotopy.** -/
theorem Mir.good (h : Mir L K) (h' : Mir L' K') (hg : GoodEquiv L L') : GoodEquiv K K' := by
  obtain ⟨h1, h2, e⟩ := hg
  have key : ∀ A B : ClosedBraidLink ℝ, Relation.EqvGen (fun B B' => GoodStep B.1 B'.1) A B →
      ∀ K K', Mir A.1 K → Mir B.1 K' → GoodEquiv K K' := by
    intro A B hAB
    induction hAB with
    | rel A B hs =>
      intro K K' hK hK'
      refine GoodEquiv.step (hK.braided A.2) (hK'.braided B.2) ?_
      cases hs with
      | same e => exact .same (by rw [hK, hK', e])
      | delta a b x hd h1 h2 h3 =>
        exact .delta _ _ _ (hK.isDelta hK' hd) (by rwa [turn_refl]) (by rwa [turn_refl])
          (by rwa [turn_refl])
    | refl A =>
      intro K K' hK hK'
      exact .step (hK.braided A.2) (hK'.braided A.2) (.same (Eq.trans hK (Eq.symm hK')))
    | symm A B _ ih => exact fun K K' hK hK' => (ih K' K hK' hK).symm
    | trans A B C _ _ ih ih' =>
      intro K K' hK hK'
      obtain ⟨K₁, hK₁⟩ := exists_mir B.1
      exact (ih K K₁ hK hK₁).trans (ih' K₁ K' hK₁ hK')
  exact key ⟨L, h1⟩ ⟨L', h2⟩ e K K' h h'

end QOU.MathlibExt.PL
