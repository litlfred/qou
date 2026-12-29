/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.PlaneHalves

set_option autoImplicit false

/-!
# The section of a closed surface by a plane

`Q` is a closed triangulated surface in `ℝ³`, each triangle of which lies on one side of the plane
`φ = c` (`ClosedCrossing`; `Seifert/PlaneRegion.exists_mesh` gives such a subdivision together with a
triangulated disc `Δ` in the plane that contains the section).

* `ClosedCrossing.level`: the boundary edges of the lower half lie in the plane.
* `ClosedCrossing.out`, `inn`, `next`: these edges form disjoint loops.
* `ClosedCrossing.exists_innermost`: **if the plane meets the surface, one of the loops bounds a disc in the
  plane that meets no other loop.**

An innermost loop exists because any two of the discs bounded by the loops are disjoint or nested
(`Triangles.exists_nested`): take the disc with the fewest triangles.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling

variable {S T : Type} [Fintype S] [DecidableEq S] [Fintype T] [DecidableEq T]

/-- **A closed surface in general position to a plane.** -/
structure ClosedCrossing (Q : Triangles S) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) : Prop where
  closed : bd Q.P univ = ∅
  side : ∀ s, (∀ k, φ (Q.P s k) ≤ c) ∨ ∀ k, c ≤ φ (Q.P s k)
  two : ∀ {v}, φ v = c → ∀ w : Fin 3 → Fin 3 → ℝ, (∀ i, Q.Nb φ c v (w i)) → ∃ i j, i ≠ j ∧ w i = w j

namespace ClosedCrossing

variable {Q : Triangles S} {Δ : Triangles T} {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ}

/-- The edges between the two halves. -/
noncomputable def edges (Q : Triangles S) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) :
    Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ)) := bd Q.P (Q.low φ c)

/-- **The edges between the two halves lie in the plane.** -/
theorem level (H : ClosedCrossing Q φ c) {a b : Fin 3 → ℝ} (h : (a, b) ∈ edges Q φ c) :
    φ a = c ∧ φ b = c := by
  obtain ⟨h1, h2⟩ := mem_bd.1 h
  obtain ⟨s, hs, k, hk⟩ := mem_dirs.1 h1
  obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hk
  have hs' := Triangles.mem_low.1 hs
  have h3 : (Q.P s (k + 1), Q.P s k) ∈ dirs Q.P univ := by
    by_contra h4
    have : (Q.P s k, Q.P s (k + 1)) ∈ bd Q.P univ :=
      mem_bd.2 ⟨mem_dirs.2 ⟨s, mem_univ _, k, rfl⟩, h4⟩
    rw [H.closed] at this
    exact notMem_empty _ this
  obtain ⟨u, -, l, hl⟩ := mem_dirs.1 h3
  obtain ⟨e1, e2⟩ := Prod.ext_iff.1 hl
  have hu : ¬ ∀ k, φ (Q.P u k) ≤ c := fun h5 =>
    h2 (mem_dirs.2 ⟨u, Triangles.mem_low.2 h5, l, hl⟩)
  have hu' := (H.side u).resolve_left hu
  have g1 := hu' l
  have g2 := hu' (l + 1)
  rw [show Q.P u l = Q.P s (k + 1) from e1] at g1
  rw [show Q.P u (l + 1) = Q.P s k from e2] at g2
  exact ⟨le_antisymm (hs' _) g2, le_antisymm (hs' _) g1⟩

lemma nb_of_dirs (H : ClosedCrossing Q φ c) {a b : Fin 3 → ℝ} (h : (a, b) ∈ edges Q φ c) :
    Q.Nb φ c a b ∧ Q.Nb φ c b a := by
  obtain ⟨ha, hb⟩ := H.level h
  obtain ⟨s, hs, k, hk⟩ := mem_dirs.1 (mem_bd.1 h).1
  obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hk
  have hne : Q.P s k ≠ Q.P s (k + 1) := fun h =>
    absurd (Q.injective s h) ((by decide : ∀ k : Fin 3, k ≠ k + 1) k)
  exact ⟨⟨hne.symm, hb, s, ⟨_, rfl⟩, ⟨_, rfl⟩⟩, ⟨hne, ha, s, ⟨_, rfl⟩, ⟨_, rfl⟩⟩⟩

lemma asymm {a b : Fin 3 → ℝ} (h : (a, b) ∈ edges Q φ c) : (b, a) ∉ edges Q φ c :=
  fun h' => (mem_bd.1 h).2 (mem_bd.1 h').1

omit [DecidableEq S] in
/-- After an edge comes another. -/
theorem next {a b : Fin 3 → ℝ} (h : (a, b) ∈ edges Q φ c) :
    ∃ d, (b, d) ∈ edges Q φ c := by
  have h1 : 0 < ((edges Q φ c).filter fun e => e.2 = b).card := card_pos.2 ⟨_, mem_filter.2 ⟨h, rfl⟩⟩
  rw [edges, ← card_out_eq_card_in Q.coh] at h1
  obtain ⟨⟨x, d⟩, hc⟩ := card_pos.1 h1
  obtain ⟨h2, h3⟩ := mem_filter.1 hc
  exact ⟨d, by rw [← show x = b from h3]; exact h2⟩

omit [DecidableEq S] in
/-- Three neighbours in the plane: two of them are equal. -/
lemma three (H : ClosedCrossing Q φ c) {v x y z : Fin 3 → ℝ} (hv : φ v = c) (hx : Q.Nb φ c v x)
    (hy : Q.Nb φ c v y) (hz : Q.Nb φ c v z) : x = y ∨ x = z ∨ y = z := by
  obtain ⟨i, j, hij, h⟩ := H.two hv ![x, y, z] fun i => by fin_cases i <;> assumption
  fin_cases i <;> fin_cases j <;> simp at hij h <;> tauto

theorem out (H : ClosedCrossing Q φ c) {a b d : Fin 3 → ℝ} (h : (a, b) ∈ edges Q φ c)
    (h' : (a, d) ∈ edges Q φ c) : b = d := by
  obtain ⟨x, hx⟩ := exists_prev Q.coh h
  rcases H.three (H.level h).1 (H.nb_of_dirs h).1 (H.nb_of_dirs h').1 (H.nb_of_dirs hx).2 with
    e | rfl | rfl
  · exact e
  · exact absurd hx (asymm h)
  · exact absurd hx (asymm h')

theorem inn (H : ClosedCrossing Q φ c) {a b d : Fin 3 → ℝ} (h : (a, d) ∈ edges Q φ c)
    (h' : (b, d) ∈ edges Q φ c) : a = b := by
  obtain ⟨x, hx⟩ := next h
  rcases H.three (H.level h).2 (H.nb_of_dirs h).2 (H.nb_of_dirs h').2 (H.nb_of_dirs hx).1 with
    e | rfl | rfl
  · exact e
  · exact absurd hx (asymm h)
  · exact absurd hx (asymm h')

/-- **An innermost loop.** Let `Δ` be a triangulated disc in the plane that contains the edges between
the two halves. If there are such edges, then some loop of them bounds a disc of triangles of `Δ` whose
vertices are on no other edge. -/
theorem exists_innermost (H : ClosedCrossing Q φ c) (M : Mesh Q Δ φ c)
    (hne : (edges Q φ c).Nonempty) :
    ∃ C ⊆ edges Q φ c, ∃ D : Finset T, IsLoop C ∧
      (bd Δ.P D = C ∨ bd Δ.P D = C.image Prod.swap) ∧ Conn Δ.P D ∧ eul Δ.P D = 2 ∧
        ∀ v ∈ verts Δ.P D, v ∈ (edges Q φ c).image Prod.fst → v ∈ C.image Prod.fst := by
  let ι := {C : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ)) // C ⊆ edges Q φ c ∧ IsLoop C}
  obtain ⟨D, hD, hn⟩ := Triangles.exists_nested Δ M.conn M.loop M.euler (ι := ι) (fun i => i.1)
    (fun i => i.2.2) (fun i e he => by
      obtain ⟨a, b⟩ := e
      obtain ⟨h1, h2⟩ := H.level (i.2.1 he)
      exact (M.edge a b (PlaneCrossing.dirs_mono (subset_univ _) (mem_bd.1 (i.2.1 he)).1) h1 h2).1)
    (fun i a b h h' => asymm (i.2.1 h) (i.2.1 h')) (fun i j hij => by
      rw [disjoint_left]
      exact fun v hv hv' => hij (Subtype.ext
        (i.2.2.eq_of_common H.out j.2.2 i.2.1 j.2.1 hv hv')))
  obtain ⟨x, hx⟩ := hne
  obtain ⟨C₀, hC₀, -, hl⟩ := exists_loop H.out H.inn next hx
  haveI : Nonempty ι := ⟨⟨C₀, hC₀, hl⟩⟩
  obtain ⟨i, hi⟩ : ∃ i, ∀ j, (D i).card ≤ (D j).card := by
    obtain ⟨n, ⟨i, rfl⟩, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := ℕ))
      (Set.range fun i => (D i).card) (Set.range_nonempty _)
    exact ⟨i, fun j => not_lt.1 (hmin _ ⟨j, rfl⟩)⟩
  refine ⟨i.1, i.2.1, D i, i.2.2, (hD i).1, (hD i).2.1, (hD i).2.2, fun v hv hv' => ?_⟩
  obtain ⟨⟨v, w⟩, he, rfl⟩ := mem_image.1 hv'
  obtain ⟨C, hC, hvC, hCl⟩ := exists_loop H.out H.inn next he
  let j : ι := ⟨C, hC, hCl⟩
  by_cases hij : i = j
  · rw [hij]; exact mem_image.2 ⟨_, hvC, rfl⟩
  have hvj : v ∈ (j.1).image Prod.fst := mem_image.2 ⟨_, hvC, rfl⟩
  have hvD : v ∈ verts Δ.P (D j) := by
    rcases (hD j).1 with h | h
    · exact fst_mem_verts (mem_bd.1 (h ▸ hvC : (v, w) ∈ bd Δ.P (D j))).1
    · have : (w, v) ∈ bd Δ.P (D j) := h ▸ mem_image.2 ⟨_, hvC, rfl⟩
      exact snd_mem_verts (mem_bd.1 this).1
  rcases hn i j hij v hv hvD with ⟨h, -⟩ | ⟨-, h⟩
  · exact absurd h (not_lt.2 (hi j))
  · exact absurd hvj (disjoint_left.1 h hv)

end ClosedCrossing

end QOU.MathlibExt.PL
