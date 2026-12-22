import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle.LogKashaevProd

/-!
# `FigureEightVolumeSaddle`, step 5 of 10: `one_le_sup_kashaevProd`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot.FigureEightVolume

open Real Finset

/-- The largest Kashaev term is at least `1` (witnessed by the `k = 0` empty
    product) — the positivity the log-squeeze needs. -/
theorem one_le_sup_kashaevProd (N : ℕ) (hN : 1 ≤ N) :
    1 ≤ (Finset.range N).sup'
      (Finset.nonempty_range_iff.mpr (by omega)) (kashaevProd N) := by
  have h0 : (0 : ℕ) ∈ Finset.range N := Finset.mem_range.mpr (by omega)
  calc (1 : ℝ) = kashaevProd N 0 := (kashaevProd_zero N).symm
    _ ≤ _ := Finset.le_sup' (kashaevProd N) h0

end QOU.Knot.FigureEightVolume
