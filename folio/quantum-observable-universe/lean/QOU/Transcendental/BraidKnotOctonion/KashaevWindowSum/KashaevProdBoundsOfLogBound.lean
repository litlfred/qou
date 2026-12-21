import QOU.Transcendental.BraidKnotOctonion.KashaevWindowSum
import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion
import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion.AbsLogKashaevProdRatioGaussian
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol

/-!
# `KashaevWindowSum`, step 2 of 5: `kashaevProd_bounds_of_log_bound`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevWindowSum` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kashaevProd_bounds_of_log_bound
-/


namespace QOU.Knot.FigureEightVolume

open Real


/-- **The exponentiated ratio, both directions.**  `T` is any target and `B`
any bound on the discrepancy; the conclusion brackets `g_{k'}` between two
multiples of `g_k`.

Stated with `T` and `B` abstract so that a sharper expansion can be dropped in
without touching this proof. -/
theorem kashaevProd_bounds_of_log_bound {N k k' : ℕ} (hkN : k < N) (hk'N : k' < N)
    {T B : ℝ}
    (hTB : |(Real.log (kashaevProd N k') - Real.log (kashaevProd N k)) - T| ≤ B) :
    kashaevProd N k * Real.exp (T - B) ≤ kashaevProd N k'
      ∧ kashaevProd N k' ≤ kashaevProd N k * Real.exp (T + B) := by
  have hpos := kashaevProd_pos hkN
  have hd := abs_le.mp hTB
  rw [kashaevProd_eq_mul_exp hkN hk'N]
  constructor
  · exact mul_le_mul_of_nonneg_left
      (Real.exp_le_exp.mpr (by linarith [hd.1])) hpos.le
  · exact mul_le_mul_of_nonneg_left
      (Real.exp_le_exp.mpr (by linarith [hd.2])) hpos.le


end QOU.Knot.FigureEightVolume
