import QOU.Core.TwoBridgeKnot

/-!
# The word `0 0 0 1 1` is the standard diagram of the knot `5₂`

`Word.fiveTwo_code` compares the diagram of the word with the planar-diagram code
`X[1,4,2,5] X[3,8,4,9] X[5,10,6,1] X[9,6,10,7] X[7,2,8,3]` of the knot `5₂`. The code lists the four half-edges at each crossing in
their cyclic order, from the lower strand on, and equal labels are joined. The word gives the mirror image: the cyclic order is reversed.
The complements of a knot and its mirror image are homeomorphic.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing.Word

/-- The planar-diagram code of the standard diagram of `5₂`. -/
def fiveTwoCode (i : Fin 5) : Fin 4 → ℕ := ![![1, 4, 2, 5], ![3, 8, 4, 9], ![5, 10, 6, 1], ![9, 6, 10, 7], ![7, 2, 8, 3]] i

/-- The half-edge of the diagram of the word for the place `k` at the crossing `i` of the code. -/
def fiveTwoPlace (x : Fin 5 × Fin 4) : Fin 5 × Fin 4 := (![0, 4, 1, 2, 3] x.1, ![2, 2, 0, 2, 2] x.1 - x.2)

/-- **The diagram of the word `0 0 0 1 1` is the mirror image of the standard diagram of `5₂`**: two half-edges are joined exactly when
they have the same label. -/
theorem fiveTwo_code (x y : Fin 5 × Fin 4) :
    fiveTwo.diagram.opp (fiveTwoPlace x) = fiveTwoPlace y ↔ x ≠ y ∧ fiveTwoCode x.1 x.2 = fiveTwoCode y.1 y.2 := by
  revert x y
  decide

theorem fiveTwoPlace_bijective : Function.Bijective fiveTwoPlace := by
  decide +kernel

end QOU.Core.OctahedralGluing.Word
