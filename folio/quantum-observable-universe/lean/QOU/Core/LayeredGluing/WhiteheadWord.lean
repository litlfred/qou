import QOU.Core.LayeredGluing.FoldedBend
import QOU.Core.LayeredGluing.FoldedSurface

/-!

* `whitehead`: the word `RLR`. Its slope is `(3, 5)` (`bridgeSlope_whitehead`), so its layers are the complement of the 2-bridge link `8/3`,
  the Whitehead link (the name is cited; the complement is `whitehead_complement`).
* `whitehead_axis`: the four tetrahedra follow each other round one edge, each with its edge pair `1`. So they are an octahedron cut along an axis.
* `isAngled_whitehead`: a quarter turn at the edge pair `1` and an eighth of a turn at the other two is an angle structure.
* `tangent_axis`: no change of angles changes the total of the angles at the axis.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.IdealGluingCycles

/-- The word of the Whitehead link: `RLR`. -/
def whitehead : Fin (2 + 1) → Bool := ![true, false, true]

/-- The edge that all four tetrahedra share. -/
def axis : Flag (2 * 2) := (0, 0, 2)

/-- **The four tetrahedra follow each other round the axis**, and every one has the edge pair `1` there. -/
theorem whitehead_axis : (folded whitehead).next^[4] axis = axis ∧
    (List.range 4).map (fun k => edgeKey ((folded whitehead).next^[k] axis)) = [(0, 1), (3, 1), (2, 1), (1, 1)] := by
  decide

theorem minimalPeriod_axis : Function.minimalPeriod (folded whitehead).next axis = 4 := by
  have h : Function.IsPeriodicPt (folded whitehead).next (2 ^ (1 + 1)) axis := whitehead_axis.1
  have h' : ¬Function.IsPeriodicPt (folded whitehead).next (2 ^ 1) axis := by
    unfold Function.IsPeriodicPt Function.IsFixedPt; decide
  exact Function.minimalPeriod_eq_prime_pow h' h

theorem edgeSum_axis {M : Type*} [AddCommGroup M] (x : Fin (2 * 2) × Fin 3 → M) :
    edgeSum (folded whitehead) x axis = ∑ t, x (t, 1) := by
  have e := congrArg (fun l => (l.map x).sum) whitehead_axis.2
  simp only [List.map_map, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at e
  rw [edgeSum, minimalPeriod_axis, cycleSum, Fin.sum_univ_four]
  exact e.trans (by abel)

/-- **No change of the angles changes the total at the axis.** -/
theorem tangent_axis {M : Type*} [AddCommGroup M] {x : Fin (2 * 2) × Fin 3 → M} (h : IsTangent (folded whitehead) x) :
    ∑ t, x (t, 1) = 0 := (edgeSum_axis x).symm.trans (h.edge axis (by decide))

/-- The angles of the regular octahedron: for the quarter turn `x + x`, a quarter turn at the axis and half of it at the other edges. -/
def octAngle {R : Type*} [Add R] (x : R) (y : Fin (2 * 2) × Fin 3) : R := ![x, x + x, x] y.2

/-- **It is an angle structure.** -/
theorem isAngled_whitehead {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {y : R} (hy : 0 < y) :
    IsAngled (folded whitehead) (y + y + (y + y) + (y + y + (y + y))) (octAngle (y + y)) := by
  have e : foldedAngle whitehead (y + y + (y + y)) (fun _ => y + y + y) = octAngle (y + y) := by
    funext ⟨t, j⟩
    fin_cases t <;> fin_cases j <;>
      simp [foldedAngle, foldAngle, bendAngle, upBend, lowBend, letterAt, bends, whitehead, octAngle, finProdFinEquiv, Fin.divNat] <;> ring
  rw [← e]
  refine isAngled_foldedAngle (by decide) fun i hi j => ?_
  interval_cases i <;> fin_cases j <;>
    simp [foldAngle, bendAngle, upBend, lowBend, letterAt, bends, whitehead] <;> linarith

theorem bridgeSlope_whitehead : bridgeSlope whitehead = (3, 5) := by decide

end QOU.Core.LayeredGluing
