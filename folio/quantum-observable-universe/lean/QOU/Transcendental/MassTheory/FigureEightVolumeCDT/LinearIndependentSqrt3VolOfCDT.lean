import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.IrrationalLOfCDT

/-!
# `FigureEightVolumeCDT`, step 11 of 15: `linearIndependent_sqrt3_vol_of_CDT`

Split from `QOU.Transcendental.MassTheory.FigureEightVolumeCDT` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Transcendental.Volumes

open Real

/-- **Corollary of CDT (not new mathematics):** `1, π², √3 · Vol(4₁)` are
    `ℚ`-linearly independent. -/
theorem linearIndependent_sqrt3_vol_of_CDT (h : CDTTheoremA) :
    LinearIndependent ℚ ![(1 : ℝ), π ^ 2, √3 * volFigureEightSeries] := by
  rw [CDTTheoremA, Fintype.linearIndependent_iff] at h
  rw [Fintype.linearIndependent_iff]
  intro g hg
  have hz := h ![g 0, g 1, (9 / 2 : ℚ) * g 2] (by
    rw [Fin.sum_univ_three] at hg ⊢
    rw [sqrt3_mul_volFigureEight] at hg
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons, Rat.smul_def] at hg ⊢
    push_cast
    linear_combination hg)
  intro i
  fin_cases i
  · simpa using hz 0
  · simpa using hz 1
  · have := hz 2
    simp at this
    simpa using this

end QOU.Transcendental.Volumes
