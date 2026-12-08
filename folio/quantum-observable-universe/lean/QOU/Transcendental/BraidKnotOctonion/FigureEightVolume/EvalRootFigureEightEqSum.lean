import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume.KashaevFactorEq

/-!
# `FigureEightVolume`, step 3 of 12: `evalRoot_figureEight_eq_sum`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FigureEightVolume.lean`.

Archimedean step: T1 evalRoot_figureEight_eq_sum
-/

namespace QOU.Knot.FigureEightVolume
open Real
section HabiroReading
open Polynomial Complex QCalculus.HabiroSeries

/-- The value of the Habiro element `figureEight` at `ζ_N` is the real cosine sum. -/
theorem evalRoot_figureEight_eq_sum {N : ℕ} (hN : N ≠ 0) :
    evalRoot hN (kashaevRoot N) (aeval_kashaevRoot_cyclotomic hN) (figureEight (R := ℤ)) =
      ((∑ k ∈ Finset.range N, kashaevProd N k : ℝ) : ℂ) := by
  have h1 := evalRoot_q_mul_qInv hN (aeval_kashaevRoot_cyclotomic hN)
  rw [evalRoot_figureEight, eq_inv_of_mul_eq_one_right h1]
  push_cast
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [kashaevProd, poch, poch, ← Finset.prod_mul_distrib]
  push_cast
  have hIcc : Finset.Icc 1 k = Finset.Ico 1 (k + 1) := rfl
  rw [hIcc, Finset.prod_Ico_eq_prod_range, Nat.add_sub_cancel]
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [kashaev_factor_eq]
  push_cast
  rw [add_comm (1 : ℂ) (i : ℂ)]

end HabiroReading
end QOU.Knot.FigureEightVolume
