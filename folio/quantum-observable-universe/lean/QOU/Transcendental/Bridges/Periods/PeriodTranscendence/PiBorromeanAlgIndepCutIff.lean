import QOU.Transcendental.Bridges.Periods.PeriodTranscendence
import QOU.Core.PeriodTranscendenceCuts
import QOU.Transcendental.Bridges.Periods.ClausenPiThird
import QOU.Transcendental.Bridges.Periods.Pi
import Mathlib.RingTheory.AlgebraicIndependent.Transcendental
import Mathlib.RingTheory.Algebraic.Integral

/-!
# `PeriodTranscendence`, step 2 of 3: `piBorromeanAlgIndepCut_iff`

Split from `QOU.Transcendental.Bridges.Periods.PeriodTranscendence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 piBorromeanAlgIndepCut_iff
-/


namespace QOU.Transcendental.Bridges.Periods.PeriodTranscendence

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.AlternatingSeriesStep
open QOU.Core.PeriodConjectureCuts QOU.Core.PeriodTranscendenceCuts QOU.Core.ConjectureCutForms
open QOU.Core.OddPowerStep
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.ConjectureCutRealisation QOU.Transcendental.Volumes
open QOU.Transcendental.Bridges.Periods.Catalan QOU.Transcendental.Bridges.Periods.ClausenPiThird
open QOU.Transcendental.Bridges.Periods.Pi


/-- **GKZ two-period, `π` and `G`: cut form ⇔ real form.** -/
theorem piBorromeanAlgIndepCut_iff :
    PiBorromeanAlgIndepCut ↔ AlgebraicIndependent ℚ ![Real.pi, catalanConstant] := by
  have h : ∀ i, (![piCut, catalanCut] i).Located := fun i => by
    fin_cases i
    · exact piCut_located
    · exact catalanCut_located
  rw [PiBorromeanAlgIndepCut, algIndepCuts_iff _ h, realiseTuple_pair, pi_eq_value,
    catalanConstant_eq_value]
  rfl


end QOU.Transcendental.Bridges.Periods.PeriodTranscendence
