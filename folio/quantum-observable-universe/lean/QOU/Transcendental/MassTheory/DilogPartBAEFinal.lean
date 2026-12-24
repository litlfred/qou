import QOU.Transcendental.MassTheory.DilogPartBAEAssembly
import QOU.Transcendental.MassTheory.DilogPartBAEAssembly.TendstoBoundaryMajorant
import QOU.Transcendental.MassTheory.DilogPartBWindowMeasure

/-!
# Dilog Part-B W-P1 — the a.e. Borel–Cantelli assembly (final)

Assembles the a.e.-convergence positive from the proved endpoints:
`branch_gap_lower_of_fract` (#4437), `volume_window_le_geom` (#4440), and the schedule +
majorant bricks (#4444).  For the canonical Faddeev schedule `q_m = 1 + 1/(m+1)`,
`ε_m = 1/(m+1)²`, we prove that for **a.e. `x ∈ (0,1)`** the branch-index boundary term
`(q_m − 1)·(−log(1 − x·q_m^{⌊s_m⌋})) → 0`.

Two pieces:
* `bdry_tendsto_of_eventually_no_resonance` — the analytic squeeze: if `x` is eventually
  no-resonant (`ε_m ≤ frac(s_m)`), the boundary term is squeezed between `0` and the
  vanishing majorant `tendsto_boundary_majorant`, so `→ 0`.
* the measure side (`ENNReal` summability of `Σ volume(W_m)` + `measure_limsup_eq_zero`) gives
  a.e. eventual no-resonance — remaining, bean `qou-a0li`.

## Base ring (§7c)

Archimedean throughout (`ℝ`): `Real.log`, `atTop` limits, Lebesgue `volume`.

-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit; docs/coordination/dilog-part-b-cusp-attack.md; bean qou-a0li

Archimedean step: T3 `bdry_tendsto_of_eventually_no_resonance`. The remaining 3 statement(s) of this file are one per module in the `DilogPartBAEFinal/` chain; import `QOU.Transcendental.MassTheory.DilogPartBAEFinal.AeBdryTendstoZero` for all of them.

-/

namespace QOU.Archimedean
open _root_.DilogPartBBoundarySeed

open Filter Topology MeasureTheory
open scoped ENNReal

theorem epsBC_pos (m : ℕ) : 0 < epsBC m := by unfold epsBC; positivity

/-- **Analytic squeeze — eventual no-resonance ⇒ boundary term vanishes.**  For `x ∈ (0,1)`, if
    `ε_m ≤ frac(s_m)` eventually (the no-resonance condition), the branch-index boundary term
    `(q_m − 1)·(−log(1 − x·q_m^{⌊s_m⌋})) → 0`.  It is squeezed between `0` (from `q_m > 1` and
    `0 < δ_m ≤ 1`) and the vanishing majorant `(q_m−1)·(−log((ε_m/4)(q_m−1)))`
    (`tendsto_boundary_majorant`), using `branch_gap_lower_of_fract` for `δ_m ≥ (ε_m/4)(q_m−1)`. -/
theorem bdry_tendsto_of_eventually_no_resonance {x : ℝ} (hx0 : 0 < x)
    (hev : ∀ᶠ m in atTop,
      epsBC m ≤ brS x (qSeqBC m) - (Nat.floor (brS x (qSeqBC m)) : ℝ)) :
    Tendsto (fun m : ℕ => (qSeqBC m - 1) *
        (-Real.log (1 - x * qSeqBC m ^ Nat.floor (brS x (qSeqBC m))))) atTop (𝓝 0) := by
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds
    tendsto_boundary_majorant ?_ ?_
  · filter_upwards [hev] with m hm
    have hq1 := one_lt_qSeqBC m
    have hgap := branch_gap_lower_of_fract hx0 hq1 (qSeqBC_le_two m) (epsBC_pos m) hm
    have hlbpos : 0 < epsBC m / 4 * (qSeqBC m - 1) :=
      mul_pos (div_pos (epsBC_pos m) (by norm_num)) (by linarith)
    have hδpos : 0 < 1 - x * qSeqBC m ^ Nat.floor (brS x (qSeqBC m)) := by linarith [hgap]
    have hxqpos : 0 < x * qSeqBC m ^ Nat.floor (brS x (qSeqBC m)) :=
      mul_pos hx0 (pow_pos (by linarith) _)
    have hlog : Real.log (1 - x * qSeqBC m ^ Nat.floor (brS x (qSeqBC m))) ≤ 0 :=
      Real.log_nonpos hδpos.le (by linarith)
    exact mul_nonneg (by linarith) (by linarith)
  · filter_upwards [hev] with m hm
    have hq1 := one_lt_qSeqBC m
    have hgap := branch_gap_lower_of_fract hx0 hq1 (qSeqBC_le_two m) (epsBC_pos m) hm
    have hlbpos : 0 < epsBC m / 4 * (qSeqBC m - 1) :=
      mul_pos (div_pos (epsBC_pos m) (by norm_num)) (by linarith)
    have hlogle : Real.log (epsBC m / 4 * (qSeqBC m - 1))
        ≤ Real.log (1 - x * qSeqBC m ^ Nat.floor (brS x (qSeqBC m))) :=
      Real.log_le_log hlbpos hgap
    exact mul_le_mul_of_nonneg_left (by linarith) (by linarith)

/-- The resonance window at step `m`: `W_m = {x ∈ (0,1) : frac(s_m) < ε_m}`. -/
def resWindow (m : ℕ) : Set ℝ :=
  {x : ℝ | x ∈ Set.Ioo (0 : ℝ) 1 ∧ brS x (qSeqBC m) - (Nat.floor (brS x (qSeqBC m)) : ℝ) < epsBC m}


end QOU.Archimedean
