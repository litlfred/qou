import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.BorromeanTermPos

/-!
# `BorromeanVolume`, step 3 of 18: `borromeanKashaev_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanVolume` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 borromeanKashaev_pos
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **The Borromean Kashaev sum is positive for `N ≥ 2`** — `log` of it is
    well-defined, the floor the B5 squeeze stands on. -/
theorem borromeanKashaev_pos (N : ℕ) (hN : 2 ≤ N) :
    0 < borromeanKashaev N := by
  unfold borromeanKashaev
  apply Finset.sum_pos
  · intro l hl
    obtain ⟨hl1, hl2⟩ := Finset.mem_Icc.mp hl
    exact borromeanTerm_pos (by omega) (by omega) hl2
  · exact ⟨N / 2, Finset.mem_Icc.mpr ⟨le_refl _, by omega⟩⟩
end QOU.Knot.FigureEightVolume
