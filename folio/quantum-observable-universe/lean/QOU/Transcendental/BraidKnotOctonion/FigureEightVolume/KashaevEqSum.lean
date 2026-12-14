import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume.EvalRootFigureEightEqSum

/-!
# `FigureEightVolume`, step 4 of 12: `kashaev_eq_sum`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FigureEightVolume.lean`.

Archimedean step: T1 kashaev_eq_sum
-/

namespace QOU.Knot.FigureEightVolume
open Real
section HabiroReading
open Polynomial Complex QCalculus.HabiroSeries

/-- **The figure-eight Kashaev invariant** `⟨4₁⟩_N`: the real part of the Habiro
    element `figureEight` evaluated at `ζ_N = exp(2πi/N)` (and `0` at `N = 0`). -/
noncomputable def kashaev (N : ℕ) : ℝ :=
  if hN : N = 0 then 0
  else (evalRoot hN (kashaevRoot N) (aeval_kashaevRoot_cyclotomic hN)
    (figureEight (R := ℤ))).re

/-- The cosine form `⟨4₁⟩_N = Σ_{k<N} ∏_{j=1}^{k} (2 - 2 cos(2πj/N))`. -/
theorem kashaev_eq_sum (N : ℕ) : kashaev N = ∑ k ∈ Finset.range N, kashaevProd N k := by
  by_cases hN : N = 0
  · subst hN; simp [kashaev]
  · rw [kashaev, dif_neg hN, evalRoot_figureEight_eq_sum hN, Complex.ofReal_re]

end HabiroReading
end QOU.Knot.FigureEightVolume
