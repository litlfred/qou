/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.PlaneHalves
import BraidKnotOctonion.Topology.PL.Seifert.Pieces

set_option autoImplicit false

/-!
# Counting the pieces of the two halves

* `PlaneCrossing.exists_halves` : a connected surface in general position to a plane is cut by the plane. The curves of the section are
  capped, and one arc `A` from `q` to `p` remains. **The two pieces that contain the arc have Euler characteristics that add up to at least
  that of the surface plus one.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling

lemma Shelling.IsLoop.image_snd {V : Type} [DecidableEq V] {C : Finset (V × V)} (h : IsLoop C) : (C.image Prod.swap).image Prod.fst = C.image Prod.fst := by
  ext v
  constructor
  · intro hv
    obtain ⟨⟨v, a⟩, h1, rfl⟩ := mem_image.1 hv
    obtain ⟨d, hd⟩ := h.next (mem_image_swap.1 h1)
    exact mem_image.2 ⟨_, hd, rfl⟩
  · intro hv
    obtain ⟨⟨v, a⟩, h1, rfl⟩ := mem_image.1 hv
    obtain ⟨d, hd⟩ := h.prev h1
    exact mem_image.2 ⟨(v, d), mem_image_swap.2 hd, rfl⟩

variable {S T : Type} [Fintype S] [DecidableEq S] [DecidableEq T]

namespace PlaneCrossing

variable {Q : Triangles S} {Δ : Triangles T} {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} {p q : Fin 3 → ℝ} {e : Fin 3 → ℝ}

/-- The piece of the capped half that contains a cap. -/
lemma exists_cap_piece {ι : Type} [Fintype ι] [DecidableEq ι] (K : Capping (Q.part (Q.low φ c)) Δ ι φ c e) {Q' : Triangles K.Total}
    (h1 : ∀ s, Q'.P (.inl s) = (Q.part (Q.low φ c)).P s) (h2 : ∀ i, Conn Q'.P (K.cap i) ∧ bd Q'.P (K.cap i) = (K.C i).image Prod.swap) (i : ι) :
    ∃ Y, Piece Q'.P Y ∧ (∀ x ∈ K.cap i, x ∈ Y) ∧ ∀ (s : {s // s ∈ Q.low φ c}) k, (Q.P s.1 k, Q.P s.1 (k + 1)) ∈ K.C i → .inl s ∈ Y := by
  obtain ⟨x, hx⟩ := (h2 i).1.1
  obtain ⟨Y, hY, hxY⟩ := exists_piece (tri := Q'.P) x
  have h3 : K.cap i ∩ Y = K.cap i := (h2 i).1.2 _ inter_subset_left ⟨x, mem_inter.2 ⟨hx, hxY⟩⟩ fun u hu v hv huv =>
    mem_inter.2 ⟨hv, hY.2 u (mem_inter.1 hu).2 v huv⟩
  have h4 : ∀ x ∈ K.cap i, x ∈ Y := fun x hx => by rw [← h3] at hx; exact (mem_inter.1 hx).2
  refine ⟨Y, hY, h4, fun s k h => ?_⟩
  have h5 : (Q.P s.1 (k + 1), Q.P s.1 k) ∈ bd Q'.P (K.cap i) := by rw [(h2 i).2]; exact mem_image_swap.2 h
  obtain ⟨u, hu, l, h6⟩ := mem_dirs.1 (mem_bd.1 h5).1
  refine hY.2 u (h4 u hu) _ ⟨l, k, ?_⟩
  rw [h6, h1]; rfl

/-- **The two halves of a surface with their caps.** -/
theorem exists_halves [Fintype T] (H : PlaneCrossing Q φ c p q) (he : φ e = 1) (M : Mesh Q Δ φ c) (hconn : Conn Q.P univ) :
    ∃ A ⊆ Q.level φ c, IsLoop (insert (p, q) A) ∧
      ∃ (T₁ T₂ : Type) (_ : Fintype T₁) (_ : DecidableEq T₁) (_ : Fintype T₂) (_ : DecidableEq T₂) (Q₁ : Triangles T₁) (Q₂ : Triangles T₂),
        (∀ v, FanOn Q₁.P univ v) ∧ (∀ v, FanOn Q₂.P univ v) ∧ bd Q₁.P univ = (bd Q.P (Q.low φ c) \ Q.level φ c) ∪ A ∧
        bd Q₂.P univ = (bd Q.P (Q.low (-φ) (-c)) \ Q.level (-φ) (-c)) ∪ A.image Prod.swap ∧
        (IsLoop (bd Q₁.P univ) → IsLoop (bd Q₂.P univ) → ∃ Y₁ Y₂, Piece Q₁.P Y₁ ∧ bd Q₁.P Y₁ = bd Q₁.P univ ∧ Piece Q₂.P Y₂ ∧
          bd Q₂.P Y₂ = bd Q₂.P univ ∧ eul Q.P univ + 2 ≤ eul Q₁.P Y₁ + eul Q₂.P Y₂) := by
  set F := Q.arcs φ c p q with hF
  have Fo : ∀ {a b d}, (a, b) ∈ F → (a, d) ∈ F → b = d := H.arcs_out
  have hpq : (p, q) ∈ F := mem_insert_self _ _
  obtain ⟨C₀, hC₀F, hpC₀, hC₀⟩ := exists_loop Fo H.arcs_inn H.arcs_next hpq
  -- the other loops
  let ι : Type := {C : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ)) // C ⊆ F ∧ IsLoop C ∧ (p, q) ∉ C}
  letI : Fintype ι := (F.powerset.finite_toSet.subset (s := F.powerset) (t := {C | C ⊆ F ∧ IsLoop C ∧ (p, q) ∉ C}) fun C h => mem_coe.2 (mem_powerset.2 h.1)).fintype
  letI : DecidableEq ι := inferInstanceAs (DecidableEq {C : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ)) // C ⊆ F ∧ IsLoop C ∧ (p, q) ∉ C})
  let C : ι → Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ)) := fun i => i.1
  have hC : ∀ i, IsLoop (C i) := fun i => i.2.2.1
  have hsub : ∀ i, C i ⊆ Q.level φ c := fun i x hx => (mem_insert.1 (i.2.1 hx)).resolve_left fun h => i.2.2.2 (h ▸ hx)
  have hdis : ∀ i j, i ≠ j → Disjoint ((C i).image Prod.fst) ((C j).image Prod.fst) := fun i j hij => disjoint_left.2 fun v h h' =>
    hij (Subtype.ext ((hC i).eq_of_common Fo (hC j) i.2.1 j.2.1 h h'))
  -- the arc
  set A := C₀.erase (p, q) with hA
  have hAl : A ⊆ Q.level φ c := fun x hx => (mem_insert.1 (hC₀F (mem_of_mem_erase hx))).resolve_left (ne_of_mem_erase hx)
  have split : ∀ x ∈ Q.level φ c, x ∈ A ∨ ∃ i, x ∈ C i := fun x hx => by
    have hxF : x ∈ F := mem_insert_of_mem hx
    obtain ⟨C', h1, h2, h3⟩ := exists_loop Fo H.arcs_inn H.arcs_next hxF
    by_cases h : (p, q) ∈ C'
    · left
      rw [h3.eq_of_common Fo hC₀ h1 hC₀F (mem_image_of_mem Prod.fst h) (mem_image_of_mem Prod.fst hpC₀)] at h2
      exact mem_erase.2 ⟨fun e => H.p_level (b := q) (e ▸ hx), h2⟩
    · exact Or.inr ⟨⟨C', h1, h3, h⟩, h2⟩
  have hAC : ∀ x ∈ A, ∀ i, x ∉ C i := fun x hx i hi => i.2.2.2 (by
    rw [show i.1 = C₀ from (hC i).eq_of_common Fo hC₀ i.2.1 hC₀F (mem_image_of_mem Prod.fst hi) (mem_image_of_mem Prod.fst (mem_of_mem_erase hx))]
    exact hpC₀)
  have hcut : ∀ {B : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))}, Q.level φ c ⊆ B → B \ univ.biUnion C = (B \ Q.level φ c) ∪ A := fun {B} hB => by
    ext x
    simp only [mem_sdiff, mem_union, mem_biUnion, mem_univ, true_and, not_exists]
    constructor
    · rintro ⟨h1, h2⟩
      by_cases h : x ∈ Q.level φ c
      · exact Or.inr ((split x h).resolve_right fun ⟨i, hi⟩ => h2 i hi)
      · exact Or.inl ⟨h1, h⟩
    · rintro (⟨h1, h2⟩ | h)
      · exact ⟨h1, fun i hi => h2 (hsub i hi)⟩
      · exact ⟨hB (hAl h), hAC x h⟩
  -- the discs
  obtain ⟨D, h1, h2⟩ := Δ.exists_nested M.conn M.loop M.euler C hC (fun i ⟨a, b⟩ h => by
      obtain ⟨g1, g2, g3⟩ := Triangles.mem_level.1 (hsub i h)
      exact (M.edge a b (dirs_mono (subset_univ _) (mem_bd.1 g1).1) g2 g3).1)
    (fun i a b h h' => (mem_bd.1 (Triangles.mem_level.1 (hsub i h)).1).2 (mem_bd.1 (Triangles.mem_level.1 (hsub i h')).1).1) hdis
  have hfan : ∀ i v, FanOn Δ.P (D i) v := fun i v => (M.fan v).sub Δ.injective Δ.coh (subset_univ _) fun a a' h h' => by
    rcases (h1 i).1 with g | g <;> rw [g] at h h'
    · exact (hC i).out h h'
    · exact (hC i).inn (mem_image_swap.1 h) (mem_image_swap.1 h')
  let K₁ := H.capping (e := e) he M.level M.face C hC hsub D (fun i => (h1 i).1) (fun i => (h1 i).2.1) (fun i => (h1 i).2.2) hfan h2
  let K₂ := H.neg.capping (e := -e) (Δ := Δ) (by simpa using he) (fun t k => by simpa using M.level t k) (by simpa only [LinearMap.neg_apply, neg_inj] using M.face)
    (fun i => (C i).image Prod.swap) (fun i => (hC i).swap) (fun i => by rw [H.level_neg]; exact image_subset_image (hsub i)) D
    (fun i => (h1 i).1.symm.imp id fun g => by rw [g, image_image, Prod.swap_swap_eq, image_id]) (fun i => (h1 i).2.1) (fun i => (h1 i).2.2) hfan
    (fun i j hij v hv hv' => by rw [(hC i).image_snd, (hC j).image_snd]; exact h2 i j hij v hv hv')
  have part_univ : ∀ {X : Finset S}, bd (Q.part X).P univ = bd Q.P X ∧ eul (Q.part X).P univ = eul Q.P X := fun {X} => by
    constructor
    · change bd (att X Q.P) univ = _; rw [bd_att, image_univ_att]
    · change eul (att X Q.P) univ = _; rw [eul_att, image_univ_att]
  obtain ⟨Q₁, a1, a2, a3, a4, a5⟩ := K₁.exists_capped fun v => fanOn_att (H.fanOn_low v)
  obtain ⟨Q₂, b1, b2, b3, b4, b5⟩ := K₂.exists_capped fun v => fanOn_att (H.neg.fanOn_low v)
  rw [part_univ.1] at a3 b3
  rw [part_univ.2] at a2 b2
  have e1 : bd Q₁.P univ = (bd Q.P (Q.low φ c) \ Q.level φ c) ∪ A := by
    rw [a3]; exact hcut fun ⟨a, b⟩ h => (Triangles.mem_level.1 h).1
  have e2 : bd Q₂.P univ = (bd Q.P (Q.low (-φ) (-c)) \ Q.level (-φ) (-c)) ∪ A.image Prod.swap := by
    rw [b3]
    ext ⟨x, y⟩
    have := Finset.ext_iff.1 (hcut (B := (bd Q.P (Q.low (-φ) (-c))).image Prod.swap) (by
      rintro ⟨a, b⟩ h
      refine mem_image_swap.2 ?_
      have : (b, a) ∈ Q.level (-φ) (-c) := by rw [H.level_neg]; exact mem_image_swap.2 h
      exact (Triangles.mem_level.1 this).1)) (y, x)
    rw [H.level_neg]
    simp only [mem_sdiff, mem_union, mem_biUnion, mem_image_swap, Prod.swap_prod_mk, mem_univ, true_and] at this ⊢
    change (_ ∧ ¬∃ i, (x, y) ∈ (C i).image Prod.swap) ↔ _
    simp only [mem_image_swap, Prod.swap_prod_mk]
    exact this
  refine ⟨A, hAl, by rw [hA, insert_erase hpC₀]; exact hC₀, K₁.Total, K₂.Total, inferInstance, inferInstance, inferInstance, inferInstance, Q₁, Q₂, a4, b4, e1, e2, fun l₁ l₂ => ?_⟩
  obtain ⟨Y₁, c1, c2, c3⟩ := exists_main_piece Q₁.injective Q₁.coh a4 l₁
  obtain ⟨Y₂, d1, d2, d3⟩ := exists_main_piece Q₂.injective Q₂.coh b4 l₂
  refine ⟨Y₁, Y₂, c1, c2, d1, d2, ?_⟩
  choose B₁ hB₁ hB₁' hB₁'' using exists_cap_piece K₁ a1 a5
  choose B₂ hB₂ hB₂' hB₂'' using exists_cap_piece K₂ b1 b5
  -- the piece of a triangle
  let κK := {Y // Y ∈ pieces Q₁.P} ⊕ {Y // Y ∈ pieces Q₂.P}
  have ex : ∀ s : S, ∃ k : κK, (∀ h : s ∈ Q.low φ c, ∃ Y, k = .inl Y ∧ (.inl ⟨s, h⟩ : K₁.Total) ∈ Y.1) ∧
      ∀ h : s ∈ Q.low (-φ) (-c), ∃ Y, k = .inr Y ∧ (.inl ⟨s, h⟩ : K₂.Total) ∈ Y.1 := fun s => by
    by_cases h : s ∈ Q.low φ c
    · obtain ⟨Y, hY, hs⟩ := exists_piece (tri := Q₁.P) (.inl ⟨s, h⟩ : K₁.Total)
      exact ⟨.inl ⟨Y, mem_pieces.2 hY⟩, fun _ => ⟨_, rfl, hs⟩, fun h' => (H.notMem_low.2 h' h).elim⟩
    · obtain ⟨Y, hY, hs⟩ := exists_piece (tri := Q₂.P) (.inl ⟨s, H.notMem_low.1 h⟩ : K₂.Total)
      exact ⟨.inr ⟨Y, mem_pieces.2 hY⟩, fun h' => (h h').elim, fun _ => ⟨_, rfl, hs⟩⟩
  choose κ hκ₁ hκ₂ using ex
  have k1 : ∀ {s} (h : s ∈ Q.low φ c) (Y : {Y // Y ∈ pieces Q₁.P}), (.inl ⟨s, h⟩ : K₁.Total) ∈ Y.1 → κ s = .inl Y := fun h Y hY => by
    obtain ⟨Z, h1, h2⟩ := hκ₁ _ h
    rw [h1, Subtype.ext ((mem_pieces.1 Z.2).eq (mem_pieces.1 Y.2) h2 hY)]
  have k2 : ∀ {s} (h : s ∈ Q.low (-φ) (-c)) (Y : {Y // Y ∈ pieces Q₂.P}), (.inl ⟨s, h⟩ : K₂.Total) ∈ Y.1 → κ s = .inr Y := fun h Y hY => by
    obtain ⟨Z, h1, h2⟩ := hκ₂ _ h
    rw [h1, Subtype.ext ((mem_pieces.1 Z.2).eq (mem_pieces.1 Y.2) h2 hY)]
  let l : Option ι → κK × κK := fun j => j.elim (.inl ⟨Y₁, mem_pieces.2 c1⟩, .inr ⟨Y₂, mem_pieces.2 d1⟩)
    fun i => (.inl ⟨B₁ i, mem_pieces.2 (hB₁ i)⟩, .inr ⟨B₂ i, mem_pieces.2 (hB₂ i)⟩)
  -- a triangle below next to a triangle above
  have cross : ∀ s t, Adj Q.P s t → s ∈ Q.low φ c → t ∈ Q.low (-φ) (-c) → ∃ j, κ s = (l j).1 ∧ κ t = (l j).2 := by
    rintro s t ⟨k, m, hkm⟩ hs ht
    obtain ⟨g1, g2⟩ := Prod.ext_iff.1 hkm
    simp only at g1 g2
    have ha : φ (Q.P s k) = c := le_antisymm (Triangles.mem_low.1 hs k) (by have := Triangles.mem_low.1 ht (m + 1); rw [← g1] at this; simpa using this)
    have hb : φ (Q.P s (k + 1)) = c := le_antisymm (Triangles.mem_low.1 hs (k + 1)) (by have := Triangles.mem_low.1 ht m; rw [← g2] at this; simpa using this)
    have hlv : (Q.P s k, Q.P s (k + 1)) ∈ Q.level φ c := Triangles.mem_level.2 ⟨mem_bd.2 ⟨mem_dirs.2 ⟨s, hs, k, rfl⟩, fun h => by
      obtain ⟨u, hu, n, hn⟩ := mem_dirs.1 h
      have : (u, n) = (t, m) := Q.coh (hn.trans (Prod.ext g2 g1))
      rw [show u = t from congrArg Prod.fst this] at hu
      exact H.notMem_low.2 ht hu⟩, ha, hb⟩
    rcases split _ hlv with h | ⟨i, hi⟩
    · refine ⟨none, k1 hs _ ?_, k2 ht _ ?_⟩
      · have : (Q.P s k, Q.P s (k + 1)) ∈ bd Q₁.P Y₁ := by rw [c2, e1]; exact mem_union_right _ h
        obtain ⟨u, hu, n, hn⟩ := mem_dirs.1 (mem_bd.1 this).1
        have : (u, n) = ((.inl ⟨s, hs⟩ : K₁.Total), k) := Q₁.coh (hn.trans (by simp only [a1]; rfl))
        rw [show u = _ from congrArg Prod.fst this] at hu; exact hu
      · have : (Q.P t m, Q.P t (m + 1)) ∈ bd Q₂.P Y₂ := by rw [d2, e2]; exact mem_union_right _ (mem_image_swap.2 (by rw [← g1, ← g2]; exact h))
        obtain ⟨u, hu, n, hn⟩ := mem_dirs.1 (mem_bd.1 this).1
        have : (u, n) = ((.inl ⟨t, ht⟩ : K₂.Total), m) := Q₂.coh (hn.trans (by simp only [b1]; rfl))
        rw [show u = _ from congrArg Prod.fst this] at hu; exact hu
    · refine ⟨some i, k1 hs _ (hB₁'' i ⟨s, hs⟩ k hi), k2 ht _ (hB₂'' i ⟨t, ht⟩ m ?_)⟩
      refine mem_image_swap.2 ?_
      rw [← g1, ← g2]; exact hi
  haveI : Nonempty S := hconn.1.elim fun s _ => ⟨s⟩
  have hcard := card_le_of_links (S := S) (K := κK) (J := Option ι) (R := Adj Q.P) (by
      intro s t
      have hR := Set.toFinite {u | Relation.ReflTransGen (Adj Q.P) s u}
      have := hconn.2 hR.toFinset (subset_univ _) ⟨s, hR.mem_toFinset.2 .refl⟩ fun u hu v _ huv => hR.mem_toFinset.2 ((hR.mem_toFinset.1 hu).tail huv)
      exact hR.mem_toFinset.1 (this ▸ mem_univ t)) κ ?_ l ?_
  · rw [Fintype.card_sum, Fintype.card_coe, Fintype.card_coe, Fintype.card_option] at hcard
    have h3 := H.eul_halves
    have hc : ((pieces Q₁.P).card : ℤ) + (pieces Q₂.P).card ≤ Fintype.card ι + 1 + 1 := by exact_mod_cast hcard
    rw [a2] at c3
    rw [b2] at d3
    linarith
  · rintro (⟨Y, hY⟩ | ⟨Y, hY⟩)
    · have hY' := mem_pieces.1 hY
      obtain ⟨x, hx⟩ := hY'.1.1
      rcases x with s | ⟨i, t⟩
      · exact ⟨s.1, k1 s.2 ⟨Y, hY⟩ hx⟩
      · obtain ⟨⟨a, b⟩, hab⟩ := (hC i).nonempty
        obtain ⟨s, hs, k, hk⟩ := mem_dirs.1 (mem_bd.1 (Triangles.mem_level.1 (hsub i hab)).1).1
        refine ⟨s, k1 hs ⟨Y, hY⟩ ?_⟩
        change _ ∈ Y
        rw [hY'.eq (hB₁ i) hx (hB₁' i _ (K₁.mem_cap.2 rfl))]
        exact hB₁'' i ⟨s, hs⟩ k (by rw [hk]; exact hab)
    · have hY' := mem_pieces.1 hY
      obtain ⟨x, hx⟩ := hY'.1.1
      rcases x with s | ⟨i, t⟩
      · exact ⟨s.1, k2 s.2 ⟨Y, hY⟩ hx⟩
      · obtain ⟨⟨a, b⟩, hab⟩ := (hC i).nonempty
        have hba : (b, a) ∈ Q.level (-φ) (-c) := by rw [H.level_neg]; exact mem_image_swap.2 (hsub i hab)
        obtain ⟨s, hs, k, hk⟩ := mem_dirs.1 (mem_bd.1 (Triangles.mem_level.1 hba).1).1
        refine ⟨s, k2 hs ⟨Y, hY⟩ ?_⟩
        change _ ∈ Y
        rw [hY'.eq (hB₂ i) hx (hB₂' i _ (K₂.mem_cap.2 rfl))]
        exact hB₂'' i ⟨s, hs⟩ k (by rw [hk]; exact mem_image_swap.2 hab)
  · intro s t hst
    by_cases hs : s ∈ Q.low φ c <;> by_cases ht : t ∈ Q.low φ c
    · left
      obtain ⟨Y, h1, h2⟩ := hκ₁ _ hs
      rw [h1, k1 ht Y ((mem_pieces.1 Y.2).2 _ h2 _ (by obtain ⟨k, m, h⟩ := hst; exact ⟨k, m, by rw [a1, a1]; exact h⟩))]
    · obtain ⟨j, h⟩ := cross s t hst hs (H.notMem_low.1 ht); exact Or.inr ⟨j, Or.inl h⟩
    · obtain ⟨j, h, h'⟩ := cross t s hst.symm ht (H.notMem_low.1 hs); exact Or.inr ⟨j, Or.inr ⟨h', h⟩⟩
    · left
      obtain ⟨Y, h1, h2⟩ := hκ₂ _ (H.notMem_low.1 hs)
      rw [h1, k2 (H.notMem_low.1 ht) Y ((mem_pieces.1 Y.2).2 _ h2 _ (by obtain ⟨k, m, h⟩ := hst; exact ⟨k, m, by rw [b1, b1]; exact h⟩))]

end PlaneCrossing

end QOU.MathlibExt.PL
