import QOU.Transcendental.MassTheory.RootHalfTurn.IsRootsRoot

/-!
# `exists_perm`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.RootLift`,
where the overview is.

Archimedean step: T3 exists_perm
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse Topology Set
open _root_.KZHolonomy (confSet)

/-- Two orders of the roots differ by a permutation. -/
lemma exists_perm {x y : confSet 3} {z : ℂ} (hx : IsRoots x z) (hy : IsRoots y z) :
    ∃ π, y = permC π x := by
  have h : ∀ i, ∃ j, y.1 i = x.1 j := fun i => by
    have := (hx (y.1 i)).symm.trans (hy.root i)
    rcases mul_eq_zero.mp this with h' | h'
    · rcases mul_eq_zero.mp h' with h' | h'
      · exact ⟨0, sub_eq_zero.mp h'⟩
      · exact ⟨1, sub_eq_zero.mp h'⟩
    · exact ⟨2, sub_eq_zero.mp h'⟩
  choose f hf using h
  have hinj : Function.Injective f := fun i j e => y.2 (by rw [hf, hf, e])
  exact ⟨Equiv.ofBijective f (Finite.injective_iff_bijective.mp hinj),
    Subtype.ext (funext fun i => hf i)⟩

end QOU.Mass.RootHalfTurn
