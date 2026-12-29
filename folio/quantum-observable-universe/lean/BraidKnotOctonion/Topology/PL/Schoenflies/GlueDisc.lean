/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.PlaneHalves
import BraidKnotOctonion.Topology.PL.Schoenflies.Sphere

set_option autoImplicit false

/-!
# Closing a triangulated disc with another one

* `Triangles.TriSphere`: a triangulated sphere in space.
* `Triangles.exists_glue`: let `X` and `D` be triangulated discs in `ℝ³` with the same boundary loop `C`,
from two different triangulations. If the triangles of `X` and of `D` meet only in common faces, and each
edge of `X` between vertices of `C` is an edge of `C`, then the two discs form a triangulated sphere.

The disc `D` is given the opposite orientation if necessary, so that its boundary is `C` backwards. Then
no directed edge is used twice, the Euler characteristics add up, and at each vertex of `C` the two fans
form one.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling

variable {S T : Type} [DecidableEq S] [DecidableEq T]

omit [DecidableEq T] in
/-- The triangles are a triangulation in the sense of `Disc.lean`. -/
lemma Triangles.isTriangulated (Q : Triangles T) : IsTriangulated ℝ Q.P where
  indep t := by
    rw [affineIndependent_iff_of_fintype]
    intro w hw h
    rw [Finset.weightedVSub_eq_linear_combination _ hw, Fin.sum_univ_three] at h
    rw [Fin.sum_univ_three] at hw
    have h0 : w 0 = -w 1 - w 2 := by linarith
    obtain ⟨h1, h2⟩ := Q.frame t (w 1) (w 2) (by rw [← h, h0]; module)
    intro i
    fin_cases i
    exacts [by change w 0 = 0; rw [h0, h1, h2]; ring, h1, h2]
  meet t u _ h := Q.meet t u _ h.1 h.2
  coh := Q.coh

/-- **A triangulated sphere in space.** (`eul` is twice the Euler characteristic.) -/
structure Triangles.TriSphere [Fintype S] (Q : Triangles S) : Prop where
  conn : Conn Q.P univ
  closed : bd Q.P univ = ∅
  euler : eul Q.P univ = 4
  fan : ∀ v, FanOn Q.P univ v
  simple : ∀ t u, Set.range (Q.P t) = Set.range (Q.P u) → t = u

omit [DecidableEq S] in
lemma Triangles.TriSphere.isSphere [Fintype S] {Q : Triangles S} (h : Q.TriSphere) :
    IsSphere Q.P univ :=
  ⟨h.conn, h.closed, h.euler, fun t _ u _ => h.simple t u⟩

/-- **Two triangles of a connected surface with the same vertices are the whole surface.** -/
lemma Triangles.eq_pair_of_range_eq [Fintype S] (Q : Triangles S) (hc : Conn Q.P univ)
    {t u : S} (hne : t ≠ u) (h : Set.range (Q.P t) = Set.range (Q.P u)) :
    ({t, u} : Finset S) = univ := by
  have key : ∀ {t u}, t ≠ u → Set.range (Q.P t) = Set.range (Q.P u) → ∀ k,
      (Q.P t (k + 1), Q.P t k) ∈ dirs Q.P {u} := by
    intro t u hne h k
    have hk : Q.P t k ≠ Q.P t (k + 1) := fun h =>
      absurd (Q.injective t h) ((by decide : ∀ k : Fin 3, k ≠ k + 1) k)
    obtain ⟨l, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩ := Q.edge_of_mem (h ▸ ⟨k, rfl⟩ : Q.P t k ∈ Set.range (Q.P u))
      (h ▸ ⟨k + 1, rfl⟩ : Q.P t (k + 1) ∈ Set.range (Q.P u)) hk
    · exact absurd (congrArg Prod.fst (@Q.coh (u, l) (t, k) (Prod.ext h1 h2))).symm hne
    · exact mem_dirs.2 ⟨u, mem_singleton_self u, l, Prod.ext h1 h2⟩
  refine hc.eq_of_bd_empty (subset_univ _) ⟨t, mem_insert_self _ _⟩ ?_ Q.coh
  refine eq_empty_of_forall_notMem fun ⟨a, b⟩ hab => ?_
  obtain ⟨h1, h2⟩ := mem_bd.1 hab
  obtain ⟨x, hx, k, hk⟩ := mem_dirs.1 h1
  obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hk
  rcases mem_insert.1 hx with rfl | hx
  · exact h2 (PlaneCrossing.dirs_mono (by simp) (key hne h k))
  · obtain rfl := mem_singleton.1 hx
    exact h2 (PlaneCrossing.dirs_mono (by simp) (key hne.symm h.symm k))

omit [DecidableEq T] in
/-- **A disc with a boundary along `C` in either direction can be oriented.** -/
lemma Triangles.exists_orient [DecidableEq T] (Δ : Triangles T) {D : Finset T}
    {C : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))} (hb : bd Δ.P D = C ∨ bd Δ.P D = C.image Prod.swap)
    (hc : Conn Δ.P D) (he : eul Δ.P D = 2) (hf : ∀ v, FanOn Δ.P D v) :
    ∃ Δ' : Triangles T, (∀ t, Set.range (Δ'.P t) = Set.range (Δ.P t)) ∧
      bd Δ'.P D = C.image Prod.swap ∧ Conn Δ'.P D ∧ eul Δ'.P D = 2 ∧ ∀ v, FanOn Δ'.P D v := by
  rcases hb with h | h
  · have hr : ∀ t, Set.range (rev Δ.P t) = Set.range (Δ.P t) := fun t => by
      ext x
      exact ⟨fun ⟨k, e⟩ => ⟨-k, e⟩, fun ⟨k, e⟩ => ⟨-k, by unfold rev; rw [neg_neg]; exact e⟩⟩
    refine ⟨⟨rev Δ.P, fun t => frame_rev (Δ.frame t), fun t u x h1 h2 => ?_, fun x y e => ?_⟩, hr,
      by change bd (rev Δ.P) D = _; rw [bd_rev, h], conn_rev hc,
      by change eul (rev Δ.P) D = _; rw [eul_rev, he], fun v => fanOn_rev (hf v)⟩
    · rw [hr] at h1 h2 ⊢
      rw [hr]; exact Δ.meet t u x h1 h2
    · obtain ⟨t, k⟩ := x
      obtain ⟨u, l⟩ := y
      obtain ⟨e1, e2⟩ := Prod.ext_iff.1 e
      have := @Δ.coh (t, -(k + 1)) (u, -(l + 1)) (by
        simp only [(by decide : ∀ k : Fin 3, -(k + 1) + 1 = -k)]; exact Prod.ext e2 e1)
      obtain ⟨g1, g2⟩ := Prod.ext_iff.1 this
      exact Prod.ext g1 ((by decide : ∀ k l : Fin 3, -(k + 1) = -(l + 1) → k = l) k l g2)
  · exact ⟨Δ, fun _ => rfl, h, hc, he, hf⟩

/-- **Two discs with the same boundary form a sphere.** An edge of both discs is in the boundary. -/
theorem Triangles.exists_glue_of_edge (Q : Triangles S) (Δ : Triangles T) {X : Finset S} {D : Finset T}
    {C : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))} (hC : IsLoop C) (hbX : bd Q.P X = C)
    (hcX : Conn Q.P X) (heX : eul Q.P X = 2) (hfX : ∀ v, FanOn Q.P X v)
    (hbD : bd Δ.P D = C ∨ bd Δ.P D = C.image Prod.swap) (hcD : Conn Δ.P D) (heD : eul Δ.P D = 2)
    (hfD : ∀ v, FanOn Δ.P D v)
    (hv : ∀ v ∈ verts Q.P X, v ∈ verts Δ.P D → v ∈ C.image Prod.fst)
    (hedge : ∀ a b, (a, b) ∈ dirs Q.P X → (a, b) ∈ dirs Δ.P D ∨ (b, a) ∈ dirs Δ.P D → (a, b) ∈ C)
    (hmeet : ∀ s ∈ X, ∀ t ∈ D, ∀ x, x ∈ convexHull ℝ (Set.range (Q.P s)) →
      x ∈ convexHull ℝ (Set.range (Δ.P t)) → x ∈ convexHull ℝ (Set.range (Q.P s) ∩ Set.range (Δ.P t)))
    (hne : ∀ s ∈ X, ∀ t ∈ D, Set.range (Q.P s) ≠ Set.range (Δ.P t)) :
    ∃ Q' : Triangles ({s // s ∈ X} ⊕ {t // t ∈ D}), Q'.TriSphere ∧
      area ℝ Q'.P univ = area ℝ Q.P X ∪ area ℝ Δ.P D ∧
        area ℝ Q.P X ∩ area ℝ Δ.P D ⊆ edgeUnion ℝ C ∧
        (∀ s, Set.range (Q'.P (.inl s)) = Set.range (Q.P s)) ∧ ∀ t, Set.range (Q'.P (.inr t)) = Set.range (Δ.P t) := by
  obtain ⟨Δ', hr, hb, hc, he, hf⟩ := Δ.exists_orient hbD hcD heD hfD
  have hvD : verts Δ'.P D = verts Δ.P D := by
    ext v
    simp only [mem_verts, ← Set.mem_range, hr]
  let P : {s // s ∈ X} ⊕ {t // t ∈ D} → Fin 3 → Fin 3 → ℝ :=
    Sum.elim (fun s => Q.P s.1) fun t => Δ'.P t.1
  have mixed : ∀ (s : {s // s ∈ X}) (k : Fin 3) (t : {t // t ∈ D}) (l : Fin 3),
      (Q.P s k, Q.P s (k + 1)) ≠ (Δ'.P t l, Δ'.P t (l + 1)) := by
    intro s k t l h
    obtain ⟨e1, e2⟩ := Prod.ext_iff.1 h
    have h1 := hedge _ _ (mem_dirs.2 ⟨s, s.2, k, rfl⟩) (by
      obtain ⟨i, hi⟩ : Q.P s k ∈ Set.range (Δ.P t) := by rw [← hr]; exact ⟨l, e1.symm⟩
      obtain ⟨j, hj⟩ : Q.P s (k + 1) ∈ Set.range (Δ.P t) := by rw [← hr]; exact ⟨l + 1, e2.symm⟩
      have hij : i ≠ j := by
        rintro rfl
        exact absurd (Q.injective s (hi.symm.trans hj)) ((by decide : ∀ k : Fin 3, k ≠ k + 1) k)
      rw [← hi, ← hj]
      rcases (by decide : ∀ i j : Fin 3, i ≠ j → j = i + 1 ∨ i = j + 1) i j hij with rfl | rfl
      exacts [Or.inl (mem_dirs.2 ⟨t, t.2, _, rfl⟩), Or.inr (mem_dirs.2 ⟨t, t.2, _, rfl⟩)])
    have h2 : (Q.P s (k + 1), Q.P s k) ∈ bd Δ'.P D := by rw [hb]; exact mem_image_swap.2 h1
    exact (mem_bd.1 h2).2 (mem_dirs.2 ⟨t, t.2, l, h.symm⟩)
  have hco : Function.Injective fun x : ({s // s ∈ X} ⊕ {t // t ∈ D}) × Fin 3 =>
      (P x.1 x.2, P x.1 (x.2 + 1)) := by
    rintro ⟨s | t, k⟩ ⟨s' | t', l⟩ h
    · obtain ⟨h1, h2⟩ := Prod.ext_iff.1 (@Q.coh (s.1, k) (s'.1, l) h)
      obtain rfl : s = s' := Subtype.ext h1
      exact Prod.ext rfl h2
    · exact (mixed _ _ _ _ h).elim
    · exact (mixed _ _ _ _ h.symm).elim
    · obtain ⟨h1, h2⟩ := Prod.ext_iff.1 (@Δ'.coh (t.1, k) (t'.1, l) h)
      obtain rfl : t = t' := Subtype.ext h1
      exact Prod.ext rfl h2
  let Q' : Triangles ({s // s ∈ X} ⊕ {t // t ∈ D}) :=
    { P := P
      frame := by
        rintro (s | t)
        exacts [Q.frame s, Δ'.frame t]
      meet := by
        rintro (s | t) (s' | t') x h1 h2
        · exact Q.meet s s' x h1 h2
        · change x ∈ convexHull ℝ (Set.range (Q.P s) ∩ Set.range (Δ'.P t'))
          change x ∈ convexHull ℝ (Set.range (Δ'.P t')) at h2
          rw [hr] at h2 ⊢
          exact hmeet s s.2 t' t'.2 x h1 h2
        · change x ∈ convexHull ℝ (Set.range (Δ'.P t) ∩ Set.range (Q.P s'))
          change x ∈ convexHull ℝ (Set.range (Δ'.P t)) at h1
          rw [hr] at h1 ⊢
          rw [Set.inter_comm]
          exact hmeet s' s'.2 t t.2 x h2 h1
        · exact Δ'.meet t t' x h1 h2
      coh := hco }
  set A : Finset ({s // s ∈ X} ⊕ {t // t ∈ D}) := univ.image Sum.inl with hA
  set B : Finset ({s // s ∈ X} ⊕ {t // t ∈ D}) := univ.image Sum.inr with hB
  have hun : A ∪ B = univ := by
    refine eq_univ_of_forall ?_
    rintro (s | t)
    exacts [mem_union_left _ (mem_image_of_mem _ (mem_univ _)),
      mem_union_right _ (mem_image_of_mem _ (mem_univ _))]
  have dis : Disjoint A B := by
    rw [disjoint_left]
    intro x h h'
    obtain ⟨s, -, rfl⟩ := mem_image.1 h
    obtain ⟨t, -, h⟩ := mem_image.1 h'
    exact Sum.inr_ne_inl h
  have eA : (fun s : {s // s ∈ X} => P (.inl s)) = att X Q.P := rfl
  have eB : (fun t : {t // t ∈ D} => P (.inr t)) = att D Δ'.P := rfl
  have bA : bd P A = C := by rw [hA, bd_image, eA, bd_att, image_univ_att, hbX]
  have bB : bd P B = C.image Prod.swap := by rw [hB, bd_image, eB, bd_att, image_univ_att, hb]
  have uA : eul P A = 2 := by rw [hA, eul_image Sum.inl_injective, eA, eul_att, image_univ_att, heX]
  have uB : eul P B = 2 := by rw [hB, eul_image Sum.inr_injective, eB, eul_att, image_univ_att, he]
  have cA : Conn P A := conn_image (by rw [eA]; exact conn_att hcX)
  have cB : Conn P B := conn_image (by rw [eB]; exact conn_att hc)
  have hvv : verts P A ∩ verts P B = C.image Prod.fst := by
    refine subset_antisymm (fun v h => ?_) fun v h => ?_
    · obtain ⟨h1, h2⟩ := mem_inter.1 h
      rw [hA, verts_image, eA, verts_att, image_univ_att] at h1
      rw [hB, verts_image, eB, verts_att, image_univ_att, hvD] at h2
      exact hv v h1 h2
    · obtain ⟨⟨v, a⟩, h1, rfl⟩ := mem_image.1 h
      obtain ⟨b, hb'⟩ := hC.prev h1
      have h2 : (v, a) ∈ bd P A := bA ▸ h1
      have h3 : (v, b) ∈ bd P B := by rw [bB]; exact mem_image_swap.2 hb'
      exact mem_inter.2 ⟨fst_mem_verts (mem_bd.1 h2).1, fst_mem_verts (mem_bd.1 h3).1⟩
  have h0 : bd P univ = ∅ := by
    rw [← hun, bd_glue hco dis bA.ge bB, bA, sdiff_self]; rfl
  have hcn : Conn P univ := by
    -- a common edge joins the two discs
    refine ⟨cA.1.mono (subset_univ _), fun Z _ hZ hcl => ?_⟩
    obtain ⟨⟨a, b⟩, hab⟩ := hC.nonempty
    obtain ⟨i, hi, k, hk⟩ := mem_dirs.1 (mem_bd.1 (bA ▸ hab : (a, b) ∈ bd P A)).1
    have hba : (b, a) ∈ bd P B := by rw [bB]; exact mem_image_swap.2 hab
    obtain ⟨j, hj, l, hl⟩ := mem_dirs.1 (mem_bd.1 hba).1
    obtain ⟨a1, a2⟩ := Prod.ext_iff.1 hk
    obtain ⟨b1, b2⟩ := Prod.ext_iff.1 hl
    have hij : Adj P i j := ⟨k, l, Prod.ext (a1.trans b2.symm) (a2.trans b1.symm)⟩
    have hji : Adj P j i := ⟨l, k, Prod.ext (b1.trans a2.symm) (b2.trans a1.symm)⟩
    have half : ∀ {Y : Finset ({s // s ∈ X} ⊕ {t // t ∈ D})}, Conn P Y → (∃ x ∈ Y, x ∈ Z) → Y ⊆ Z := by
      rintro Y hY ⟨x, hx, hxZ⟩
      have := hY.2 (Z ∩ Y) inter_subset_right ⟨x, mem_inter.2 ⟨hxZ, hx⟩⟩ fun u hu w hw h =>
        mem_inter.2 ⟨hcl u (mem_inter.1 hu).1 w (mem_univ _) h, hw⟩
      exact fun y hy => (mem_inter.1 (this.symm ▸ hy : y ∈ Z ∩ Y)).1
    have both : A ⊆ Z ∧ B ⊆ Z := by
      obtain ⟨z, hz⟩ := hZ
      rcases mem_union.1 (hun.symm ▸ mem_univ z : z ∈ A ∪ B) with h | h
      · have h1 := half cA ⟨z, h, hz⟩
        exact ⟨h1, half cB ⟨j, hj, hcl i (h1 hi) j (mem_univ _) hij⟩⟩
      · have h1 := half cB ⟨z, h, hz⟩
        exact ⟨half cA ⟨i, hi, hcl j (h1 hj) i (mem_univ _) hji⟩, h1⟩
    exact subset_antisymm (subset_univ _) (hun ▸ union_subset both.1 both.2)
  have hsi : ∀ t u, Set.range (P t) = Set.range (P u) → t = u := by
    intro t u h
    by_contra htu
    have h1 := Q'.eq_pair_of_range_eq hcn htu h
    obtain ⟨s, hs⟩ := hcX.1
    obtain ⟨r, hrD⟩ := hcD.1
    have h2 : ∀ x : {s // s ∈ X} ⊕ {t // t ∈ D}, Set.range (P x) = Set.range (P t) := fun x => by
      have := mem_univ x
      rw [← h1, mem_insert, mem_singleton] at this
      rcases this with rfl | rfl
      exacts [rfl, h.symm]
    exact hne s hs r hrD (((h2 (.inl ⟨s, hs⟩)).trans (h2 (.inr ⟨r, hrD⟩)).symm).trans (hr r))
  have aA : area ℝ P A = area ℝ Q.P X := by
    ext x
    simp only [area, Set.mem_iUnion, exists_prop]
    constructor
    · rintro ⟨i, hi, h⟩
      obtain ⟨s, -, rfl⟩ := mem_image.1 hi
      exact ⟨s.1, s.2, h⟩
    · rintro ⟨s, hs, h⟩
      exact ⟨.inl ⟨s, hs⟩, mem_image_of_mem _ (mem_univ _), h⟩
  have aB : area ℝ P B = area ℝ Δ.P D := by
    ext x
    simp only [area, Set.mem_iUnion, exists_prop]
    constructor
    · rintro ⟨i, hi, h⟩
      obtain ⟨t, -, rfl⟩ := mem_image.1 hi
      exact ⟨t.1, t.2, by rw [← hr]; exact h⟩
    · rintro ⟨t, ht, h⟩
      exact ⟨.inr ⟨t, ht⟩, mem_image_of_mem _ (mem_univ _), by rw [← hr] at h; exact h⟩
  have hBA : B = univ \ A := by
    rw [← hun, union_sdiff_cancel_left dis]
  refine ⟨Q', ⟨hcn, h0, ?_, fun v => ?_, hsi⟩, ?_, ?_, fun s => rfl, fun t => hr t⟩
  · change eul P univ = 4
    rw [← hun, eul_glue hco dis bA.ge bB hC hvv, uA, uB]; norm_num
  · change FanOn P univ v
    rw [← hun]
    refine fanOn_glue bA.ge bB hvv Q'.injective (fanOn_image ?_) (fanOn_image ?_)
    · rw [eA]; exact fanOn_att (hfX v)
    · rw [eB]; exact fanOn_att (hf v)
  · change area ℝ P univ = _
    rw [← aA, ← aB, hBA, area_union_sdiff (subset_univ _)]
  · have := area_inter_sdiff (X := univ) (D := A) Q'.isTriangulated (fun t _ u _ => hsi t u)
      (subset_univ _) (by
        change verts P A ∩ verts P (univ \ A) ⊆ (bd P A).image Prod.fst
        rw [← hBA, hvv, bA])
    change area ℝ P A ∩ area ℝ P (univ \ A) ⊆ edgeUnion ℝ (bd P A) at this
    rwa [← hBA, aA, aB, bA] at this

/-- **Two discs with the same boundary form a sphere.** -/
theorem Triangles.exists_glue (Q : Triangles S) (Δ : Triangles T) {X : Finset S} {D : Finset T}
    {C : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))} (hC : IsLoop C) (hbX : bd Q.P X = C)
    (hcX : Conn Q.P X) (heX : eul Q.P X = 2) (hfX : ∀ v, FanOn Q.P X v)
    (hbD : bd Δ.P D = C ∨ bd Δ.P D = C.image Prod.swap) (hcD : Conn Δ.P D) (heD : eul Δ.P D = 2)
    (hfD : ∀ v, FanOn Δ.P D v)
    (hv : ∀ v ∈ verts Q.P X, v ∈ verts Δ.P D → v ∈ C.image Prod.fst)
    (hedge : ∀ a b, (a, b) ∈ dirs Q.P X → a ∈ C.image Prod.fst → b ∈ C.image Prod.fst → (a, b) ∈ C)
    (hmeet : ∀ s ∈ X, ∀ t ∈ D, ∀ x, x ∈ convexHull ℝ (Set.range (Q.P s)) →
      x ∈ convexHull ℝ (Set.range (Δ.P t)) → x ∈ convexHull ℝ (Set.range (Q.P s) ∩ Set.range (Δ.P t)))
    (hne : ∀ s ∈ X, ∀ t ∈ D, Set.range (Q.P s) ≠ Set.range (Δ.P t)) :
    ∃ Q' : Triangles ({s // s ∈ X} ⊕ {t // t ∈ D}), Q'.TriSphere ∧
      area ℝ Q'.P univ = area ℝ Q.P X ∪ area ℝ Δ.P D ∧
        area ℝ Q.P X ∩ area ℝ Δ.P D ⊆ edgeUnion ℝ C := by
  have e : ∀ {x y}, (x, y) ∈ dirs Δ.P D → x ∈ verts Δ.P D ∧ y ∈ verts Δ.P D := fun h => by
    obtain ⟨t, ht, k, hk⟩ := mem_dirs.1 h
    obtain ⟨h1, h2⟩ := Prod.ext_iff.1 hk
    exact ⟨mem_verts.2 ⟨t, ht, k, h1⟩, mem_verts.2 ⟨t, ht, k + 1, h2⟩⟩
  have hedge' : ∀ a b, (a, b) ∈ dirs Q.P X → (a, b) ∈ dirs Δ.P D ∨ (b, a) ∈ dirs Δ.P D → (a, b) ∈ C := by
    intro a b h h'
    obtain ⟨s, hs, k, hk⟩ := mem_dirs.1 h
    obtain ⟨h1, h2⟩ := Prod.ext_iff.1 hk
    have g : a ∈ verts Δ.P D ∧ b ∈ verts Δ.P D := h'.elim e fun h => (e h).symm
    exact hedge a b h (hv a (mem_verts.2 ⟨s, hs, k, h1⟩) g.1) (hv b (mem_verts.2 ⟨s, hs, k + 1, h2⟩) g.2)
  obtain ⟨Q', h1, h2, h3, -⟩ := Q.exists_glue_of_edge Δ hC hbX hcX heX hfX hbD hcD heD hfD hv hedge' hmeet hne
  exact ⟨Q', h1, h2, h3⟩

end QOU.MathlibExt.PL
