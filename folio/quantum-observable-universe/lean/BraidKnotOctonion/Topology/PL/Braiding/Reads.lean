-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.AngularRead
import BraidKnotOctonion.Topology.PL.Braiding.AngularBraided
import BraidKnotOctonion.Topology.PL.ConnectedSum.DirectedEdges

set_option autoImplicit false

/-!
# A link reads a braid word

A polygonal link `L` **reads** a word `l` in the letters `σ_i^{±1}`, `i < m`, when `L` has the
directed edges of a generic angular closed braid on `m + 1` strands whose word is `l`: positive
data, consecutive directions turning positively, pairwise disjoint sectors, `Y` injective on every
half-plane, at most one swapping pair per sector (`AngRead.Generic`). A link that reads a word
is braided.

## What is a DEFINITION here

* `Reads L l` — `L` reads the word `l`.

## What is a THEOREM here

* `Reads.isBraided` — a link that reads a word is braided.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

/-- **The link `L` reads the word `l`**: it has the directed edges of a generic angular closed
braid whose word is `l`. -/
def Reads (L : PolygonalLink ℝ (Fin 3 → ℝ)) {m : ℕ} (l : List (Fin m × Bool)) : Prop :=
  ∃ (M : ℕ) (hM : 3 ≤ M) (σ : Equiv.Perm (Fin (m + 1))) (d : ℕ → ℝ × ℝ)
    (D : Fin (m + 1) → ℕ → ℝ × ℝ) (h : PassInjective M σ (angVert d D)),
    (∀ p k, k < M → 0 < (D p k).1) ∧ (∀ k, k < M → 0 < det2 (d k) (angDirNext M d k)) ∧
    SectorsDisjoint M d ∧ AngRead.Generic M σ D ∧
    L.dedges = (passClosure M σ (angVert d D) hM h).dedges ∧ AngRead.word M σ D = l

/-- **A link that reads a word is braided.** -/
theorem Reads.isBraided {L : PolygonalLink ℝ (Fin 3 → ℝ)} {m : ℕ} {l : List (Fin m × Bool)}
    (h : Reads L l) : L.IsBraided := by
  obtain ⟨M, hM, σ, d, D, hi, hY, hdet, -, -, hL, -⟩ := h
  have hb := passClosure_angVert_isBraided M σ d D hM hi hY hdet
  intro i j
  have : ((L.comp i).v j, (L.comp i).v ((L.comp i).next j)) ∈ L.dedges := ⟨i, j, rfl⟩
  rw [hL] at this
  obtain ⟨i', j', e⟩ := this
  rw [Prod.mk.injEq] at e
  rw [e.1, e.2]
  exact hb i' j'

end QOU.MathlibExt.PL
