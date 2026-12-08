import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume.KashaevProdZero

/-!
# `FigureEightVolume`, step 9 of 12: `kashaev_ge_one`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FigureEightVolume.lean`.

Archimedean step: T3 kashaev_ge_one
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **The Kashaev sum is ≥ 1 for N ≥ 1** — the non-vanishing floor (the k = 0
    term contributes 1; every other term is ≥ 0). A torus knot would have no
    such growth; this is the Lean-checkable base of "exponential growth ⇒
    nonzero volume rate". -/
theorem kashaev_ge_one (N : ℕ) (hN : 1 ≤ N) : 1 ≤ kashaev N := by
  have h0 : (0 : ℕ) ∈ Finset.range N := Finset.mem_range.mpr hN
  calc (1 : ℝ) = kashaevProd N 0 := (kashaevProd_zero N).symm
    _ ≤ ∑ k ∈ Finset.range N, kashaevProd N k :=
        Finset.single_le_sum (fun k _ => kashaevProd_nonneg N k) h0
    _ = kashaev N := (kashaev_eq_sum N).symm

end QOU.Knot.FigureEightVolume
