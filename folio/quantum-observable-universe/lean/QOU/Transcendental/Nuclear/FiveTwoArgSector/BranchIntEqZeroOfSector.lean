import QOU.Transcendental.Nuclear.FiveTwoArgSector.SumWindow
import QOU.Transcendental.Nuclear.FiveTwoArgSector

/-!
# `FiveTwoArgSector`, step 3 of 6: `branchInt_eq_zero_of_sector`

Split from `QOU.Transcendental.Nuclear.FiveTwoArgSector` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 branchInt_eq_zero_of_sector
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Real Complex

/-- **The pinning, from the sector data.** Compare
`branchDiff_eq_zero_of_continuousOn`, which needs continuity plus a base point,
and `branchInt_eq_zero_of_arg_structure`, which needs Route 27's three
inequalities: this needs neither. -/
theorem branchInt_eq_zero_of_sector {a₁ a₂ a₃ φ : ℝ} {k : ℤ}
    (hφ0 : 0 ≤ φ) (hφπ : φ < π)
    (h1lo : -(π / 2) < a₁) (h1hi : a₁ < 0)
    (h2lo : -π < a₂) (h2hi : a₂ ≤ π)
    (h3lo : 0 ≤ a₃) (h3hi : a₃ ≤ π)
    (hbig : π / 2 < φ → 0 ≤ a₂)
    (h : a₁ + a₂ + a₃ = φ + 2 * π * k) : k = 0 :=
  let ⟨hlo, hhi⟩ := sum_window hφ0 hφπ h1lo h1hi h2lo h2hi h3lo h3hi hbig
  branchInt_eq_zero_of_window hlo hhi h

end QOU.QBeta.FiveTwoDeformedSaddle
