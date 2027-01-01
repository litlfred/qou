import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases

/-!
# Six sites of the face-centred cubic lattice can close an octahedral cavity

The sites are the points of `ℤ³` with even coordinate sum; nearest neighbours are at squared
distance `2`. The six sites around the hole at `(1, 0, 0)` form a regular octahedron: each pair is
a nearest-neighbour pair except the three opposite pairs.

So a cluster of six lattice sites can contain a complete octahedral cavity. The statement of
`conj:inter-nucleon-color-tube` that the octahedral term vanishes for every mass number up to
seven is a property of the packing chosen for each mass number, not of the lattice. What holds for
every complex is the vanishing below six sites (`octahedra_empty_of_card_le_five`).

-- Ref: [leitner2026] conj:inter-nucleon-color-tube
-/

set_option autoImplicit false

namespace QOU.Nuclear.OctahedralCavityAtSix

/-- The six sites around the hole at `(1, 0, 0)`; site `i` is opposite to site `i + 3`. -/
def site : Fin 6 → Fin 3 → ℤ :=
  ![![0, 0, 0], ![1, 1, 0], ![1, 0, 1], ![2, 0, 0], ![1, -1, 0], ![1, 0, -1]]

/-- Squared distance. -/
def distSq (x y : Fin 3 → ℤ) : ℤ := (x 0 - y 0) ^ 2 + (x 1 - y 1) ^ 2 + (x 2 - y 2) ^ 2

/-- All six points are lattice sites. -/
theorem site_even : ∀ i, (site i 0 + site i 1 + site i 2) % 2 = 0 := by decide

/-- **The octahedron.** Two different sites are nearest neighbours exactly when they are not
opposite. -/
theorem nearest_iff_not_opposite :
    ∀ i j : Fin 6, i ≠ j → (distSq (site i) (site j) = 2 ↔ j ≠ i + 3) := by decide

end QOU.Nuclear.OctahedralCavityAtSix
