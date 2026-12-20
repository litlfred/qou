import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.BorromeanDenPos

/-!
# `BorromeanVolume`, step 2 of 18: `borromeanTerm_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanVolume` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 borromeanTerm_pos
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- Every surviving Borromean term is strictly positive. -/
theorem borromeanTerm_pos {N l : ℕ} (hN : 1 ≤ N) (hlN : l < N)
    (hl : l ≤ N - 1) : 0 < borromeanTerm N l :=
  div_pos (pow_pos (kashaevProd_pos hlN) 3) (borromeanDen_pos hN hl)
end QOU.Knot.FigureEightVolume
