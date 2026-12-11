import Mathlib.Tactic

/-!
# Which counts of a triangulated ball survive the Pachner moves

Item (c) of bean `qou-g2ph` (options doc §6): can "more interaction = more tetrahedra" be made
invariant? Count a triangulated 3-ball by `(V, E, F, T)` (vertices, edges, triangles,
tetrahedra). The interior Pachner moves change the counts by fixed amounts:

* the 2–3 move (`move23`): `ΔV = 0, ΔE = 1, ΔF = 2, ΔT = 1`;
* the 1–4 move (`move14`, the cell-centroid split of `StellarTetrahedron`): `ΔV = 1, ΔE = 4,
  ΔF = 6, ΔT = 3`.

`invariant_iff`: a linear count `aV + bE + cF + dT` is unchanged by both moves exactly when it
is a combination of `−V + E − T` and `F − 2T`. `boundary_count`: counting triangle–tetrahedron
incidences, `4T = 2F_int + F_bd`, so `F − 2T = F_bd / 2`, half the number of boundary triangles.
Since `χ = V − E + F − T = (F − 2T) − (−V + E − T)`, the invariant linear counts are spanned by
the Euler characteristic and the boundary size. **No linear count of interior tetrahedra is
invariant.** An interaction count that survives refinement and 2–3 moves must therefore be read
off the boundary, e.g. the number of shared facets on the gluing interface, not the number of
cells. Pure combinatorics; the physical reading is speculative.
-/

namespace QOU.QTetrahedron.PachnerCounts

/-- A linear count `aV + bE + cF + dT`, evaluated on a change `(ΔV, ΔE, ΔF, ΔT)`. -/
def count (a b c d : ℤ) (x : ℤ × ℤ × ℤ × ℤ) : ℤ := a * x.1 + b * x.2.1 + c * x.2.2.1 + d * x.2.2.2

def move23 : ℤ × ℤ × ℤ × ℤ := (0, 1, 2, 1)
def move14 : ℤ × ℤ × ℤ × ℤ := (1, 4, 6, 3)

/-- **The Pachner-invariant linear counts.** -/
theorem invariant_iff (a b c d : ℤ) :
    (count a b c d move23 = 0 ∧ count a b c d move14 = 0) ↔
      ∃ s t : ℤ, a = -s ∧ b = s ∧ c = t ∧ d = -s - 2 * t := by
  simp only [count, move23, move14]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨b, c, by linarith, rfl, rfl, by linarith⟩
  · rintro ⟨s, t, rfl, rfl, rfl, rfl⟩; constructor <;> ring

/-- The Euler characteristic is one of them. -/
theorem euler_invariant :
    count 1 (-1) 1 (-1) move23 = 0 ∧ count 1 (-1) 1 (-1) move14 = 0 := by decide

/-- A tetrahedron count alone is not invariant. -/
theorem tet_count_not_invariant : count 0 0 0 1 move23 ≠ 0 := by decide

/-- **`F − 2T` is half the boundary.** Each tetrahedron has 4 faces; an interior triangle lies in
two tetrahedra, a boundary triangle in one. -/
theorem boundary_count (T Fint Fbd : ℤ) (h : 4 * T = 2 * Fint + Fbd) :
    2 * ((Fint + Fbd) - 2 * T) = Fbd := by linarith

end QOU.QTetrahedron.PachnerCounts
