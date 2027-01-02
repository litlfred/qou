import QOU.Transcendental.MassTheory.RootHalfTurn.Representation

/-!
# Classes of loops

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.BraidHom`.

Archimedean step: T1 exists_loop
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse _root_.KZHolonomy _root_.MathlibExt

/-- Every element of the fundamental group is the class of a loop. -/
lemma exists_loop {z : Base} (p : FundamentalGroup Base z) :
    ∃ γ : Path z z, FundamentalGroup.fromPath ⟦γ⟧ = p := by
  obtain ⟨γ, h⟩ := Quotient.exists_rep (s := Path.Homotopic.setoid z z) p.asHom
  exact ⟨γ, congrArg FundamentalGroup.fromPath h⟩

end QOU.Mass.RootHalfTurn
