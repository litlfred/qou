import QOU.Transcendental.BraidKnotOctonion.KashaevHornSplit.LogKashaevProdHorn

/-!
# `sum_logSinc_nonpos`

One link of `QOU.Transcendental.BraidKnotOctonion.KashaevHornSplit`:
The "Gabriel's horn" reading of the endpoint split, and the closed-form area bound.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 sum_logSinc_nonpos
-/

namespace QOU.Knot.FigureEightVolume

open Real Finset

/-- The bulk (horn volume) part is nonpositive. -/
theorem sum_logSinc_nonpos {N k : ℕ} (hkN : k < N) :
    ∑ j ∈ Finset.Ico 1 (k + 1), logSinc ((j : ℝ) * π / N) ≤ 0 := by
  apply Finset.sum_nonpos
  intro j hj
  obtain ⟨hj1, hjk⟩ := Finset.mem_Ico.mp hj
  have hN : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hjpos : (0 : ℝ) < j := by exact_mod_cast hj1
  have hjN : (j : ℝ) < N := by exact_mod_cast (by omega : j < N)
  apply logSinc_nonpos (by positivity)
  rw [div_lt_iff₀ hN]; nlinarith [Real.pi_pos]

end QOU.Knot.FigureEightVolume
