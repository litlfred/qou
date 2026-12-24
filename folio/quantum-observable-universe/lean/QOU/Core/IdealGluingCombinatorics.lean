import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fin.VecNotation
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic

/-!
# QOU.Core.IdealGluingCombinatorics — face pairings of finitely many ideal tetrahedra

The combinatorial half of Poincaré's polyhedron theorem for a finite family of ideal
tetrahedra (Thurston notes Ch. 4; Epstein–Petronio 1994 §§4–6; Ratcliffe Ch. 10–11).
Tetrahedron `i` has vertices `0, 1, 2, 3`; its **face** `(i, k)` is the face opposite vertex
`k`. A `Gluing n` says, for every face, which face it is glued to (`partner`) and how the
vertex labels correspond (`perm i k : Fin 4 → Fin 4`).

`Gluing.WellFormed` is the decidable list of consistency conditions:

* no face is glued to itself, and `partner` is an involution;
* `perm i k` sends the opposite vertex `k` to the partner's opposite vertex, and the
  partner's correspondence undoes it (so `perm i k` is a bijection);
* `perm i k` is **odd** (odd number of inversions). With every tetrahedron positively
  oriented, this is exactly the condition that the glued manifold is oriented and that
  each face pairing puts the two tetrahedra on opposite sides of the common face.

**Edges.** A *flag* `(i, k, l)` (`k ≠ l`) is the edge of tetrahedron `i` opposite the edge
`{k, l}`, together with the face `(i, k)` through which one leaves it. Leaving through
`(i, k)` one enters `j = (partner i k).1` through face `perm i k k`; the same edge is then
left through the other face containing it, opposite `perm i k l`. That is `Gluing.next`;
its orbits are the edge cycles. `edgeLabel k l ∈ {0, 1, 2}` says which of the three
dihedral angles `(α, β, γ)` sits at the edge `{k, l}` (opposite edges carry the same
angle: `{0,1},{2,3} ↦ α`, `{0,2},{1,3} ↦ β`, `{0,3},{1,2} ↦ γ`).

Everything here is finite and decidable; no ring, no field, no real number.

-- Ref: [thurston1978] Ch. 4 (gluing ideal tetrahedra; edge and completeness conditions)
-- Ref: [epstein-petronio1994] (Poincaré's polyhedron theorem, with cusps)
-- Ref: [ratcliffe] Ch. 10–11 (gluing polyhedra; Poincaré's fundamental polyhedron theorem)
-/

namespace QOU.Core.IdealGluingCombinatorics

/-- **Face-pairing data on `n` ideal tetrahedra.** `partner i k` is the face glued to the
face of tetrahedron `i` opposite vertex `k`; `perm i k` is the vertex correspondence. -/
structure Gluing (n : ℕ) where
  /-- The face glued to face `(i, k)`. -/
  partner : Fin n → Fin 4 → Fin n × Fin 4
  /-- Vertex `m` of tetrahedron `i` goes to vertex `perm i k m` of the partner. -/
  perm : Fin n → Fin 4 → Fin 4 → Fin 4

/-- The number of inversions of a map `Fin 4 → Fin 4`; for a permutation its parity is the
sign. -/
def inversions (f : Fin 4 → Fin 4) : ℕ :=
  (Finset.univ.filter fun p : Fin 4 × Fin 4 => p.1 < p.2 ∧ f p.2 < f p.1).card

/-- Which dihedral angle sits at the edge `{k, l}`: `0 ↦ α` (`{0,1}`, `{2,3}`),
`1 ↦ β` (`{0,2}`, `{1,3}`), `2 ↦ γ` (`{0,3}`, `{1,2}`). -/
def edgeLabel (k l : Fin 4) : Fin 3 :=
  ![![0, 0, 1, 2], ![0, 0, 2, 1], ![1, 2, 0, 0], ![2, 1, 0, 0]] k l

/-- A flag `(i, k, l)`: tetrahedron `i`, the edge opposite `{k, l}`, leaving through the
face opposite `k`. -/
abbrev Flag (n : ℕ) := Fin n × Fin 4 × Fin 4

/-- The face a flag leaves through. -/
def exitFace {n : ℕ} (φ : Flag n) : Fin n × Fin 4 := (φ.1, φ.2.1)

/-- The tetrahedron and the angle label of a flag. -/
def edgeKey {n : ℕ} (φ : Flag n) : Fin n × Fin 3 := (φ.1, edgeLabel φ.2.1 φ.2.2)

namespace Gluing

variable {n : ℕ} (G : Gluing n)

/-- **Well-formedness** of the face pairing (decidable). -/
def WellFormed : Prop :=
  (∀ i k, G.partner i k ≠ (i, k)) ∧
  (∀ i k, G.partner (G.partner i k).1 (G.partner i k).2 = (i, k)) ∧
  (∀ i k, G.perm i k k = (G.partner i k).2) ∧
  (∀ i k m, G.perm (G.partner i k).1 (G.partner i k).2 (G.perm i k m) = m) ∧
  (∀ i k, inversions (G.perm i k) % 2 = 1)

instance : Decidable G.WellFormed := by unfold WellFormed; infer_instance

/-- **One step around an edge**: leave through face `(i, k)`, enter the partner, and leave
it through the other face containing the same edge. -/
def next (φ : Flag n) : Flag n :=
  ((G.partner φ.1 φ.2.1).1, G.perm φ.1 φ.2.1 φ.2.2, G.perm φ.1 φ.2.1 φ.2.1)

/-- **`next` is injective** on a well-formed gluing (so it permutes the flags and its
orbits are cycles). -/
theorem next_injective (h : G.WellFormed) : Function.Injective G.next := by
  obtain ⟨-, hpp, hopp, hinv, -⟩ := h
  rintro ⟨i, k, l⟩ ⟨i', k', l'⟩ hn
  simp only [next, Prod.mk.injEq] at hn
  obtain ⟨h1, h2, h3⟩ := hn
  have hp : G.partner i k = G.partner i' k' := by
    rw [Prod.ext_iff]; exact ⟨h1, by rw [← hopp, ← hopp, h3]⟩
  have hik : (i, k) = (i', k') := by rw [← hpp i k, ← hpp i' k', hp]
  simp only [Prod.mk.injEq] at hik
  obtain ⟨rfl, rfl⟩ := hik
  have : l = l' := by rw [← hinv i k l, ← hinv i k l', h2]
  subst this
  rfl

end Gluing

end QOU.Core.IdealGluingCombinatorics
