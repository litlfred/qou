import QOU.Core.PeriodTranscendenceCuts
import QOU.Transcendental.Bridges.Periods.ClausenPiThird
import QOU.Transcendental.Bridges.Periods.Pi
import Mathlib.RingTheory.AlgebraicIndependent.Transcendental
import Mathlib.RingTheory.Algebraic.Integral

/-!
# QOU.Transcendental.Bridges.Periods.PeriodTranscendence — GKZ cut forms mean what they say

Naming bridge (Periods family). Only another bridge or the root imports this file.

Human statements, each "the cut form (primary, owner's tap 2026-12-04 21:01Z)
is the same as the real-number form":
* `figureEightVolumeTranscendentalCut_iff`: `Vol(4₁) = 2 Cl₂(π/3)` is transcendental;
* `borromeanVolumeTranscendentalCut_iff`: `Vol(Borromean) = 8G` is transcendental;
* `piFigureEightAlgIndepCut_iff`, `piBorromeanAlgIndepCut_iff`: `π` and `S`
  (resp. `G`) are algebraically independent over `ℚ`, where `Vol(4₁) = √3·S`
  and `Vol(Borromean) = 8G`;
* `cdtCut_iff`: `1, π², S` are `ℚ`-linearly independent (CDT, literature).

All are open except CDT, which is a published theorem not formalized here; none
is assumed.

Archimedean step: T2 clausenPiThird_eq

No `sorry`, no axiom, no empirical input.

Archimedean step: T3 `piFigureEightAlgIndepCut_iff`. The remaining 2 statement(s) of this file are one per module in the `PeriodTranscendence/` chain; import `QOU.Transcendental.Bridges.Periods.PeriodTranscendence.CdtCutIff` for all of them.

-/

namespace QOU.Transcendental.Bridges.Periods.PeriodTranscendence

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.AlternatingSeriesStep
open QOU.Core.PeriodConjectureCuts QOU.Core.PeriodTranscendenceCuts QOU.Core.ConjectureCutForms
open QOU.Core.OddPowerStep
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.ConjectureCutRealisation QOU.Transcendental.Volumes
open QOU.Transcendental.Bridges.Periods.Catalan QOU.Transcendental.Bridges.Periods.ClausenPiThird
open QOU.Transcendental.Bridges.Periods.Pi

/-- Multiplying by a nonzero algebraic real keeps transcendence. -/
theorem transcendental_mul_iff {y z : ℝ} (hy : y ≠ 0) (hyalg : IsAlgebraic ℚ y) :
    Transcendental ℚ (y * z) ↔ Transcendental ℚ z := by
  unfold Transcendental
  constructor
  · intro h hz; exact h (hyalg.mul hz)
  · intro h hyz
    exact h (hyalg.of_mul (mem_nonZeroDivisors_of_ne_zero hy) hyz)

theorem isAlgebraic_sqrt_three : IsAlgebraic ℚ (√3 : ℝ) := by
  refine ⟨Polynomial.X ^ 2 - Polynomial.C 3, ?_, ?_⟩
  · intro h
    have := congrArg (Polynomial.eval 0) h
    simp at this
  · simp [Real.sq_sqrt (show (0 : ℝ) ≤ 3 by norm_num)]

theorem algIndepCuts_single_iff (c : Cut ℚ) (hc : c.Located) :
    AlgIndepCuts ![c] ↔ Transcendental ℚ (realise c hc) := by
  have hc' : ∀ i, (![c] i).Located := fun i => by fin_cases i; exact hc
  rw [algIndepCuts_iff _ hc', algebraicIndependent_unique_type_iff]
  rfl

/-- **`Vol(4₁)` transcendental, cut form ⇔ real form.** -/
theorem figureEightVolumeTranscendentalCut_iff :
    FigureEightVolumeTranscendentalCut ↔ Transcendental ℚ volFigureEightSeries := by
  rw [FigureEightVolumeTranscendentalCut, algIndepCuts_single_iff _ clausenThirdCut_located,
    volFigureEightSeries_eq, transcendental_mul_iff (by positivity) isAlgebraic_sqrt_three]
  rfl

/-- **`Vol(Borromean)` transcendental, cut form ⇔ real form.** -/
theorem borromeanVolumeTranscendentalCut_iff :
    BorromeanVolumeTranscendentalCut ↔ Transcendental ℚ volBorromeanSeries := by
  have h8 : IsAlgebraic ℚ (8 : ℝ) := by
    simpa using isAlgebraic_algebraMap (R := ℚ) (A := ℝ) 8
  rw [BorromeanVolumeTranscendentalCut, algIndepCuts_single_iff _ catalanCut_located,
    volBorromeanSeries, catalanConstant_eq_value,
    transcendental_mul_iff (by norm_num) h8]
  rfl

theorem realiseTuple_pair (c d : Cut ℚ) (h : ∀ i, (![c, d] i).Located) :
    realiseTuple ![c, d] h = ![realise c (h 0), realise d (h 1)] := by
  funext i; fin_cases i <;> rfl

/-- **GKZ two-period, `π` and `S`: cut form ⇔ real form.** -/
theorem piFigureEightAlgIndepCut_iff :
    PiFigureEightAlgIndepCut ↔ AlgebraicIndependent ℚ ![Real.pi, value clausenThirdStep] := by
  have h : ∀ i, (![piCut, clausenThirdCut] i).Located := fun i => by
    fin_cases i
    · exact piCut_located
    · exact clausenThirdCut_located
  rw [PiFigureEightAlgIndepCut, algIndepCuts_iff _ h, realiseTuple_pair, pi_eq_value]
  rfl


end QOU.Transcendental.Bridges.Periods.PeriodTranscendence
