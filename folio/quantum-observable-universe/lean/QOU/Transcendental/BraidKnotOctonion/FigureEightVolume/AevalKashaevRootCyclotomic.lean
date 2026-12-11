import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QCalculus.HabiroCyclotomicSeries
import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# `FigureEightVolume`, step 1 of 12: `aeval_kashaevRoot_cyclotomic`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FigureEightVolume.lean`.

Archimedean step: T1 aeval_kashaevRoot_cyclotomic
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- The k-fold Kashaev product ∏_{j=1}^k (2 - 2·cos(2πj/N)). -/
noncomputable def kashaevProd (N k : ℕ) : ℝ :=
  ∏ j ∈ Finset.Icc 1 k, (2 - 2 * Real.cos (2 * π * j / N))

/-! ### The Kashaev invariant as the archimedean reading of a Habiro element -/

section HabiroReading

open Polynomial Complex QCalculus.HabiroSeries

/-- `ζ_N = exp(2πi/N)`. -/
noncomputable def kashaevRoot (N : ℕ) : ℂ := Complex.exp (2 * Real.pi * I / N)

theorem aeval_kashaevRoot_cyclotomic {N : ℕ} (hN : N ≠ 0) :
    aeval (kashaevRoot N) (cyclotomic N ℤ) = 0 := by
  have h := (Complex.isPrimitiveRoot_exp N hN).isRoot_cyclotomic (Nat.pos_of_ne_zero hN)
  simpa [kashaevRoot, aeval_def, eval₂_eq_eval_map, IsRoot.def] using h

end HabiroReading
end QOU.Knot.FigureEightVolume
