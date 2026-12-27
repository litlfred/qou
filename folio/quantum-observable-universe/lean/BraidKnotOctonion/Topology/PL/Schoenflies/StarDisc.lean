/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.Sync
import BraidKnotOctonion.Topology.PL.Schoenflies.CutSphere

set_option autoImplicit false

/-!
# The star of a vertex of a triangulated sphere is a disc

`Triangles.TriSphere.star` : the triangles at a vertex `v` of a triangulated sphere form a triangulated disc, and the boundary of
this disc consists of the edges opposite to `v`.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling

variable {S : Type} [Fintype S] [DecidableEq S] {Q : Triangles S} {v : Fin 3 → ℝ}

/-- The triangles at a vertex. -/
noncomputable def Triangles.starAt (Q : Triangles S) (v : Fin 3 → ℝ) : Finset S := univ.filter fun t => ∃ k, Q.P t k = v

omit [DecidableEq S] in
lemma Triangles.mem_starAt {t : S} : t ∈ Q.starAt v ↔ ∃ k, Q.P t k = v := by simp [Triangles.starAt]

omit [DecidableEq S] in
lemma Triangles.exists_is_star {t : S} (h : t ∈ Q.starAt v) : ∃ a b, Is Q.P t v a b := exists_is_at (Triangles.mem_starAt.1 h)

omit [Fintype S] [DecidableEq S] in
lemma Triangles.is_unique {t u : S} {a b c d : Fin 3 → ℝ} (h : Is Q.P t a b c) (h' : Is Q.P u a b d) : t = u ∧ c = d := by
  obtain ⟨k, rfl, rfl, rfl⟩ := h
  obtain ⟨l, h1, h2, rfl⟩ := h'
  obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 (@Q.coh (t, k) (u, l) (Prod.ext h1.symm h2.symm))
  exact ⟨rfl, rfl⟩

omit [Fintype S] [DecidableEq S] in
lemma Triangles.ne_of_is {t : S} {a b c : Fin 3 → ℝ} (h : Is Q.P t a b c) : a ≠ b ∧ b ≠ c ∧ c ≠ a := by
  obtain ⟨k, rfl, rfl, rfl⟩ := h
  refine ⟨fun h => absurd (Q.injective t h) ?_, fun h => absurd (Q.injective t h) ?_, fun h => absurd (Q.injective t h) ?_⟩ <;>
    (clear h; revert k; decide)

/-- Each edge of a closed surface is used in both directions. -/
lemma Triangles.TriSphere.opp (hQ : Q.TriSphere) {a b : Fin 3 → ℝ} (h : (a, b) ∈ dirs Q.P univ) : (b, a) ∈ dirs Q.P univ := by
  by_contra hn
  have : (a, b) ∈ bd Q.P univ := mem_bd.2 ⟨h, hn⟩
  rw [hQ.closed] at this; exact absurd this (notMem_empty _)

/-- The boundary of the star. -/
lemma Triangles.TriSphere.mem_bd_star (hQ : Q.TriSphere) {a b : Fin 3 → ℝ} :
    (a, b) ∈ bd Q.P (Q.starAt v) ↔ ∃ t, Is Q.P t v a b := by
  constructor
  · intro h
    obtain ⟨h1, h2⟩ := mem_bd.1 h
    obtain ⟨t, ht, c, hc⟩ := exists_is h1
    obtain ⟨k, hk⟩ := Triangles.mem_starAt.1 ht
    have hv : v = a ∨ v = b ∨ v = c := by
      have : v ∈ Set.range (Q.P t) := ⟨k, hk⟩
      rw [hc.range_eq] at this; simpa using this
    have key : v = a ∨ v = b → False := fun hv => by
      obtain ⟨u, -, d, hd⟩ := exists_is (hQ.opp (hc.edge (mem_univ t)))
      refine h2 (hd.edge (Triangles.mem_starAt.2 ?_))
      obtain ⟨l, l1, l2, -⟩ := hd
      rcases hv with rfl | rfl
      exacts [⟨_, l2⟩, ⟨_, l1⟩]
    rcases hv with h | h | rfl
    · exact (key (.inl h)).elim
    · exact (key (.inr h)).elim
    · exact ⟨t, hc.rot.rot⟩
  · rintro ⟨t, ht⟩
    have hts : t ∈ Q.starAt v := by obtain ⟨k, h, -⟩ := ht; exact Triangles.mem_starAt.2 ⟨k, h⟩
    refine mem_bd.2 ⟨ht.rot.edge hts, fun h => ?_⟩
    obtain ⟨u, hu, c, hc⟩ := exists_is h
    obtain ⟨k, hk⟩ := Triangles.mem_starAt.1 hu
    have hd := Triangles.ne_of_is ht
    have hv : v = c := by
      have : v ∈ Set.range (Q.P u) := ⟨k, hk⟩
      rw [hc.range_eq] at this
      rcases this with h | h | h
      exacts [absurd h.symm hd.2.2, absurd h hd.1, h]
    subst hv
    have htu : t = u := hQ.simple t u (by
      rw [ht.range_eq, hc.range_eq]; ext z; simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; tauto)
    subst htu
    obtain ⟨k, h1, h2, h3⟩ := ht
    obtain ⟨l, l1, l2, l3⟩ := hc.rot.rot
    have : k = l := Q.injective t (h1.trans l1.symm)
    subst this
    exact hd.2.1 (h2.symm.trans l2)

omit [Fintype S] in
/-- Triangles at `v` that share another vertex have consecutive opposite edges. -/
lemma Triangles.consecutive {t u : S} {a b c d : Fin 3 → ℝ} (h : Is Q.P t v a b) (h' : Is Q.P u v c d) {w : Fin 3 → ℝ} (hw : w ≠ v)
    (h1 : ∃ k, Q.P t k = w) (h2 : ∃ k, Q.P u k = w) : (c = a ∧ d = b) ∨ c = b ∨ d = a := by
  have e1 : w ∈ Set.range (Q.P t) := h1
  have e2 : w ∈ Set.range (Q.P u) := h2
  rw [h.range_eq] at e1
  rw [h'.range_eq] at e2
  rcases e1 with e1 | e1 | e1
  · exact absurd e1 hw
  · rcases e2 with e2 | e2 | e2
    · exact absurd e2 hw
    · have : c = a := e2.symm.trans e1
      subst this
      exact Or.inl ⟨rfl, (Triangles.is_unique h h').2.symm⟩
    · exact Or.inr (Or.inr (Eq.trans (Eq.symm e2) e1))
  · rcases e2 with e2 | e2 | e2
    · exact absurd e2 hw
    · exact Or.inr (Or.inl (Eq.trans (Eq.symm e2) e1))
    · have : d = b := (Eq.trans (Eq.symm e2) e1)
      subst this
      exact Or.inl ⟨(Triangles.is_unique h.rot.rot h'.rot.rot).2.symm, rfl⟩

/-- **The star of a vertex is a disc.** -/
theorem Triangles.TriSphere.star (hQ : Q.TriSphere) (hv : ∃ t k, Q.P t k = v) :
    Conn Q.P (Q.starAt v) ∧ (bd Q.P (Q.starAt v)).Nonempty ∧ eul Q.P (Q.starAt v) = 2 ∧ (∀ w, FanOn Q.P (Q.starAt v) w) ∧
      IsLoop (bd Q.P (Q.starAt v)) := by
  set C := bd Q.P (Q.starAt v) with hC
  have mem : ∀ {a b}, (a, b) ∈ C ↔ ∃ t, Is Q.P t v a b := hQ.mem_bd_star
  have out : ∀ {a b c}, (a, b) ∈ C → (a, c) ∈ C → b = c := fun h h' => by
    obtain ⟨t, h⟩ := mem.1 h
    obtain ⟨u, h'⟩ := mem.1 h'
    exact (Triangles.is_unique h h').2
  have inn : ∀ {a b c}, (a, c) ∈ C → (b, c) ∈ C → a = b := fun h h' => by
    obtain ⟨t, h⟩ := mem.1 h
    obtain ⟨u, h'⟩ := mem.1 h'
    exact (Triangles.is_unique h.rot.rot h'.rot.rot).2
  have next : ∀ {a b}, (a, b) ∈ C → ∃ c, (b, c) ∈ C := fun h => by
    obtain ⟨t, h⟩ := mem.1 h
    obtain ⟨u, -, c, hu⟩ := exists_is (hQ.opp (h.rot.rot.edge (mem_univ t)))
    exact ⟨c, mem.2 ⟨u, hu⟩⟩
  obtain ⟨t₀, k₀, h0⟩ := hv
  obtain ⟨a₀, b₀, h1⟩ := Triangles.exists_is_star (Q := Q) (v := v) (Triangles.mem_starAt.2 ⟨k₀, h0⟩)
  obtain ⟨C₀, hCC, hmem, hloop⟩ := exists_loop out inn next (mem.2 ⟨t₀, h1⟩)
  have all : ∀ t a b, Is Q.P t v a b → (a, b) ∈ C₀ := by
    have := hQ.fan v (univ.filter fun t => ∃ k, Q.P t k = v ∧ (Q.P t (k + 1), Q.P t (k + 2)) ∈ C₀) (subset_univ _)
      ⟨t₀, mem_filter.2 ⟨mem_univ _, by obtain ⟨k, h2, h3, h4⟩ := h1; exact ⟨k, h2, by rw [h3, h4]; exact hmem⟩⟩, k₀, h0⟩ (by
        rintro i hi j - ⟨w, hw, -, h2, h3, h4⟩
        obtain ⟨-, k, h5, h6⟩ := mem_filter.1 hi
        have h5 : Is Q.P i v _ _ := ⟨k, h5, rfl, rfl⟩
        obtain ⟨c, d, h7⟩ := exists_is_at h3
        refine mem_filter.2 ⟨mem_univ _, ?_⟩
        suffices h8 : (c, d) ∈ C₀ by obtain ⟨k, h2, h3, h4⟩ := h7; exact ⟨k, h2, by rw [h3, h4]; exact h8⟩
        rcases Triangles.consecutive h5 h7 hw h2 h4 with ⟨rfl, rfl⟩ | rfl | rfl
        · exact h6
        · obtain ⟨e, he⟩ := hloop.next h6
          rwa [← out (hCC he) (mem.2 ⟨j, h7⟩)]
        · obtain ⟨e, he⟩ := hloop.prev h6
          rwa [← inn (hCC he) (mem.2 ⟨j, h7⟩)])
    intro t a b h
    obtain ⟨k, hk, -⟩ := id h
    obtain ⟨-, m, m1, h''⟩ := mem_filter.1 (this t (mem_univ _) ⟨k, hk⟩)
    obtain ⟨l, l1, l2, l3⟩ := h
    obtain rfl : l = m := Q.injective t (l1.trans m1.symm)
    rw [← l2, ← l3]; exact h''
  have hCe : C₀ = C := hCC.antisymm fun e he => by
    obtain ⟨t, h⟩ := (mem (a := e.1) (b := e.2)).1 he
    exact all t _ _ h
  rw [hCe] at hloop
  obtain ⟨X, hX1, hX2, hX3, -⟩ := exists_sides Q hQ.conn hQ.closed hQ.euler hloop
    (fun e he => by
      obtain ⟨t, -, k, h⟩ := mem_dirs.1 (mem_bd.1 he).1
      exact mem_dirs.2 ⟨t, mem_univ _, k, h⟩) fun a b h h' => (mem_bd.1 h).2 (mem_bd.1 h').1
  have hsub : Q.starAt v ⊆ X := fun t ht => by
    obtain ⟨a, b, h⟩ := Triangles.exists_is_star ht
    have : (a, b) ∈ bd Q.P X := by rw [hX1]; exact mem.2 ⟨t, h⟩
    obtain ⟨u, hu, c, h'⟩ := exists_is (mem_bd.1 this).1
    rwa [(Triangles.is_unique h.rot h').1]
  have hXe : Q.starAt v = X := hX2.2 _ hsub ⟨t₀, Triangles.mem_starAt.2 ⟨k₀, h0⟩⟩ fun u hu w hw h => by
    by_contra hn
    obtain ⟨a, b, c, x, h2, h3⟩ := adj_iff.1 h
    have : (a, b) ∈ bd Q.P (Q.starAt v) := mem_bd.2 ⟨h2.edge hu, fun h4 => by
      obtain ⟨z, hz, y, h5⟩ := exists_is h4
      exact hn (by rwa [(Triangles.is_unique h3 h5).1])⟩
    rw [← hC, ← hX1] at this
    exact (mem_bd.1 this).2 (h3.edge hw)
  rw [← hXe] at hX2 hX3
  exact ⟨hX2, hloop.nonempty, hX3, fun w => (hQ.fan w).sub Q.injective Q.coh (subset_univ _) fun a a' h h' => out h h', hloop⟩

end QOU.MathlibExt.PL
