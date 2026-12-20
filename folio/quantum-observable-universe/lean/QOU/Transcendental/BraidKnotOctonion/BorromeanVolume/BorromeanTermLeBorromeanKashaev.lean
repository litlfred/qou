import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.BorromeanKashaevPos

/-!
# `BorromeanVolume`, step 4 of 18: `borromeanTerm_le_borromeanKashaev`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanVolume` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 borromeanTerm_le_borromeanKashaev
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- Single-term floor: each surviving term bounds the sum below (the E1-style
    lower envelope hook for the B5 squeeze). -/
theorem borromeanTerm_le_borromeanKashaev {N l : ℕ} (hN : 2 ≤ N)
    (hl : l ∈ Finset.Icc (N / 2) (N - 1)) :
    borromeanTerm N l ≤ borromeanKashaev N := by
  unfold borromeanKashaev
  apply Finset.single_le_sum (f := borromeanTerm N) _ hl
  intro i hi
  obtain ⟨hi1, hi2⟩ := Finset.mem_Icc.mp hi
  exact (borromeanTerm_pos (by omega) (by omega) hi2).le
end QOU.Knot.FigureEightVolume
