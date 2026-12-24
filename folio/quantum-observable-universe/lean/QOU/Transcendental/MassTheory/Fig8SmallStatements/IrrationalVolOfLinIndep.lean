import QOU.Transcendental.MassTheory.Fig8SmallStatements.LinIndepOfNoRelationDegOne

/-!
# `Fig8SmallStatements`, step 4 of 5: `irrational_vol_of_linIndep`

Split from `QOU.Transcendental.MassTheory.Fig8SmallStatements` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8SmallStatements.lean`.

Archimedean step: T1 irrational_vol_of_linIndep
-/

namespace QOU.Archimedean.Fig8Motive

open MvPolynomial

/-- **Linear independence gives irrationality.** -/
theorem irrational_vol_of_linIndep (h : Fig8LinIndep) :
    Irrational QOU.Knot.FigureEightVolume.VOL_4_1 := by
  rintro ⟨r, hr⟩
  unfold Fig8LinIndep at h
  rw [Fintype.linearIndependent_iff] at h
  have := h ![r, 0, -1] (by
    simp [Fin.sum_univ_three, Rat.smul_def, hr])
  have h2 := this 2
  simp at h2

end QOU.Archimedean.Fig8Motive
