/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Bisect
import BraidKnotOctonion.Topology.PL.Seifert.Disc
import BraidKnotOctonion.Topology.PL.Markov.Subdivide
import BraidKnotOctonion.Topology.PL.ConnectedSum.Slide

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# A new vertex on an edge of a surface

`SeifertSurface.exists_bisect` : take a Seifert surface `S` of `L` and a point `m` inside one of its edges. There is a Seifert surface `S'`
with the new vertex `m`; its triangles lie in triangles of `S`, its Euler characteristic is the same, and it is connected if `S` is. Its
boundary subdivides `L`.

The surface has to be **simple**: two triangles do not have the same three vertices. A connected surface with a boundary is simple
(`Connected.simple`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

section weights

variable {V : Type} [Fintype V] [DecidableEq V] {pos : V → Fin 3 → ℝ} {x y : V} {κ : ℝ}

/-- The positions with the new vertex. -/
def newPos (pos : V → Fin 3 → ℝ) (m : Fin 3 → ℝ) (v : Option V) : Fin 3 → ℝ := v.elim m pos

/-- Weights with the new vertex give weights of the old ones. -/
def oldWeight (x y : V) (κ : ℝ) (w : Option V → ℝ) (v : V) : ℝ :=
  w (some v) + ((if v = x then (1 - κ) * w none else 0) + if v = y then κ * w none else 0)

omit [Fintype V] in
lemma oldWeight_left (hxy : x ≠ y) (w : Option V → ℝ) : oldWeight x y κ w x = w (some x) + (1 - κ) * w none := by
  simp [oldWeight, hxy]

omit [Fintype V] in
lemma oldWeight_right (hxy : x ≠ y) (w : Option V → ℝ) : oldWeight x y κ w y = w (some y) + κ * w none := by
  simp [oldWeight, hxy.symm]

omit [Fintype V] in
lemma oldWeight_other {v : V} (h1 : v ≠ x) (h2 : v ≠ y) (w : Option V → ℝ) : oldWeight x y κ w v = w (some v) := by
  simp [oldWeight, h1, h2]

lemma realize_newPos (w : Option V → ℝ) : realize (newPos pos (pt (pos x) (pos y) κ)) w = realize pos (oldWeight x y κ w) := by
  unfold realize
  rw [Fintype.sum_option]
  simp only [newPos, Option.elim, oldWeight, add_smul, ite_smul, zero_smul, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  unfold pt; module

lemma sum_oldWeight (w : Option V → ℝ) : ∑ v, oldWeight x y κ w v = ∑ v, w v := by
  rw [Fintype.sum_option]
  simp only [oldWeight, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  ring

omit [Fintype V] in
/-- The old weights determine the new ones, when one of the two end points has weight zero. -/
lemma oldWeight_unique (hxy : x ≠ y) (h0 : 0 < κ) (h1 : κ < 1) {w w' : Option V → ℝ} (hw : ∀ v, 0 ≤ w v) (hw' : ∀ v, 0 ≤ w' v)
    (h : w (some x) = 0 ∨ w (some y) = 0) (h' : w' (some x) = 0 ∨ w' (some y) = 0) (e : oldWeight x y κ w = oldWeight x y κ w') : w = w' := by
  have e1 := congrFun e x
  have e2 := congrFun e y
  rw [oldWeight_left hxy, oldWeight_left hxy] at e1
  rw [oldWeight_right hxy, oldWeight_right hxy] at e2
  have k0 : 0 < 1 - κ := by linarith
  have key : w none = w' none ∧ w (some x) = w' (some x) ∧ w (some y) = w' (some y) := by
    have a1 := hw (some x)
    have a2 := hw (some y)
    have a3 := hw' (some x)
    have a4 := hw' (some y)
    have hn : w none = w' none := by
      rcases h with h | h <;> rcases h' with h' | h'
      all_goals
        rcases lt_trichotomy (w none) (w' none) with g | g | g
        · have g1 := mul_lt_mul_of_pos_left g h0
          have g2 := mul_lt_mul_of_pos_left g k0
          linarith
        · exact g
        · have g1 := mul_lt_mul_of_pos_left g h0
          have g2 := mul_lt_mul_of_pos_left g k0
          linarith
    rw [hn] at e1 e2
    exact ⟨hn, by linarith, by linarith⟩
  funext v
  rcases v with - | v
  · exact key.1
  · by_cases hx : v = x
    · subst hx; exact key.2.1
    · by_cases hy : v = y
      · subst hy; exact key.2.2
      · have := congrFun e v
        rwa [oldWeight_other hx hy, oldWeight_other hx hy] at this

end weights

namespace SeifertSurface

open Bisect Shelling

variable {L : PolygonalLink ℝ (Fin 3 → ℝ)}

/-- Two triangles do not have the same three vertices. -/
def Simple (S : SeifertSurface L) : Prop := ∀ t u, (∀ v, Has S.tri t v ↔ Has S.tri u v) → t = u

lemma mem_dir {S : SeifertSurface L} {a b : S.V} : (a, b) ∈ S.dir ↔ ∃ t k, S.tri t k = a ∧ S.tri t (k + 1) = b := by
  simp only [dir, Finset.mem_image, Finset.mem_univ, true_and, Prod.exists, Prod.mk.injEq]

lemma has_iff {S : SeifertSurface L} {t : S.T} {v : S.V} : Has S.tri t v ↔ v ∈ Finset.univ.image (S.tri t) := by
  simp [Has]

/-- **A connected surface with a boundary is simple.** -/
theorem Connected.simple {S : SeifertSurface L} (hc : S.Connected) (hL : L.dedges.Nonempty) : S.Simple := by
  intro t u h
  by_contra hne
  obtain ⟨a, b, c, hab⟩ : ∃ a b c, Is S.tri t a b c := ⟨_, _, _, 0, rfl, rfl, rfl⟩
  have n1 := hab.ne S.tri_injective
  have n2 := hab.rot.ne S.tri_injective
  have n3 := hab.rot.rot.ne S.tri_injective
  have hba : Is S.tri u b a c := by
    obtain ⟨k, h1, h2, h3⟩ := id hab
    obtain ⟨i, hi⟩ := (h a).1 ⟨_, h1⟩
    obtain ⟨j, hj⟩ := (h b).1 ⟨_, h2⟩
    obtain ⟨l, hl⟩ := (h c).1 ⟨_, h3⟩
    have m1 : i ≠ j := fun e => n1 (hi.symm.trans (e ▸ hj))
    have m2 : j ≠ l := fun e => n2 (hj.symm.trans (e ▸ hl))
    have m3 : l ≠ i := fun e => n3 (hl.symm.trans (e ▸ hi))
    rcases (by decide : ∀ i j l : Fin 3, i ≠ j → j ≠ l → l ≠ i → (j = i + 1 ∧ l = i + 2) ∨ (i = j + 1 ∧ l = j + 2)) i j l m1 m2 m3
      with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact (hne (hab.unique S.coherent ⟨i, hi, hj, hl⟩).1).elim
    · exact ⟨j, hj, hi, hl⟩
  have hbig : ({t, u} : Set S.T) = Set.univ := by
    have := hc.conn.2 (Finset.univ.filter fun v => v = t ∨ v = u) (Finset.subset_univ _) ⟨t, by simp⟩ (by
      intro v hv w _ hvw
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hv ⊢
      obtain ⟨p, q, r, s, g1, g2⟩ := adj_iff.1 hvw
      rcases hv with rfl | rfl
      · right
        rcases hab.cases g1 with ⟨rfl, rfl, -⟩ | ⟨rfl, rfl, -⟩ | ⟨rfl, rfl, -⟩
        exacts [(g2.unique S.coherent hba).1, (g2.unique S.coherent hba.rot.rot).1, (g2.unique S.coherent hba.rot).1]
      · left
        rcases hba.cases g1 with ⟨rfl, rfl, -⟩ | ⟨rfl, rfl, -⟩ | ⟨rfl, rfl, -⟩
        exacts [(g2.unique S.coherent hab).1, (g2.unique S.coherent hab.rot.rot).1, (g2.unique S.coherent hab.rot).1])
    ext v
    have hv := Finset.mem_univ v
    rw [← this] at hv
    simpa using hv
  rw [S.dedges_eq_image] at hL
  obtain ⟨⟨p, q⟩, hpq⟩ := hL.of_image
  obtain ⟨g1, g2⟩ := mem_bd.1 (Finset.mem_coe.1 hpq)
  obtain ⟨v, -, r, hv⟩ := exists_is g1
  have hv' : v ∈ ({t, u} : Set S.T) := hbig ▸ Set.mem_univ v
  apply g2
  rcases hv' with rfl | rfl
  · rcases hab.cases hv with ⟨rfl, rfl, -⟩ | ⟨rfl, rfl, -⟩ | ⟨rfl, rfl, -⟩
    exacts [hba.edge (Finset.mem_univ _), hba.rot.rot.edge (Finset.mem_univ _), hba.rot.edge (Finset.mem_univ _)]
  · rcases hba.cases hv with ⟨rfl, rfl, -⟩ | ⟨rfl, rfl, -⟩ | ⟨rfl, rfl, -⟩
    exacts [hab.edge (Finset.mem_univ _), hab.rot.rot.edge (Finset.mem_univ _), hab.rot.edge (Finset.mem_univ _)]

variable {S : SeifertSurface L} {x y : S.V} {κ : ℝ}

/-- The new triangles meet properly. -/
lemma meets_new (hxy : x ≠ y) (h0 : 0 < κ) (h1 : κ < 1) (p q : T' S.tri x y) :
    MeetsProperly (newPos S.pos (pt (S.pos x) (S.pos y) κ)) (Finset.univ.image (tri' S.tri x y p)) (Finset.univ.image (tri' S.tri x y q)) := by
  have mem : ∀ {p : T' S.tri x y} {v : Option S.V}, v ∈ Finset.univ.image (tri' S.tri x y p) ↔ ∃ k, tri' S.tri x y p k = v := by simp
  have old : ∀ (p : T' S.tri x y) (w : Option S.V → ℝ), IsBaryOn (Finset.univ.image (tri' S.tri x y p)) w →
      IsBaryOn (Finset.univ.image (S.tri p.1.1)) (oldWeight x y κ w) ∧ (w (some x) = 0 ∨ w (some y) = 0) := by
    rintro p w ⟨w0, w1, w2⟩
    have hz : ∀ v, (Both S.tri x y p.1.1 ∧ v = rep x y p.1.2) → w (some v) = 0 := fun v h => w2 _ fun h' => (has_some.1 (mem.1 h')).2 h
    have hn : ¬Both S.tri x y p.1.1 → w none = 0 := fun h => w2 _ fun h' => h (has_none.1 (mem.1 h'))
    refine ⟨⟨fun v => ?_, by rw [sum_oldWeight, w1], fun v hv => ?_⟩, ?_⟩
    · unfold oldWeight
      have := w0 (some v)
      have a1 : 0 ≤ (1 - κ) * w none := mul_nonneg (by linarith) (w0 _)
      have a2 : 0 ≤ κ * w none := mul_nonneg h0.le (w0 _)
      split_ifs <;> linarith
    · have hv' : ¬Has S.tri p.1.1 v := fun h => hv (has_iff.1 h)
      have e1 : w (some v) = 0 := w2 _ fun h' => hv' (has_some.1 (mem.1 h')).1
      unfold oldWeight
      rw [e1]
      by_cases hB : Both S.tri x y p.1.1
      · rw [if_neg fun e : v = x => hv' (by rw [e]; exact hB.1), if_neg fun e : v = y => hv' (by rw [e]; exact hB.2)]; ring
      · rw [hn hB]; simp
    · by_cases hB : Both S.tri x y p.1.1
      · rcases rep_cases (x := x) (y := y) p.1.2 with e | e
        exacts [Or.inl (hz _ ⟨hB, e.symm⟩), Or.inr (hz _ ⟨hB, e.symm⟩)]
      · by_contra hcon
        push_neg at hcon
        have g : ∀ v, w (some v) ≠ 0 → Has S.tri p.1.1 v := fun v h => by
          by_contra h'
          exact h (w2 _ fun h'' => h' (has_some.1 (mem.1 h'')).1)
        exact hB ⟨g _ hcon.1, g _ hcon.2⟩
  intro w w' hw hw' e
  rw [realize_newPos, realize_newPos] at e
  obtain ⟨g1, g2⟩ := old p w hw
  obtain ⟨g3, g4⟩ := old q w' hw'
  exact oldWeight_unique hxy h0 h1 hw.1 hw'.1 g2 g4 (S.meets _ _ _ _ g1 g3 e)

/-- The surface with the new vertex; its boundary is given. -/
def bisect (hs : S.Simple) (h : (x, y) ∈ S.dir) (h0 : 0 < κ) (h1 : κ < 1) {L' : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hL' : L'.dedges = {e | ∃ (i : T' S.tri x y) (k : Fin 3), e = (newPos S.pos (pt (S.pos x) (S.pos y) κ) (tri' S.tri x y i k),
      newPos S.pos (pt (S.pos x) (S.pos y) κ) (tri' S.tri x y i (k + 1))) ∧
      ∀ j l, (tri' S.tri x y j l, tri' S.tri x y j (l + 1)) ≠ (tri' S.tri x y i (k + 1), tri' S.tri x y i k)}) : SeifertSurface L' where
  V := Option S.V
  T := T' S.tri x y
  pos := newPos S.pos (pt (S.pos x) (S.pos y) κ)
  tri := tri' S.tri x y
  tri_injective := tri'_injective S.tri_injective
  meets := meets_new (S.ne_of_mem_dir h) h0 h1
  coherent := coherent' S.tri_injective (S.ne_of_mem_dir h) S.coherent hs
  used v := by
    have hxy := S.ne_of_mem_dir h
    obtain ⟨t, k, h1, h2⟩ := mem_dir.1 h
    have hB : Both S.tri x y t := ⟨⟨_, h1⟩, ⟨_, h2⟩⟩
    rcases v with - | v
    · exact ⟨⟨(t, false), fun _ => hB⟩, has_none.2 hB⟩
    · obtain ⟨u, l, h3⟩ := S.used v
      by_cases hv : v = y
      · exact ⟨⟨(t, true), fun _ => hB⟩, has_some.2 ⟨by rw [hv]; exact hB.2, fun h => hxy (h.2.symm.trans hv)⟩⟩
      · exact ⟨⟨(u, false), fun h => by cases h⟩, has_some.2 ⟨⟨l, h3⟩, fun h => hv h.2⟩⟩
  fan := fan' S.tri_injective (S.ne_of_mem_dir h) S.fan
  boundary := hL'

/-- The number of boundary edges. -/
lemma card_bdry_eq (S : SeifertSurface L) : S.bdry.card = L.dedges.ncard := by
  rw [S.dedges_eq_image, bd_univ, Set.ncard_image_of_injective _ (S.pos_injective.prodMap S.pos_injective), Set.ncard_coe_finset]

/-- The number of triangles at the edge `x y`. -/
lemma card_both (h : (x, y) ∈ S.dir) : Fintype.card {t // Both S.tri x y t} = 1 + if (y, x) ∈ S.dir then 1 else 0 := by
  have hxy := S.ne_of_mem_dir h
  obtain ⟨t, -, a, ht⟩ := exists_is (S.dirs_univ ▸ h)
  have hB : ∀ {u b}, Is S.tri u x y b → Both S.tri x y u := fun ⟨k, h1, h2, _⟩ => ⟨⟨_, h1⟩, ⟨_, h2⟩⟩
  have hB' : ∀ {u b}, Is S.tri u y x b → Both S.tri x y u := fun ⟨k, h1, h2, _⟩ => ⟨⟨_, h2⟩, ⟨_, h1⟩⟩
  have hcases : ∀ u, Both S.tri x y u → (∃ b, Is S.tri u x y b) ∨ ∃ b, Is S.tri u y x b := by
    rintro u ⟨⟨i, hi⟩, ⟨j, hj⟩⟩
    rcases (by decide : ∀ i j : Fin 3, i = j ∨ j = i + 1 ∨ i = j + 1) i j with rfl | rfl | rfl
    exacts [(hxy (hi.symm.trans hj)).elim, Or.inl ⟨_, i, hi, hj, rfl⟩, Or.inr ⟨_, j, hj, hi, rfl⟩]
  split_ifs with h'
  · obtain ⟨u, -, b, hu⟩ := exists_is (S.dirs_univ ▸ h')
    have htu : t ≠ u := by
      rintro rfl
      obtain ⟨e1, -⟩ := ht.rot.same S.tri_injective hu
      exact ht.rot.rot.ne S.tri_injective e1
    rw [Fintype.card_eq_nat_card, show (1 + 1 : ℕ) = 2 from rfl, Nat.card_eq_two_iff]
    refine ⟨⟨t, hB ht⟩, ⟨u, hB' hu⟩, fun e => htu (congrArg Subtype.val e), Set.eq_univ_of_forall ?_⟩
    rintro ⟨v, hv⟩
    rcases hcases v hv with ⟨c, hc⟩ | ⟨c, hc⟩
    exacts [Or.inl (Subtype.ext (hc.unique S.coherent ht).1), Or.inr (Subtype.ext (hc.unique S.coherent hu).1)]
  · refine Fintype.card_eq_one_iff.2 ⟨⟨t, hB ht⟩, ?_⟩
    rintro ⟨v, hv⟩
    rcases hcases v hv with ⟨c, hc⟩ | ⟨c, hc⟩
    exacts [Subtype.ext (hc.unique S.coherent ht).1, (h' (S.dirs_univ ▸ hc.edge (Finset.mem_univ _))).elim]

lemma card_new : Fintype.card (T' S.tri x y) = Fintype.card S.T + Fintype.card {t // Both S.tri x y t} := by
  rw [← Fintype.card_sum]
  refine Fintype.card_congr
    { toFun := fun p => if h : p.1.2 = true then .inr ⟨p.1.1, p.2 h⟩ else .inl p.1.1
      invFun := Sum.elim (fun t => ⟨(t, false), fun h => by cases h⟩) fun t => ⟨(t.1, true), fun _ => t.2⟩
      left_inv := ?_
      right_inv := ?_ }
  · rintro ⟨⟨t, s⟩, h⟩
    cases s <;> simp
  · rintro (t | t) <;> simp

/-- The directed edges, as pairs of points. -/
def pdir (S : SeifertSurface L) : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ)) := {e | ∃ t k, e = (S.pos (S.tri t k), S.pos (S.tri t (k + 1)))}

/-- A point of a triangle is on one side of the line from a point on an edge to the opposite vertex. -/
lemma mem_hull_split {a b m r z : Fin 3 → ℝ} (hm : m ∈ openSegment ℝ a b) (hz : z ∈ convexHull ℝ ({a, b, r} : Set (Fin 3 → ℝ))) :
    z ∈ convexHull ℝ ({a, m, r} : Set (Fin 3 → ℝ)) ∨ z ∈ convexHull ℝ ({m, b, r} : Set (Fin 3 → ℝ)) := by
  have e : ∀ a b : Fin 3 → ℝ, ({a, b, r} : Set (Fin 3 → ℝ)) = insert r {a, b} := fun a b => by
    ext x; simp only [mem_insert_iff, mem_singleton_iff]; tauto
  have h : ∀ {a b z : Fin 3 → ℝ}, z ∈ convexHull ℝ ({a, b, r} : Set (Fin 3 → ℝ)) ↔ ∃ p ∈ segment ℝ a b, z ∈ segment ℝ r p := fun {a b z} => by
    rw [e, convexHull_insert (by simp), convexHull_pair]; simp
  rw [h, h]
  obtain ⟨p, hp, hz⟩ := h.1 hz
  obtain ⟨u, v, hu, hv, huv, rfl⟩ := hp
  obtain ⟨s, κ, hs, hκ, hsκ, rfl⟩ := hm
  rcases le_total v κ with g | g
  · refine Or.inl ⟨_, ⟨1 - v / κ, v / κ, by rw [sub_nonneg]; exact (div_le_one hκ).2 g, div_nonneg hv hκ.le, by ring, ?_⟩, hz⟩
    have e1 : v / κ * κ = v := div_mul_cancel₀ _ hκ.ne'
    have e2 : u = 1 - v / κ + v / κ * s := by rw [show s = 1 - κ by linarith, mul_sub, e1]; linarith
    rw [e2]; nth_rewrite 5 [← e1]; module
  · refine Or.inr ⟨_, ⟨u / s, 1 - u / s, div_nonneg hu hs.le, by rw [sub_nonneg]; exact (div_le_one hs).2 (by linarith), by ring, ?_⟩, hz⟩
    have e1 : u / s * s = u := div_mul_cancel₀ _ hs.ne'
    have e2 : v = u / s * κ + (1 - u / s) := by rw [show κ = 1 - s by linarith, mul_sub, e1]; linarith
    rw [e2]; nth_rewrite 3 [← e1]; module

/-- **A new vertex on an edge.** The new surface has the new vertex `m`, its triangles lie in the old ones and cover them, its edges are the old
edges except the one that is cut, and edges at `m`, and its boundary is a subdivision of the old one. -/
theorem exists_bisect (hs : S.Simple) (h : (x, y) ∈ S.dir) (h0 : 0 < κ) (h1 : κ < 1) :
    ∃ (L' : PolygonalLink ℝ (Fin 3 → ℝ)) (S' : SeifertSurface L'), DeltaEquiv L L' ∧ SubdividedBy L L' ∧ S'.Simple ∧
      (S.Connected → S'.Connected) ∧ S'.euler = S.euler ∧
      Set.range S'.pos = insert (pt (S.pos x) (S.pos y) κ) (Set.range S.pos) ∧
      (∀ i, ∃ j, ∀ k, S'.pos (S'.tri i k) ∈ convexHull ℝ (Set.range fun l => S.pos (S.tri j l))) ∧
      (∀ j, ∀ z ∈ convexHull ℝ (Set.range fun l => S.pos (S.tri j l)), ∃ i, z ∈ convexHull ℝ (Set.range fun k => S'.pos (S'.tri i k))) ∧
      ∀ e ∈ S'.pdir, e.1 = pt (S.pos x) (S.pos y) κ ∨ e.2 = pt (S.pos x) (S.pos y) κ ∨
        (e ∈ S.pdir ∧ e ≠ (S.pos x, S.pos y) ∧ e ≠ (S.pos y, S.pos x)) := by
  have hxy := S.ne_of_mem_dir h
  set m := pt (S.pos x) (S.pos y) κ with hm
  set P := newPos S.pos m with hP
  -- the directed edges and the boundary edges
  let D : Option S.V → Option S.V → Prop := fun a b => ∃ p k, tri' S.tri x y p k = a ∧ tri' S.tri x y p (k + 1) = b
  have d1 : ∀ a b, D (some a) (some b) ↔ (a, b) ∈ S.dir ∧ ¬(a = x ∧ b = y) ∧ ¬(a = y ∧ b = x) := fun a b => by
    rw [mem_dir]; exact dir_some_some hxy
  have third : ∀ {t : S.T} {k : Fin 3} {a b : S.V}, S.tri t k = a → S.tri t (k + 1) = b → ∀ c, Has S.tri t c → c ≠ a → c ≠ b →
      (b, c) ∈ S.dir ∧ (c, a) ∈ S.dir ∧ S.tri t (k + 1 + 1) = c ∧ S.tri t (k + 2 + 1) = a ∧ S.tri t (k + 2) = c := by
    rintro t k a b rfl rfl c ⟨l, rfl⟩ n1 n2
    have hl : l = k + 2 := (by decide : ∀ k l : Fin 3, l ≠ k → l ≠ k + 1 → l = k + 2) k l (fun e => n1 (e ▸ rfl)) fun e => n2 (e ▸ rfl)
    have e1 : k + 1 + 1 = k + 2 := (by decide : ∀ k : Fin 3, k + 1 + 1 = k + 2) k
    have e2 : k + 2 + 1 = k := (by decide : ∀ k : Fin 3, k + 2 + 1 = k) k
    subst hl
    exact ⟨mem_dir.2 ⟨t, k + 1, rfl, by rw [e1]⟩, mem_dir.2 ⟨t, k + 2, rfl, by rw [e2]⟩, by rw [e1], by rw [e2], rfl⟩
  have d2 : ∀ b, D none (some b) ∧ ¬D (some b) none ↔ (b = y ∧ (y, x) ∉ S.dir) ∨ (b = x ∧ (x, y) ∉ S.dir) := by
    intro b
    have e1 : D none (some b) ↔ _ := dir_none_some S.tri_injective
    have e2 : D (some b) none ↔ _ := dir_some_none S.tri_injective
    rw [e1, e2]
    constructor
    · rintro ⟨⟨t, k, hB, h2, h3⟩, h4⟩
      rcases h2 with h2 | h2
      · by_cases hb : b = y
        · refine Or.inl ⟨hb, fun h5 => h4 ?_⟩
          obtain ⟨u, l, h6, h7⟩ := mem_dir.1 h5
          exact ⟨u, l, ⟨⟨_, h7⟩, ⟨_, h6⟩⟩, h6.trans hb.symm, Or.inl h7⟩
        · obtain ⟨-, -, g, -, -⟩ := third h2 h3 y hB.2 hxy.symm (Ne.symm hb)
          exact (h4 ⟨t, k + 1, hB, h3, Or.inr g⟩).elim
      · by_cases hb : b = x
        · refine Or.inr ⟨hb, fun h5 => h4 ?_⟩
          obtain ⟨u, l, h6, h7⟩ := mem_dir.1 h5
          exact ⟨u, l, ⟨⟨_, h6⟩, ⟨_, h7⟩⟩, h6.trans hb.symm, Or.inr h7⟩
        · obtain ⟨-, -, g, -, -⟩ := third h2 h3 x hB.1 hxy (Ne.symm hb)
          exact (h4 ⟨t, k + 1, hB, h3, Or.inl g⟩).elim
    · rintro (⟨rfl, h2⟩ | ⟨rfl, h2⟩)
      · obtain ⟨t, k, h3, h4⟩ := mem_dir.1 h
        refine ⟨⟨t, k, ⟨⟨_, h3⟩, ⟨_, h4⟩⟩, Or.inl h3, h4⟩, ?_⟩
        rintro ⟨u, l, -, h5, h6 | h6⟩
        exacts [h2 (mem_dir.2 ⟨u, l, h5, h6⟩), ne_succ S.tri_injective u l (h5.trans h6.symm)]
      · exact (h2 h).elim
  have d3 : ∀ a, D (some a) none ∧ ¬D none (some a) ↔ (a = x ∧ (y, x) ∉ S.dir) ∨ (a = y ∧ (x, y) ∉ S.dir) := by
    intro a
    have e1 : D none (some a) ↔ _ := dir_none_some S.tri_injective
    have e2 : D (some a) none ↔ _ := dir_some_none S.tri_injective
    rw [e1, e2]
    constructor
    · rintro ⟨⟨t, k, hB, h3, h2⟩, h4⟩
      rcases h2 with h2 | h2
      · by_cases ha : a = y
        · refine Or.inr ⟨ha, fun h5 => h4 ?_⟩
          obtain ⟨u, l, h6, h7⟩ := mem_dir.1 h5
          exact ⟨u, l, ⟨⟨_, h6⟩, ⟨_, h7⟩⟩, Or.inl h6, h7.trans ha.symm⟩
        · obtain ⟨-, -, -, g, g'⟩ := third h3 h2 y hB.2 (Ne.symm ha) hxy.symm
          exact (h4 ⟨t, k + 2, hB, Or.inr g', g⟩).elim
      · by_cases ha : a = x
        · refine Or.inl ⟨ha, fun h5 => h4 ?_⟩
          obtain ⟨u, l, h6, h7⟩ := mem_dir.1 h5
          exact ⟨u, l, ⟨⟨_, h7⟩, ⟨_, h6⟩⟩, Or.inr h6, h7.trans ha.symm⟩
        · obtain ⟨-, -, -, g, g'⟩ := third h3 h2 x hB.1 (Ne.symm ha) hxy
          exact (h4 ⟨t, k + 2, hB, Or.inl g', g⟩).elim
    · rintro (⟨rfl, h2⟩ | ⟨rfl, h2⟩)
      · obtain ⟨t, k, h3, h4⟩ := mem_dir.1 h
        refine ⟨⟨t, k, ⟨⟨_, h3⟩, ⟨_, h4⟩⟩, h3, Or.inr h4⟩, ?_⟩
        rintro ⟨u, l, -, h6 | h6, h5⟩
        exacts [ne_succ S.tri_injective u l (h6.trans h5.symm), h2 (mem_dir.2 ⟨u, l, h6, h5⟩)]
      · exact (h2 h).elim
  have hnn : ¬D none none := by
    rintro ⟨p, k, h1, h2⟩
    exact ne_succ (tri'_injective S.tri_injective) p k (h1.trans h2.symm)
  -- the boundary in terms of `D`
  have bd' : {e | ∃ (i : T' S.tri x y) (k : Fin 3), e = (P (tri' S.tri x y i k), P (tri' S.tri x y i (k + 1))) ∧
      ∀ j l, (tri' S.tri x y j l, tri' S.tri x y j (l + 1)) ≠ (tri' S.tri x y i (k + 1), tri' S.tri x y i k)} =
      {e | ∃ a b, (D a b ∧ ¬D b a) ∧ e = (P a, P b)} := by
    ext e
    constructor
    · rintro ⟨i, k, rfl, h⟩
      exact ⟨_, _, ⟨⟨i, k, rfl, rfl⟩, fun ⟨j, l, g1, g2⟩ => h j l (Prod.ext g1 g2)⟩, rfl⟩
    · rintro ⟨_, _, ⟨⟨i, k, rfl, rfl⟩, h⟩, rfl⟩
      exact ⟨i, k, rfl, fun j l g => h ⟨j, l, (Prod.ext_iff.1 g).1, (Prod.ext_iff.1 g).2⟩⟩
  have bd0 : L.dedges = {e | ∃ a b, ((a, b) ∈ S.dir ∧ (b, a) ∉ S.dir) ∧ e = (S.pos a, S.pos b)} := by
    rw [S.dedges_eq_image, bd_univ]
    ext e
    constructor
    · rintro ⟨⟨a, b⟩, h, rfl⟩; exact ⟨a, b, Finset.mem_filter.1 (Finset.mem_coe.1 h), rfl⟩
    · rintro ⟨a, b, h, rfl⟩; exact ⟨(a, b), Finset.mem_coe.2 (Finset.mem_filter.2 h), rfl⟩
  have hpm : m ∈ openSegment ℝ (S.pos x) (S.pos y) := ⟨1 - κ, κ, by linarith, h0, by ring, by rw [hm]; unfold pt; module⟩
  -- the new link
  obtain ⟨L', hL', he1, he2, hcard⟩ : ∃ L' : PolygonalLink ℝ (Fin 3 → ℝ),
      L'.dedges = {e | ∃ a b, (D a b ∧ ¬D b a) ∧ e = (P a, P b)} ∧ DeltaEquiv L L' ∧ SubdividedBy L L' ∧
      L'.dedges.ncard = L.dedges.ncard + if (y, x) ∈ S.dir then 0 else 1 := by
    by_cases hyx : (y, x) ∈ S.dir
    · refine ⟨L, ?_, Relation.EqvGen.refl _, ⟨fun e he => ⟨_, he⟩, fun e he => ⟨e.1, e.2, he, 0, 1, le_rfl, one_pos, le_rfl,
        (pt_zero).symm, (pt_one).symm⟩⟩, by simp [hyx]⟩
      rw [bd0]
      ext e
      constructor
      · rintro ⟨a, b, ⟨g1, g2⟩, rfl⟩
        have n1 : ¬(a = x ∧ b = y) := by rintro ⟨rfl, rfl⟩; exact g2 hyx
        have n2 : ¬(a = y ∧ b = x) := by rintro ⟨rfl, rfl⟩; exact g2 h
        exact ⟨some a, some b, ⟨(d1 a b).2 ⟨g1, n1, n2⟩, fun g => g2 ((d1 b a).1 g).1⟩, rfl⟩
      · rintro ⟨a, b, ⟨g1, g2⟩, rfl⟩
        rcases a with - | a <;> rcases b with - | b
        · exact (hnn g1).elim
        · rcases (d2 b).1 ⟨g1, g2⟩ with ⟨-, g⟩ | ⟨-, g⟩
          exacts [(g hyx).elim, (g h).elim]
        · rcases (d3 a).1 ⟨g1, g2⟩ with ⟨-, g⟩ | ⟨-, g⟩
          exacts [(g hyx).elim, (g h).elim]
        · obtain ⟨g3, n1, n2⟩ := (d1 a b).1 g1
          exact ⟨a, b, ⟨g3, fun g4 => g2 ((d1 b a).2 ⟨g4, fun g => n2 ⟨g.2, g.1⟩, fun g => n1 ⟨g.2, g.1⟩⟩)⟩, rfl⟩
    · have hXY : (S.pos x, S.pos y) ∈ L.dedges := by rw [bd0]; exact ⟨x, y, ⟨h, hyx⟩, rfl⟩
      obtain ⟨L', hL'⟩ := exists_isDelta_insert hXY hpm
      have hXY' : S.pos x ≠ S.pos y := fun e => hxy (S.pos_injective e)
      obtain ⟨n1, n2, -⟩ := openSegment_facts hXY' hpm
      refine ⟨L', ?_, hL'.deltaEquiv, ⟨fun e he => ?_, fun e he => ?_⟩, ?_⟩
      · rw [hL'.eq, bd0]
        ext e
        constructor
        · rintro (⟨⟨a, b, ⟨g1, g2⟩, rfl⟩, g3⟩ | rfl | rfl)
          · have n1 : ¬(a = x ∧ b = y) := by rintro ⟨rfl, rfl⟩; exact g3 rfl
            have n2 : ¬(a = y ∧ b = x) := by rintro ⟨rfl, rfl⟩; exact g2 h
            exact ⟨some a, some b, ⟨(d1 a b).2 ⟨g1, n1, n2⟩, fun g => g2 ((d1 b a).1 g).1⟩, rfl⟩
          · exact ⟨some x, none, (d3 x).2 (Or.inl ⟨rfl, hyx⟩), rfl⟩
          · exact ⟨none, some y, (d2 y).2 (Or.inl ⟨rfl, hyx⟩), rfl⟩
        · rintro ⟨a, b, ⟨g1, g2⟩, rfl⟩
          rcases a with - | a <;> rcases b with - | b
          · exact (hnn g1).elim
          · rcases (d2 b).1 ⟨g1, g2⟩ with ⟨rfl, -⟩ | ⟨-, g⟩
            exacts [Or.inr (Or.inr rfl), (g h).elim]
          · rcases (d3 a).1 ⟨g1, g2⟩ with ⟨rfl, -⟩ | ⟨-, g⟩
            exacts [Or.inr (Or.inl rfl), (g h).elim]
          · obtain ⟨g3, n1, n2⟩ := (d1 a b).1 g1
            refine Or.inl ⟨⟨a, b, ⟨g3, fun g4 => g2 ((d1 b a).2 ⟨g4, fun g => n2 ⟨g.2, g.1⟩, fun g => n1 ⟨g.2, g.1⟩⟩)⟩, rfl⟩, fun g => ?_⟩
            exact n1 ⟨S.pos_injective (congrArg Prod.fst g), S.pos_injective (congrArg Prod.snd g)⟩
      · by_cases hee : e = (S.pos x, S.pos y)
        · subst hee; exact ⟨m, hL'.ac⟩
        · exact ⟨e.2, by rw [hL'.eq]; exact Or.inl ⟨he, hee⟩⟩
      · rw [hL'.eq] at he
        rcases he with ⟨he, -⟩ | rfl | rfl
        · exact ⟨e.1, e.2, he, 0, 1, le_rfl, one_pos, le_rfl, (pt_zero).symm, (pt_one).symm⟩
        · exact ⟨_, _, hXY, 0, κ, le_rfl, h0, h1.le, (pt_zero).symm, rfl⟩
        · exact ⟨_, _, hXY, κ, 1, h0.le, h1, le_rfl, rfl, (pt_one).symm⟩
      · have f : L.dedges.Finite := L.dedges_finite
        have m1 : (S.pos x, m) ∉ L.dedges := fun g => n2 (dedges_fst_unique g hXY)
        have m2 : (m, S.pos y) ∉ L.dedges := fun g => n1 (dedges_snd_unique g hXY)
        have hc := Set.ncard_diff_singleton_add_one hXY f
        rw [hL'.eq, if_neg hyx, Set.union_insert, Set.union_singleton,
          Set.ncard_insert_of_notMem _ ((f.subset Set.diff_subset).insert _),
          Set.ncard_insert_of_notMem (fun g => m2 g.1) (f.subset Set.diff_subset), hc]
        rintro (g | g)
        exacts [n1 (congrArg Prod.fst g).symm, m1 g.1]
  refine ⟨L', S.bisect hs h h0 h1 (hL'.trans bd'.symm), he1, he2, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- simple
    intro p q hpq
    have h2 : Both S.tri x y p.1.1 ↔ Both S.tri x y q.1.1 := by rw [← has_none, ← has_none]; exact hpq none
    have hsub : ∀ {p q : T' S.tri x y}, (∀ v, (∃ k, tri' S.tri x y p k = v) ↔ ∃ k, tri' S.tri x y q k = v) →
        ∀ v, Has S.tri p.1.1 v → Has S.tri q.1.1 v := by
      intro p q hpq v hv
      by_cases hv' : Both S.tri x y p.1.1 ∧ v = rep x y p.1.2
      · have hq := has_none.1 ((hpq none).1 (has_none.2 hv'.1))
        rcases rep_cases (x := x) (y := y) p.1.2 with e | e <;> rw [hv'.2, e]
        exacts [hq.1, hq.2]
      · exact (has_some.1 ((hpq (some v)).1 (has_some.2 ⟨hv, hv'⟩))).1
    have h3 : p.1.1 = q.1.1 := hs _ _ fun v => ⟨hsub hpq v, hsub (fun v => (hpq v).symm) v⟩
    have h4 : p.1.2 = q.1.2 := by
      by_cases hB : Both S.tri x y p.1.1
      · have g : ∀ {p q : T' S.tri x y}, (∀ v, (∃ k, tri' S.tri x y p k = v) ↔ ∃ k, tri' S.tri x y q k = v) →
            Both S.tri x y p.1.1 → Both S.tri x y q.1.1 → p.1.2 = false → q.1.2 = false := by
          intro p q hpq hB hB' e
          have g1 := (has_some.1 ((hpq (some x)).1 (has_some.2 ⟨hB.1, fun g => hxy (by rw [g.2, e]; rfl)⟩))).2
          rcases e' : q.1.2 with - | -
          · rfl
          · exact (g1 ⟨hB', by rw [e']; rfl⟩).elim
        rcases e : p.1.2 with - | -
        · exact (g hpq hB (h2.1 hB) e).symm
        · rcases e' : q.1.2 with - | -
          · rw [g (fun v => (hpq v).symm) (h2.1 hB) hB e'] at e; cases e
          · rfl
      · have e1 : p.1.2 = false := by
          rcases e : p.1.2 with - | -
          exacts [rfl, (hB (p.2 e)).elim]
        have e2 : q.1.2 = false := by
          rcases e : q.1.2 with - | -
          exacts [rfl, (hB (h2.2 (q.2 e))).elim]
        rw [e1, e2]
    exact Subtype.ext (Prod.ext h3 h4)
  · -- connected
    rintro ⟨⟨t₀⟩, hc⟩
    refine ⟨⟨⟨(t₀, false), fun h => by cases h⟩⟩, ?_⟩
    change ∀ p q : T' S.tri x y, Relation.ReflTransGen (fun p q => ∃ k l, tri' S.tri x y p k = tri' S.tri x y q l) p q
    have g1 : ∀ p q : T' S.tri x y, p.1.1 = q.1.1 → Relation.ReflTransGen (fun p q => ∃ k l, tri' S.tri x y p k = tri' S.tri x y q l) p q := by
      intro p q e
      by_cases hB : Both S.tri x y p.1.1
      · obtain ⟨k, hk⟩ := has_none.2 hB
        obtain ⟨l, hl⟩ := (has_none (p := q)).2 (e ▸ hB)
        exact .single ⟨k, l, hk.trans hl.symm⟩
      · have e1 : p.1.2 = false := by
          rcases e : p.1.2 with - | -
          exacts [rfl, (hB (p.2 e)).elim]
        have e2 : q.1.2 = false := by
          rcases e' : q.1.2 with - | -
          exacts [rfl, (hB (e ▸ q.2 e')).elim]
        rw [show p = q from Subtype.ext (Prod.ext e (e1.trans e2.symm))]
    have g2 : ∀ t v, Has S.tri t v → ∃ p : T' S.tri x y, p.1.1 = t ∧ ∃ k, tri' S.tri x y p k = some v := by
      intro t v hv
      by_cases hvx : v = x
      · exact ⟨⟨(t, false), fun h => by cases h⟩, rfl, has_some.2 ⟨hv, fun h' => hxy (hvx.symm.trans h'.2)⟩⟩
      · by_cases hB : Both S.tri x y t
        · exact ⟨⟨(t, true), fun _ => hB⟩, rfl, has_some.2 ⟨hv, fun h' => hvx h'.2⟩⟩
        · exact ⟨⟨(t, false), fun h => by cases h⟩, rfl, has_some.2 ⟨hv, fun h' => hB h'.1⟩⟩
    intro p q
    have g3 : ∀ j, Relation.ReflTransGen (fun i j => ∃ k l, S.tri i k = S.tri j l) p.1.1 j → ∀ q : T' S.tri x y, q.1.1 = j →
        Relation.ReflTransGen (fun p q => ∃ k l, tri' S.tri x y p k = tri' S.tri x y q l) p q := by
      intro j hj
      induction hj with
      | refl => exact fun q e => g1 p q e.symm
      | tail _ hij ih =>
        intro q e
        obtain ⟨k, l, hkl⟩ := hij
        obtain ⟨r, r1, k', hr⟩ := g2 _ _ ⟨k, rfl⟩
        obtain ⟨u, u1, l', hu⟩ := g2 _ _ ⟨l, hkl.symm⟩
        exact ((ih r r1).tail ⟨k', l', hr.trans hu.symm⟩).trans (g1 u q (u1.trans e.symm))
    exact g3 _ (hc _ _) q rfl
  · -- the Euler characteristic
    have e1 := S.two_mul_euler
    have e2 := (S.bisect hs h h0 h1 (hL'.trans bd'.symm)).two_mul_euler
    have e3 : Fintype.card (S.bisect hs h h0 h1 (hL'.trans bd'.symm)).V = Fintype.card S.V + 1 := Fintype.card_option
    have e4 : Fintype.card (S.bisect hs h h0 h1 (hL'.trans bd'.symm)).T = _ := card_new
    rw [card_both h] at e4
    rw [e3, e4, SeifertSurface.card_bdry_eq (S.bisect hs h h0 h1 (hL'.trans bd'.symm)), hcard] at e2
    rw [card_bdry_eq] at e1
    split_ifs at e2 <;> push_cast at e2 <;> linarith
  · ext z
    constructor
    · rintro ⟨- | v, rfl⟩
      exacts [Or.inl rfl, Or.inr ⟨v, rfl⟩]
    · rintro (rfl | ⟨v, rfl⟩)
      exacts [⟨none, rfl⟩, ⟨some v, rfl⟩]
  · intro (p : T' S.tri x y)
    refine ⟨p.1.1, fun k => ?_⟩
    change P (tri' S.tri x y p k) ∈ _
    rcases e : tri' S.tri x y p k with - | v
    · obtain ⟨⟨⟨i, hi⟩, ⟨j, hj⟩⟩, -⟩ := tri'_eq_none.1 e
      have g1 : S.pos x ∈ Set.range fun l => S.pos (S.tri p.1.1 l) := ⟨i, congrArg S.pos hi⟩
      have g2 : S.pos y ∈ Set.range fun l => S.pos (S.tri p.1.1 l) := ⟨j, congrArg S.pos hj⟩
      exact (convex_convexHull ℝ _).segment_subset (subset_convexHull ℝ _ g1) (subset_convexHull ℝ _ g2)
        (openSegment_subset_segment ℝ _ _ hpm)
    · exact subset_convexHull ℝ _ ⟨k, congrArg S.pos (tri'_eq_some.1 e).1⟩
  · intro t z hz
    change ∃ p : T' S.tri x y, z ∈ convexHull ℝ (Set.range fun k => P (tri' S.tri x y p k))
    have old : ∀ {p : T' S.tri x y} {v : S.V}, Has S.tri p.1.1 v → ¬(Both S.tri x y p.1.1 ∧ v = rep x y p.1.2) →
        S.pos v ∈ Set.range fun k => P (tri' S.tri x y p k) := fun {p v} h1 h2 => by
      obtain ⟨k, hk⟩ := has_some.2 ⟨h1, h2⟩; exact ⟨k, by simp only [hk]; rfl⟩
    by_cases hB : Both S.tri x y t
    · have hnew : ∀ s, m ∈ Set.range fun k => P (tri' S.tri x y ⟨(t, s), fun _ => hB⟩ k) := fun s => by
        obtain ⟨k, hk⟩ := (has_none (p := (⟨(t, s), fun _ => hB⟩ : T' S.tri x y))).2 hB
        exact ⟨k, by simp only [hk]; rfl⟩
      obtain ⟨r, hr, h1, h2⟩ : ∃ r, (Set.range fun l => S.pos (S.tri t l)) = {S.pos x, S.pos y, S.pos r} ∧ (r ≠ x ∧ r ≠ y) ∧ Has S.tri t r := by
        obtain ⟨⟨k, hk⟩, l, hl⟩ := id hB
        obtain ⟨n, hn1, hn2, hn3⟩ := (by decide : ∀ k l : Fin 3, k ≠ l → ∃ n, n ≠ k ∧ n ≠ l ∧ ∀ i, i = k ∨ i = l ∨ i = n) k l
          fun e => hxy (hk.symm.trans ((congrArg _ e).trans hl))
        refine ⟨S.tri t n, ?_, ⟨fun e => hn1 (S.tri_injective t (e.trans hk.symm)), fun e => hn2 (S.tri_injective t (e.trans hl.symm))⟩, n, rfl⟩
        ext z
        simp only [mem_range, mem_insert_iff, mem_singleton_iff]
        constructor
        · rintro ⟨i, rfl⟩
          rcases hn3 i with rfl | rfl | rfl
          exacts [Or.inl (congrArg S.pos hk), Or.inr (Or.inl (congrArg S.pos hl)), Or.inr (Or.inr rfl)]
        · rintro (rfl | rfl | rfl)
          exacts [⟨k, congrArg S.pos hk⟩, ⟨l, congrArg S.pos hl⟩, ⟨n, rfl⟩]
      rw [hr] at hz
      rcases mem_hull_split hpm hz with hz | hz
      · refine ⟨⟨(t, false), fun _ => hB⟩, convexHull_mono ?_ hz⟩
        rintro _ (rfl | rfl | rfl)
        exacts [old hB.1 fun h => hxy h.2, hnew false, old h2 fun h => h1.2 h.2]
      · refine ⟨⟨(t, true), fun _ => hB⟩, convexHull_mono ?_ hz⟩
        rintro _ (rfl | rfl | rfl)
        exacts [hnew true, old hB.2 fun h => hxy h.2.symm, old h2 fun h => h1.1 h.2]
    · refine ⟨⟨(t, false), fun h => by cases h⟩, convexHull_mono ?_ hz⟩
      rintro _ ⟨l, rfl⟩
      exact old ⟨l, rfl⟩ fun h => hB h.1
  · rintro e ⟨p, k, rfl⟩
    change P (tri' S.tri x y p k) = m ∨ P (tri' S.tri x y p (k + 1)) = m ∨ (P (tri' S.tri x y p k), P (tri' S.tri x y p (k + 1))) ∈ _ ∧
      (P (tri' S.tri x y p k), P (tri' S.tri x y p (k + 1))) ≠ _ ∧ (P (tri' S.tri x y p k), P (tri' S.tri x y p (k + 1))) ≠ _
    have hD : D (tri' S.tri x y p k) (tri' S.tri x y p (k + 1)) := ⟨p, k, rfl, rfl⟩
    rcases ea : tri' S.tri x y p k with - | a <;> rcases eb : tri' S.tri x y p (k + 1) with - | b
    · exact Or.inl rfl
    · exact Or.inl rfl
    · exact Or.inr (Or.inl rfl)
    · rw [ea, eb] at hD
      obtain ⟨g1, n1, n2⟩ := (d1 a b).1 hD
      obtain ⟨t, l, rfl, rfl⟩ := mem_dir.1 g1
      exact Or.inr (Or.inr ⟨⟨t, l, rfl⟩, fun g => n1 ⟨S.pos_injective (congrArg Prod.fst g), S.pos_injective (congrArg Prod.snd g)⟩,
        fun g => n2 ⟨S.pos_injective (congrArg Prod.fst g), S.pos_injective (congrArg Prod.snd g)⟩⟩)

end SeifertSurface

end QOU.MathlibExt.PL
