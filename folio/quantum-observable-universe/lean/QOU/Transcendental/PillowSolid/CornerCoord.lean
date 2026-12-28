import QOU.Transcendental.PillowSolid.CornerPath

/-!
# The corners of a crossing in space

* `pillowCoord_slideStrand`: the places of the four corners in the coordinates `pillowCoord`, if `|c| ≤ d ≤ 1` for the coordinates `c`, `d` of the first
  moving corner.

Archimedean step: T3 `pillowCoord_slideStrand`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

/-- The four corners in space, for the letter `true`. -/
def cornerCoord (c d : ℝ) : Fin 4 → ℝ × ℝ × ℝ := ![(1, 1, 0), (-1, 1, 0), (c, -d, 1 - d), (-c, -d, -(1 - d))]

/-- **The four corners of a crossing in space.** -/
theorem pillowCoord_slideStrand (b : Bool) {α t c d : ℝ} (hc : slideP α t = c) (hd : slideR α t = d) (h : |c| ≤ d) (h1 : d ≤ 1) (j : Fin 4) :
    pillowCoord (slideStrand b α t j) =
      if b then cornerCoord c d j else ((cornerCoord c d j).2.1, (cornerCoord c d j).1, (cornerCoord c d j).2.2) := by
  obtain ⟨-, -, -, -, -, -, swap, val⟩ := pillowCoord_props
  obtain ⟨c0, c1⟩ := abs_le.1 h
  have d0 : 0 ≤ d := (abs_nonneg c).trans h
  have ed : 1 - 2 * ((1 + d) / 2) = -d := by ring
  have key : pillowCoord (Pillowcase.mk (![(0, 0), (1, 0), ((1 - slideP α t) / 2, (1 + slideR α t) / 2),
    ((1 - slideP α t) / 2 - 1, (1 + slideR α t) / 2)] j)) = cornerCoord c d j := by
    rw [hc, hd]
    fin_cases j
    · refine (val 0 0 (by simp) le_rfl zero_le_one).trans ?_
      norm_num [cornerCoord]
    · refine (val 1 0 (by simp) le_rfl zero_le_one).trans ?_
      norm_num [cornerCoord]
    · have x0 : 0 ≤ (1 - c) / 2 := by linarith
      refine (val ((1 - c) / 2) ((1 + d) / 2) (by rw [abs_of_nonneg x0]; linarith) (by linarith) (by linarith)).trans ?_
      rw [if_pos x0, abs_of_nonneg x0, ed, abs_neg, abs_of_nonneg d0, show 1 - 2 * ((1 - c) / 2) = c by ring, min_eq_right (by linarith)]
      rfl
    · have x0 : (1 - c) / 2 - 1 ≤ 0 := by linarith
      refine (val ((1 - c) / 2 - 1) ((1 + d) / 2) (by rw [abs_of_nonpos x0]; linarith) (by linarith) (by linarith)).trans ?_
      rw [abs_of_nonpos x0, ed, abs_neg, abs_of_nonneg d0, show 1 - 2 * -((1 - c) / 2 - 1) = -c by ring, abs_neg, min_eq_right (by linarith)]
      split_ifs with h'
      · have : d = 1 := by linarith
        subst this
        change (-c, -1, (1 : ℝ) - 1) = (-c, -1, -(1 - 1))
        norm_num
      · rfl
  unfold slideStrand pillowFlip
  cases b
  · rw [if_neg Bool.false_ne_true, if_neg Bool.false_ne_true, swap, key]
  · rw [if_pos rfl, if_pos rfl, key]

end QOU.Core.SimplexGluing
