import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.Sqrt3MulVolFigureEight

/-!
# `FigureEightVolumeCDT`, step 10 of 15: `irrational_L_of_CDT`

Split from `QOU.Transcendental.MassTheory.FigureEightVolumeCDT` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Transcendental.Volumes

open Real

/-- Under CDT Theorem A, `L(2, χ₋₃)` is irrational. -/
theorem irrational_L_of_CDT (h : CDTTheoremA) : Irrational dirichletLChiMinus3Two := by
  rintro ⟨q, hq⟩
  rw [CDTTheoremA, Fintype.linearIndependent_iff] at h
  have h0 := h ![-q, 0, 1] (by
    simp [Fin.sum_univ_three, ← hq])
  simpa using h0 2

end QOU.Transcendental.Volumes
