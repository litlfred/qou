import QOU.Transcendental.MassTheory.DilogPartBAEFinal
import QOU.Transcendental.MassTheory.DilogPartBAEAssembly
import QOU.Transcendental.MassTheory.DilogPartBAEAssembly.TendstoBoundaryMajorant
import QOU.Transcendental.MassTheory.DilogPartBWindowMeasure

/-!
# `DilogPartBAEFinal`, step 2 of 4: `volume_resWindow_le`

Split from `QOU.Transcendental.MassTheory.DilogPartBAEFinal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 volume_resWindow_le
-/


namespace QOU.Archimedean

open _root_.DilogPartBBoundarySeed
open Filter Topology MeasureTheory
open scoped ENNReal


/-- **Window measure bound** `volume(W_m) ≤ 2·ε_m`.  From `volume_window_le_geom`
    (`≤ (1−q^{−ε})q/(q−1)`) and `(1−q^{−ε})q/(q−1) ≤ ε·log q·q/(q−1) ≤ ε·q ≤ 2ε` (using
    `1−q^{−ε} ≤ ε log q`, `log q ≤ q−1`, `q ≤ 2`). -/
theorem volume_resWindow_le (m : ℕ) :
    volume (resWindow m) ≤ ENNReal.ofReal (2 * epsBC m) := by
  refine le_trans (volume_window_le_geom (one_lt_qSeqBC m) (epsBC_pos m).le) ?_
  apply ENNReal.ofReal_le_ofReal
  have hq1 := one_lt_qSeqBC m
  have hq2 := qSeqBC_le_two m
  have hqpos : (0 : ℝ) < qSeqBC m := by linarith
  have hq1pos : (0 : ℝ) < qSeqBC m - 1 := by linarith
  have h1 : 1 - qSeqBC m ^ (-epsBC m) ≤ epsBC m * Real.log (qSeqBC m) := by
    have hrpow : qSeqBC m ^ (-epsBC m) = Real.exp (-(epsBC m * Real.log (qSeqBC m))) := by
      rw [Real.rpow_def_of_pos hqpos]; congr 1; ring
    have hexp := Real.add_one_le_exp (-(epsBC m * Real.log (qSeqBC m)))
    rw [hrpow]; linarith [hexp]
  have h2 : Real.log (qSeqBC m) ≤ qSeqBC m - 1 := Real.log_le_sub_one_of_pos hqpos
  have hcdiv : (0 : ℝ) ≤ qSeqBC m / (qSeqBC m - 1) := by positivity
  calc (1 - qSeqBC m ^ (-epsBC m)) * (qSeqBC m / (qSeqBC m - 1))
      ≤ epsBC m * Real.log (qSeqBC m) * (qSeqBC m / (qSeqBC m - 1)) :=
        mul_le_mul_of_nonneg_right h1 hcdiv
    _ ≤ epsBC m * (qSeqBC m - 1) * (qSeqBC m / (qSeqBC m - 1)) :=
        mul_le_mul_of_nonneg_right
          (mul_le_mul_of_nonneg_left h2 (epsBC_pos m).le) hcdiv
    _ = epsBC m * qSeqBC m := by field_simp
    _ ≤ 2 * epsBC m := by nlinarith [epsBC_pos m, hq2]


end QOU.Archimedean
