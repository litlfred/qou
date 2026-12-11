import QOU.Transcendental.MassTheory.FiveTwoHornSplit.SinProdSq

/-!
# `FiveTwoHornSplit`, step 14 of 20: `kashaevProd_ge_min`

Split from `QOU.Transcendental.MassTheory.FiveTwoHornSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoHornSplit.lean`.

Archimedean step: T3 kashaevProd_ge_min
-/

namespace QOU.Knot.FiveTwoHorn

open Real QOU.Archimedean QOU.Knot.FigureEightVolume
open _root_.BlochWignerLobachevsky

/-- The 4₁ terms never dip below their value at `⌊N/6⌋` (the left minimum):
falling to `N/6`, rising to `5N/6`, then falling only to `kashaevProd N (N−1) = N²`. -/
theorem kashaevProd_ge_min {N k : ℕ} (hN : N ≠ 0) (hk : k < N) :
    kashaevProd N (N / 6) ≤ kashaevProd N k := by
  have hdiv1 := Nat.div_add_mod N 6
  have hmod1 : N % 6 < 6 := Nat.mod_lt _ (by norm_num)
  have hend : 1 ≤ kashaevProd N (N - 1) := by
    rw [kashaevProd_endpoint hN]
    have : (1 : ℝ) ≤ N := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr hN
    nlinarith
  -- down–up–down argmin of the Kashaev factors (algebra: `Core/FiveTwoHornAlgebra`)
  have hn6 : 5 * N / 6 < N := by omega
  exact QOU.Core.FiveTwoHornAlgebra.levelProd_argmin_le (fun j => (kashaevFactor_signs hN j).1)
    (kstar := 5 * N / 6)
    (fun j _ hj => ((kashaevFactor_signs hN j).2 (by omega)).1 (by omega))
    (fun j hj1 hj2 => ((kashaevFactor_signs hN j).2 (by omega)).2.1 (by omega) (by omega))
    (fun j hj1 hj2 => ((kashaevFactor_signs hN j).2 (by omega)).2.2 (by omega))
    hend hn6 hk

/-! ## The unconditional per-level bound -/

end QOU.Knot.FiveTwoHorn
