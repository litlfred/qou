import QOU.Core.PeriodConjectureCuts
import QOU.Transcendental.Realisation.ConjectureCutRealisation
import QOU.Transcendental.Realisation.ConjectureCutRealisation.CutsConvergeIff
import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements

/-!
# QOU.Transcendental.Bridges.Periods.Catalan — `catalanConstant` names the Catalan cut

Naming bridge (Periods family; governing conjecture Grothendieck–Kontsevich–Zagier).
Only another bridge or the root imports this file.

Human statement: *Catalan's constant `G = Σ (−1)ⁿ/(2n+1)²` is the real point of
the located cut of its rational partial sums* (`catalanConstant_eq_value`), and
consequently *the cut statement "the Catalan cut contains no rational" is the
same as "`8G` is irrational"* (`borromeanVolumeIrrationalCut_iff`).

The cut form is the primary statement (owner's tap 2026-12-04 21:01Z); the
real-number form `BorromeanVolumeIrrational` is its proved-equivalent view. Both
are open; nothing assumes either.

Archimedean step: T2 catalanConstant_eq_value

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Periods.Catalan

open QOU.Core.ArchimedeanStep QOU.Core.AlternatingSeriesStep QOU.Core.PeriodConjectureCuts
open QOU.Core.ConjectureCutForms QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.ConjectureCutRealisation QOU.Transcendental.Volumes
open Filter Finset

/-- **Bridge.** Catalan's constant is the value of the Catalan cut. -/
theorem catalanConstant_eq_value : catalanConstant = value catalanStep := by
  have h1 := catalan_summable.hasSum.tendsto_sum_nat
  have h2 := tendsto_realise catalanStep
  have h3 : (fun n => (catalanStep.realStage n : ℝ)) =
      fun n => ∑ k ∈ range n, (-1 : ℝ) ^ k / ((2 * (k : ℝ) + 1) ^ 2) := by
    funext n
    rw [catalanStep, altStep_realStage]
    push_cast
    refine sum_congr rfl fun k _ => ?_
    simp [catalanTerm, div_eq_mul_inv]
  rw [h3] at h2
  exact tendsto_nhds_unique h1 h2

/-- **The cut form is the old form.** -/
theorem borromeanVolumeIrrationalCut_iff :
    BorromeanVolumeIrrationalCut ↔ BorromeanVolumeIrrational := by
  rw [borromeanVolumeIrrational_iff, catalanConstant_eq_value]
  exact isIrrationalCut_iff catalanCut catalanCut_located

end QOU.Transcendental.Bridges.Periods.Catalan
