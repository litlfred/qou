import Mathlib.Data.Finset.Powerset
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.Group.Action.Defs
import Mathlib.Algebra.Ring.Nat

/-!
# Diagonal entries and traces of the combinatorial Hodge Laplacians

A finite simplicial complex is recorded combinatorially, with no matrices: a finite vertex set
`V`, edges `E` as `2`-element `Finset`s, triangles `F` as `3`-element `Finset`s and filled
tetrahedra `T` as `4`-element `Finset`s, each closed under taking faces. The `2`-dimensional
("hollow") complex is the case `T = ∅`.

## Why the diagonal entries are counts

With unit weights the coboundary `δ_i` has entries `[σ : τ] ∈ {-1, 0, 1}`, and
`Δ_i = δ_{i-1} δ_{i-1}^* + δ_i^* δ_i` (Eckmann 1944; Horak–Jost 2013, *Spectra of combinatorial
Laplace operators on simplicial complexes*, Adv. Math. 244). The diagonal entry at an
`i`-simplex `σ` is therefore
`Σ_{τ ⊂ σ, dim τ = i-1} [σ : τ]² + Σ_{ρ ⊃ σ, dim ρ = i+1} [ρ : σ]²`,
and every non-zero incidence coefficient is `±1`, so each square is `1`. The diagonal entry is
the number of `(i-1)`-faces of `σ` plus the number of `(i+1)`-simplices containing `σ`. The
signs cancel out of the diagonal, so they are not formalised: the definitions below are these
counts directly.

* `hodgeDiag0 v = deg v` (a vertex has no `(-1)`-faces: unreduced cochains),
* `hodgeDiag1 e = 2 + #{triangles ⊇ e}`,
* `hodgeDiag2 t = 3 + #{tetrahedra ⊇ t}` (and `= 3` on the hollow complex).

## Results (double counting)

* `trace_hodge0`: `Σ_v deg v = 2E`.
* `sum_edge_cofaces`: `Σ_e #{t ⊇ e} = 3F`; `trace_hodge1`: `Tr Δ₁ = 2E + 3F`.
* `sum_tri_cofaces`: `Σ_t #{s ⊇ t} = 4N`; `trace_hodge2`: `Tr Δ₂ = 3F + 4N`
  (`N = #T`, the `N_α` filled tetrahedra); `trace_hodge2_hollow`: `Tr Δ₂ = 3F` when `T = ∅`.

Everything is a statement in `ℕ`; there is no division, no `Real` and no `Matrix`.
-/

namespace QOU.FluidDynamics.SimplicialHodgeDiagonal

open Finset

/-- A finite simplicial complex of dimension at most `3`, recorded by its simplices as
`Finset`s, closed under faces. -/
structure SimplicialComplex3 (α : Type*) [DecidableEq α] where
  V : Finset α
  E : Finset (Finset α)
  F : Finset (Finset α)
  T : Finset (Finset α)
  edge_card : ∀ e ∈ E, e.card = 2
  edge_sub : ∀ e ∈ E, e ⊆ V
  tri_card : ∀ t ∈ F, t.card = 3
  tri_faces : ∀ t ∈ F, ∀ e ⊆ t, e.card = 2 → e ∈ E
  tet_card : ∀ s ∈ T, s.card = 4
  tet_faces : ∀ s ∈ T, ∀ t ⊆ s, t.card = 3 → t ∈ F

variable {α : Type*} [DecidableEq α] (K : SimplicialComplex3 α)

/-- Degree of a vertex: the number of edges containing it. -/
def deg (v : α) : ℕ := (K.E.filter (fun e => v ∈ e)).card

/-- Number of triangles containing an edge. -/
def edgeCofaces (e : Finset α) : ℕ := (K.F.filter (fun t => e ⊆ t)).card

/-- Number of filled tetrahedra containing a triangle. -/
def triCofaces (t : Finset α) : ℕ := (K.T.filter (fun s => t ⊆ s)).card

/-- Diagonal of `Δ₀` at a vertex: the sum of squared `±1` incidences, `deg v`. -/
def hodgeDiag0 (v : α) : ℕ := deg K v

/-- Diagonal of `Δ₁` at an edge: its boundary vertices plus its triangle cofaces. -/
def hodgeDiag1 (e : Finset α) : ℕ := e.card + edgeCofaces K e

/-- Diagonal of `Δ₂` at a triangle: its boundary edges plus its tetrahedron cofaces. -/
def hodgeDiag2 (t : Finset α) : ℕ := t.card + triCofaces K t

/-- Members of a face-closed family of `k`-sets lying inside `s` are exactly the
`k`-subsets of `s`. -/
theorem filter_subset_eq_powersetCard {A : Finset (Finset α)} {k : ℕ}
    (hcard : ∀ u ∈ A, u.card = k) {s : Finset α}
    (hclosed : ∀ u ⊆ s, u.card = k → u ∈ A) :
    A.filter (fun u => u ⊆ s) = s.powersetCard k := by
  ext u
  simp only [mem_filter, mem_powersetCard]
  exact ⟨fun h => ⟨h.2, hcard u h.1⟩, fun h => ⟨hclosed u h.1 h.2, h.1⟩⟩

/-- Double counting of an incidence relation: count the pairs `(a, b)` with `r a b` by rows or
by columns. -/
theorem double_count {β γ : Type*} (s : Finset β) (t : Finset γ) (r : β → γ → Prop)
    [∀ a b, Decidable (r a b)] :
    ∑ a ∈ s, (t.filter (fun b => r a b)).card = ∑ b ∈ t, (s.filter (fun a => r a b)).card := by
  simp only [card_filter]
  exact sum_comm

/-- `Tr Δ₀ = 2E`: each edge contains two vertices. -/
theorem trace_hodge0 : ∑ v ∈ K.V, hodgeDiag0 K v = 2 * K.E.card := by
  have h := double_count K.V K.E (fun v e => v ∈ e)
  have h2 : ∀ e ∈ K.E, (K.V.filter (fun v => v ∈ e)).card = 2 := by
    intro e he
    rw [filter_mem_eq_inter, inter_eq_right.mpr (K.edge_sub e he), K.edge_card e he]
  unfold hodgeDiag0 deg
  rw [h, sum_congr rfl h2, sum_const, smul_eq_mul, mul_comm]

/-- `Σ_e #{t ⊇ e} = 3F`: each triangle has three edges. -/
theorem sum_edge_cofaces : ∑ e ∈ K.E, edgeCofaces K e = 3 * K.F.card := by
  have h := double_count K.E K.F (fun e t => e ⊆ t)
  have h2 : ∀ t ∈ K.F, (K.E.filter (fun e => e ⊆ t)).card = 3 := by
    intro t ht
    rw [filter_subset_eq_powersetCard K.edge_card (K.tri_faces t ht), card_powersetCard,
      K.tri_card t ht]
    rfl
  unfold edgeCofaces
  rw [h, sum_congr rfl h2, sum_const, smul_eq_mul, mul_comm]

/-- `Tr Δ₁ = 2E + 3F`. -/
theorem trace_hodge1 : ∑ e ∈ K.E, hodgeDiag1 K e = 2 * K.E.card + 3 * K.F.card := by
  unfold hodgeDiag1
  rw [sum_add_distrib, sum_edge_cofaces, sum_congr rfl K.edge_card, sum_const, smul_eq_mul,
    mul_comm]

/-- `Σ_t #{s ⊇ t} = 4N`: each filled tetrahedron has four triangular faces. -/
theorem sum_tri_cofaces : ∑ t ∈ K.F, triCofaces K t = 4 * K.T.card := by
  have h := double_count K.F K.T (fun t s => t ⊆ s)
  have h2 : ∀ s ∈ K.T, (K.F.filter (fun t => t ⊆ s)).card = 4 := by
    intro s hs
    rw [filter_subset_eq_powersetCard K.tri_card (K.tet_faces s hs), card_powersetCard,
      K.tet_card s hs]
    rfl
  unfold triCofaces
  rw [h, sum_congr rfl h2, sum_const, smul_eq_mul, mul_comm]

/-- `Tr Δ₂ = 3F + 4N_α`, with `N_α = #T` filled tetrahedra. -/
theorem trace_hodge2 : ∑ t ∈ K.F, hodgeDiag2 K t = 3 * K.F.card + 4 * K.T.card := by
  unfold hodgeDiag2
  rw [sum_add_distrib, sum_tri_cofaces, sum_congr rfl K.tri_card, sum_const, smul_eq_mul,
    mul_comm]

/-- Hollow case (`T = ∅`): `Tr Δ₂ = 3F`. -/
theorem trace_hodge2_hollow (hT : K.T = ∅) : ∑ t ∈ K.F, hodgeDiag2 K t = 3 * K.F.card := by
  rw [trace_hodge2, hT, card_empty, mul_zero, add_zero]

end QOU.FluidDynamics.SimplicialHodgeDiagonal
