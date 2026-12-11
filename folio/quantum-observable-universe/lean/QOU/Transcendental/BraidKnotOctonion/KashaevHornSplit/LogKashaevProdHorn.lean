import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle
import QOU.Transcendental.BraidKnotOctonion.KashaevEndpointSplit
import QOU.Transcendental.BraidKnotOctonion.LogSincNearZero

/-!
# `log_kashaevProd_horn`

One link of `QOU.Transcendental.BraidKnotOctonion.KashaevHornSplit`:
The "Gabriel's horn" reading of the endpoint split, and the closed-form area bound.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 log_kashaevProd_horn
-/

namespace QOU.Knot.FigureEightVolume

open Real Finset

/-- The horn split of a squared tower term, from `sum_log_two_sin_split`. -/
theorem log_kashaevProd_horn {N k : ℕ} (hkN : k < N) :
    Real.log (kashaevProd N k)
      = 2 * ((k : ℝ) * Real.log (2 * π / N) + Real.log (Nat.factorial k))
        + 2 * ∑ j ∈ Finset.Ico 1 (k + 1), logSinc ((j : ℝ) * π / N) := by
  rw [log_kashaevProd hkN, ← Finset.Ico_succ_right_eq_Icc, Order.succ_eq_add_one]
  have h := sum_log_two_sin_split (N := N) (k := k) (by omega) hkN
  simp only [mul_div_assoc] at h ⊢
  rw [h]; ring

end QOU.Knot.FigureEightVolume
