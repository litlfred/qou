import QOU.Transcendental.MassTheory.Fig8SmallStatements.Fig8PeriodConjectureIffForallNoRelationDeg

/-!
# `Fig8SmallStatements`, step 3 of 5: `linIndep_of_noRelationDeg_one`

Split from `QOU.Transcendental.MassTheory.Fig8SmallStatements` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8SmallStatements.lean`.

Archimedean step: T1 linIndep_of_noRelationDeg_one
-/

namespace QOU.Archimedean.Fig8Motive

open MvPolynomial

/-- `1, π, Vol(4₁)` are linearly independent over `ℚ`. -/
def Fig8LinIndep : Prop :=
  LinearIndependent ℚ ![(1 : ℝ), Real.pi, QOU.Knot.FigureEightVolume.VOL_4_1]

/-- **Degree one gives linear independence.** -/
theorem linIndep_of_noRelationDeg_one (h : Fig8NoRelationDeg 1) : Fig8LinIndep := by
  unfold Fig8LinIndep
  rw [Fintype.linearIndependent_iff]
  intro g hg
  set p : MvPolynomial (Option Unit) ℚ :=
    C (g 0) + C (g 1) * X (some ()) + C (g 2) * X none with hp
  have hdeg : p.totalDegree ≤ 1 := by
    refine (totalDegree_add _ _).trans (max_le ((totalDegree_add _ _).trans (max_le ?_ ?_)) ?_)
    · simp
    · exact (totalDegree_mul _ _).trans (by simp)
    · exact (totalDegree_mul _ _).trans (by simp)
  have hz : aeval (piWith QOU.Knot.FigureEightVolume.VOL_4_1) p = 0 := by
    have := hg
    simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons] at this
    simp only [hp, map_add, map_mul, aeval_C, aeval_X, piWith, Option.elim]
    simpa [Rat.smul_def, eq_ratCast] using this
  have hp0 := h p hdeg hz
  have c0 : g 0 = 0 := by
    have := congrArg (fun q : MvPolynomial (Option Unit) ℚ => q.coeff 0) hp0
    simpa [hp, coeff_C, coeff_C_mul, coeff_X'] using this
  have c1 : g 1 = 0 := by
    have := congrArg (fun q : MvPolynomial (Option Unit) ℚ => q.coeff (Finsupp.single (some ()) 1)) hp0
    simpa [hp, coeff_C, coeff_C_mul, coeff_X', Finsupp.single_eq_single_iff, c0] using this
  have c2 : g 2 = 0 := by
    have := congrArg (fun q : MvPolynomial (Option Unit) ℚ => q.coeff (Finsupp.single none 1)) hp0
    simpa [hp, coeff_C, coeff_C_mul, coeff_X', Finsupp.single_eq_single_iff, c0] using this
  intro i
  fin_cases i
  · exact c0
  · exact c1
  · exact c2

end QOU.Archimedean.Fig8Motive
