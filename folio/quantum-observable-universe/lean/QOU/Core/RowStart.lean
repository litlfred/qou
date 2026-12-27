import QOU.Core.RowEdges

/-!
# A row of crossings that starts with its second flip

A crossing of a 2-bridge word is three flips. `QOU.Core.RowTable` describes the row that starts with the third flip of the first crossing.
Here the row starts with the second one, on the surface `Glue.block₁`. The folding `foldφ₂`, `foldτ₂` of this surface is the
folding `foldφ₀` of a word whose first letter is doubled, one crossing later: in such a word the first two flips are
inverse to each other.

* `foldEdges_start`: the folding exchanges the edges `lowStart` and `highStart` and fixes the edge `midStart`.
* `start_edges`: what the second flip of the first crossing does to these edges.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open Point

/-- The folding of a surface on which a row starts with the second flip of a crossing. -/
def foldφ₂ (b : Bool) : Fin 4 → Fin 4 := if b then ![2, 3, 0, 1] else ![3, 2, 1, 0]

@[inherit_doc foldφ₂]
def foldτ₂ (b : Bool) : Fin 4 → Equiv.Perm (Fin 3) :=
  if b then fun _ => Equiv.swap 1 2 else ![finRotate 3, finRotate 3, (finRotate 3)⁻¹, (finRotate 3)⁻¹]

/-- The edge that the folding exchanges with `highStart`. -/
def lowStart (b : Bool) : (Fin 4 × Fin 3) × (Fin 4 × Fin 3) := if b then ((2, 1), (3, 1)) else ((0, 1), (1, 1))

@[inherit_doc lowStart]
def highStart (b : Bool) : (Fin 4 × Fin 3) × (Fin 4 × Fin 3) := if b then ((0, 2), (1, 2)) else ((2, 2), (3, 2))

/-- The edge that is fixed by the folding. -/
def midStart (b : Bool) : (Fin 4 × Fin 3) × (Fin 4 × Fin 3) := if b then ((1, 0), (3, 0)) else ((1, 0), (2, 1))

theorem foldEdges_start (b : Bool) : FoldEdges (Glue.ofFun (Glue.block₁ b)) (foldφ₂ b) (foldτ₂ b) (lowStart b)
    (highStart b) (midStart b) := by
  cases b
  · exact ⟨by decide, ⟨0, 1, 1, 1, by decide, by decide, by decide, by decide, by decide, by decide⟩,
      1, 0, by decide, by decide, by decide⟩
  · exact ⟨by decide, ⟨2, 1, 3, 1, by decide, by decide, by decide, by decide, by decide, by decide⟩,
      1, 0, by decide, by decide, by decide⟩

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {Z : Type*} {L : Z → Prop} {ℓ : ℕ → Bool}
  {M : ℕ → Fin 4 → Point (Fin 3) R 2 → Z} {q : Point (Fin 4) R 2 → Z}

/-- **The edges before and after the second flip of the first crossing.** -/
theorem start_edges (hF : FlipMaps (Glue.rowF ℓ 1) (Glue.rowG ℓ 1) q (rowNu ℓ M 1) (M 2)) (hL : ∀ p, 0 < thick p → L (q p)) :
    (Both L (M 2) (highFirst (ℓ 1)) → Both L (M 1) (highStart (ℓ 1))) ∧
      (Both L (M 1) (midStart (ℓ 1)) → Both L (M 2) (lowFirst (ℓ 1))) ∧ Both L (M 2) (midFirst (ℓ 1)) ∧
        ∀ s, InnerIn L (M 2) s → InnerIn L (M 1) s := by
  obtain ⟨f1, g1, -, -, r1, -⟩ := row_data (R := R) (ℓ := ℓ) (u := fun _ _ _ => ()) 0 1
  obtain ⟨-, i1, -, i3, h⟩ := edgeIn_step hF (Glue.row_flip ℓ 1).1 hL 1
  have inner : ∀ s, InnerIn L (M 2) s → InnerIn L (M 1) s := by
    intro s hs
    refine (innerIn_map (Glue.rowρ ℓ 1) s).1 ?_
    by_cases hf : s = Glue.rowF ℓ 1
    · rw [hf]; exact i1.1
    · by_cases hg : s = Glue.rowG ℓ 1
      · rw [hg]; exact i1.2
      · exact (i3 s hf hg).1 hs
  replace h : ∀ e, (edgeBelow (Glue.blockF (ℓ 1) 1) (Glue.blockG (ℓ 1) 1) 1 e = none → EdgeIn L (M 2) e) ∧
      ∀ e', (edgeBelow (Glue.blockF (ℓ 1) 1) (Glue.blockG (ℓ 1) 1) 1 e).map
        (fun e => (e.1, Glue.blockρ (ℓ 1) 0 e.1 e.2)) = some e' → (EdgeIn L (M 2) e ↔ EdgeIn L (M 1) e') := by
    intro e
    rw [show Glue.rowF ℓ 1 = _ from f1, show Glue.rowG ℓ 1 = _ from g1] at h
    refine ⟨(h e).1, fun e' he => ?_⟩
    obtain ⟨e₂, h1, h2⟩ := Option.map_eq_some_iff.1 he
    refine ((h e).2 e₂ h1).trans ?_
    unfold rowNu
    rw [edgeIn_map, show Glue.rowρ ℓ 1 = _ from r1, h2]
  refine ⟨?_, ?_, ?_, inner⟩ <;> cases hb : ℓ 1 <;> rw [hb] at h
  · exact fun H => ⟨((h _).2 (2, 2) (by decide)).1 H.1, ((h _).2 (3, 2) (by decide)).1 H.2⟩
  · exact fun H => ⟨((h _).2 (0, 2) (by decide)).1 H.1, ((h _).2 (1, 2) (by decide)).1 H.2⟩
  · exact fun H => ⟨((h _).2 (2, 1) (by decide)).2 H.2, ((h _).2 (1, 0) (by decide)).2 H.1⟩
  · exact fun H => ⟨((h _).2 (1, 0) (by decide)).2 H.1, ((h _).2 (3, 0) (by decide)).2 H.2⟩
  · exact ⟨(h _).1 (by decide), (h _).1 (by decide)⟩
  · exact ⟨(h _).1 (by decide), (h _).1 (by decide)⟩

end QOU.Core.SimplexGluing
