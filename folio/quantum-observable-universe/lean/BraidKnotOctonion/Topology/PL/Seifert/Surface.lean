/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.TriangleComplex
import BraidKnotOctonion.Topology.PL.ConnectedSum.DirectedEdges
import Mathlib.Data.Sym.Sym2
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

set_option autoImplicit false

/-!
# Seifert surfaces of a polygonal link

A **Seifert surface** of a link `L` in `ℝ³` is a finite oriented triangulated surface, embedded in `ℝ³`, whose oriented boundary
is `L` (`SeifertSurface L`). It is given by vertices with positions, and oriented triangles, such that

* two triangles meet only in the realization of their common vertices (`meets`),
* a directed edge belongs to at most one triangle (`coherent`), so each edge lies in one or two triangles, and two triangles at an edge
  have orientations that fit,
* the triangles at a vertex are joined to each other through edges at this vertex (`fan`): so a neighbourhood of a
  vertex is a disc or a half disc,
* the directed edges whose opposite is not used are the directed edges of `L` (`boundary`).

The **Euler characteristic** is vertices minus edges plus triangles (`euler`). `two_mul_euler`: twice the Euler characteristic
is `2 V - F - B`, for `V` vertices, `F` triangles and `B` boundary edges. A connected surface with `μ` boundary
components has genus `g` when `χ = 2 - 2 g - μ` (`HasGenus`), and the **Seifert genus** of a link is the
least genus of a connected Seifert surface of a link of the same type (`seifertGenus`; by convention `0` if there is no
such surface).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set Finset

/-- **A Seifert surface** of `L`: an embedded oriented triangulated surface with oriented boundary `L`. -/
structure SeifertSurface (L : PolygonalLink ℝ (Fin 3 → ℝ)) where
  /-- The vertices. -/
  V : Type
  /-- The triangles. -/
  T : Type
  [fV : Fintype V]
  [dV : DecidableEq V]
  [fT : Fintype T]
  /-- The positions of the vertices. -/
  pos : V → Fin 3 → ℝ
  /-- The vertices of a triangle, in the order of its orientation. -/
  tri : T → Fin 3 → V
  tri_injective : ∀ i, Function.Injective (tri i)
  /-- Two triangles meet only in their common face; each triangle is not degenerate. -/
  meets : ∀ i j, MeetsProperly pos (univ.image (tri i)) (univ.image (tri j))
  /-- A directed edge belongs to one triangle at most. -/
  coherent : Function.Injective fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1))
  /-- Each vertex belongs to a triangle. -/
  used : ∀ v, ∃ i k, tri i k = v
  /-- The triangles at a vertex form one fan. -/
  fan : ∀ v i j, (∃ k, tri i k = v) → (∃ k, tri j k = v) → Relation.ReflTransGen
    (fun i j => ∃ w, w ≠ v ∧ (∃ k, tri i k = v) ∧ (∃ k, tri i k = w) ∧ (∃ k, tri j k = v) ∧ ∃ k, tri j k = w) i j
  /-- The oriented boundary is the link. -/
  boundary : L.dedges = {e | ∃ i k, e = (pos (tri i k), pos (tri i (k + 1))) ∧
    ∀ j l, (tri j l, tri j (l + 1)) ≠ (tri i (k + 1), tri i k)}

namespace SeifertSurface

variable {L : PolygonalLink ℝ (Fin 3 → ℝ)} (S : SeifertSurface L)

attribute [instance] SeifertSurface.fV SeifertSurface.dV SeifertSurface.fT

/-- The directed edges of the triangles. -/
def dir : Finset (S.V × S.V) := univ.image fun x : S.T × Fin 3 => (S.tri x.1 x.2, S.tri x.1 (x.2 + 1))

/-- The edges. -/
def edges : Finset (Sym2 S.V) := S.dir.image fun e => s(e.1, e.2)

/-- The boundary edges: directed edges whose opposite is not used. -/
def bdry : Finset (S.V × S.V) := S.dir.filter fun e => e.swap ∉ S.dir

/-- **The Euler characteristic.** -/
def euler : ℤ := Fintype.card S.V - S.edges.card + Fintype.card S.T

/-- Connected: two triangles are joined by a chain of triangles with common vertices. -/
def Connected : Prop := Nonempty S.T ∧ ∀ i j, Relation.ReflTransGen (fun i j => ∃ k l, S.tri i k = S.tri j l) i j

/-- **A connected surface of genus `g`**: with `μ` boundary components, `χ = 2 - 2 g - μ`. -/
def HasGenus (g : ℕ) : Prop := S.Connected ∧ S.euler = 2 - 2 * g - L.k

lemma ne_of_mem_dir {e : S.V × S.V} (he : e ∈ S.dir) : e.1 ≠ e.2 := by
  obtain ⟨⟨i, k⟩, -, rfl⟩ := Finset.mem_image.1 he
  intro h
  have h1 : k = k + 1 := S.tri_injective i h
  clear he h
  revert k; decide

lemma card_dir : S.dir.card = 3 * Fintype.card S.T := by
  rw [dir, Finset.card_image_of_injective _ S.coherent, Finset.card_univ, Fintype.card_prod, Fintype.card_fin, mul_comm]

/-- Each edge has two sides, and the boundary edges have one. -/
lemma two_mul_card_edges : 2 * S.edges.card = 3 * Fintype.card S.T + S.bdry.card := by
  have h1 : S.dir.card = ∑ e ∈ S.edges, (S.dir.filter fun d => s(d.1, d.2) = e).card :=
    Finset.card_eq_sum_card_fiberwise fun d hd => Finset.mem_image_of_mem _ hd
  have h2 : S.bdry.card = ∑ e ∈ S.edges, (S.bdry.filter fun d => s(d.1, d.2) = e).card :=
    Finset.card_eq_sum_card_fiberwise fun d hd => Finset.mem_image_of_mem _ (Finset.mem_filter.1 hd).1
  rw [← card_dir, h1, h2, ← Finset.sum_add_distrib, ← smul_eq_mul, smul_eq_mul, mul_comm, ← smul_eq_mul, ← Finset.sum_const]
  refine Finset.sum_congr rfl fun e he => ?_
  obtain ⟨⟨a, b⟩, hd, rfl⟩ := Finset.mem_image.1 he
  have hab : a ≠ b := S.ne_of_mem_dir hd
  have hs : (a, b) ≠ (b, a) := fun h => hab (congrArg Prod.fst h)
  by_cases hba : (b, a) ∈ S.dir
  · have e1 : (S.dir.filter fun d => s(d.1, d.2) = s(a, b)) = {(a, b), (b, a)} := by
      ext ⟨c, d⟩
      simp only [Finset.mem_filter, Sym2.eq_iff, Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq]
      constructor
      · exact fun h => h.2
      · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
        exacts [⟨hd, Or.inl ⟨rfl, rfl⟩⟩, ⟨hba, Or.inr ⟨rfl, rfl⟩⟩]
    have e2 : (S.bdry.filter fun d => s(d.1, d.2) = s(a, b)) = ∅ := by
      refine Finset.filter_eq_empty_iff.2 ?_
      rintro ⟨c, d⟩ h h'
      obtain ⟨-, h⟩ := Finset.mem_filter.1 h
      rcases Sym2.eq_iff.1 h' with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      exacts [h hba, h hd]
    rw [e1, e2, Finset.card_pair hs, Finset.card_empty]
  · have e1 : (S.dir.filter fun d => s(d.1, d.2) = s(a, b)) = {(a, b)} := by
      ext ⟨c, d⟩
      simp only [Finset.mem_filter, Sym2.eq_iff, Finset.mem_singleton, Prod.mk.injEq]
      constructor
      · rintro ⟨h, h' | ⟨rfl, rfl⟩⟩
        exacts [h', (hba h).elim]
      · rintro ⟨rfl, rfl⟩
        exact ⟨hd, Or.inl ⟨rfl, rfl⟩⟩
    have e2 : (S.bdry.filter fun d => s(d.1, d.2) = s(a, b)) = {(a, b)} := by
      ext ⟨c, d⟩
      simp only [Finset.mem_filter, bdry, Prod.swap_prod_mk, Sym2.eq_iff, Finset.mem_singleton, Prod.mk.injEq]
      constructor
      · rintro ⟨⟨h, -⟩, h' | ⟨rfl, rfl⟩⟩
        exacts [h', (hba h).elim]
      · rintro ⟨rfl, rfl⟩
        exact ⟨⟨hd, hba⟩, Or.inl ⟨rfl, rfl⟩⟩
    rw [e1, e2, Finset.card_singleton]

/-- **Twice the Euler characteristic**: `2 V - F - B`. -/
theorem two_mul_euler : 2 * S.euler = 2 * Fintype.card S.V - Fintype.card S.T - S.bdry.card := by
  have h : (2 * S.edges.card : ℤ) = 3 * Fintype.card S.T + S.bdry.card := by exact_mod_cast S.two_mul_card_edges
  unfold euler; linarith

end SeifertSurface

/-- **The Seifert genus** of a link: the least genus of a connected Seifert surface of a link of the same type. -/
noncomputable def seifertGenus (L : PolygonalLink ℝ (Fin 3 → ℝ)) : ℕ :=
  sInf {g | ∃ (L' : PolygonalLink ℝ (Fin 3 → ℝ)) (S : SeifertSurface L'), DeltaEquiv L L' ∧ S.HasGenus g}

/-- It depends on the type only. -/
theorem seifertGenus_congr {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} (h : DeltaEquiv L L') :
    seifertGenus L = seifertGenus L' := by
  unfold seifertGenus
  congr 1
  ext g
  constructor
  · rintro ⟨M, S, h1, h2⟩; exact ⟨M, S, (h.symm _ _).trans _ _ _ h1, h2⟩
  · rintro ⟨M, S, h1, h2⟩; exact ⟨M, S, h.trans _ _ _ h1, h2⟩

theorem seifertGenus_le {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} (h : DeltaEquiv L L') (S : SeifertSurface L') {g : ℕ}
    (hS : S.HasGenus g) : seifertGenus L ≤ g := Nat.sInf_le ⟨L', S, h, hS⟩

end QOU.MathlibExt.PL
