import QOU.Transcendental.Bridges.Periods.PeriodTranscendence.PiBorromeanAlgIndepCutIff
import QOU.Core.PeriodTranscendenceCuts
import QOU.Transcendental.Bridges.Periods.ClausenPiThird
import QOU.Transcendental.Bridges.Periods.Pi
import Mathlib.RingTheory.AlgebraicIndependent.Transcendental
import Mathlib.RingTheory.Algebraic.Integral

/-!
# `PeriodTranscendence`, step 3 of 3: `cdtCut_iff`

Split from `QOU.Transcendental.Bridges.Periods.PeriodTranscendence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cdtCut_iff
-/


namespace QOU.Transcendental.Bridges.Periods.PeriodTranscendence

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.AlternatingSeriesStep
open QOU.Core.PeriodConjectureCuts QOU.Core.PeriodTranscendenceCuts QOU.Core.ConjectureCutForms
open QOU.Core.OddPowerStep
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.ConjectureCutRealisation QOU.Transcendental.Volumes
open QOU.Transcendental.Bridges.Periods.Catalan QOU.Transcendental.Bridges.Periods.ClausenPiThird
open QOU.Transcendental.Bridges.Periods.Pi


/-- **CDT, cut form ⇔ real form** (`1, π², S` linearly independent over `ℚ`). -/
theorem cdtCut_iff :
    CDTCut ↔ LinearIndependent ℚ ![(1 : ℝ), Real.pi ^ 2, value clausenThirdStep] := by
  have h : ∀ i, (![piCut, clausenThirdCut] i).Located := fun i => by
    fin_cases i
    · exact piCut_located
    · exact clausenThirdCut_located
  have hx := realiseTuple_pair piCut clausenThirdCut h
  have key : ∀ a b c : ℚ, evalR (cdtForm a b c) (realiseTuple ![piCut, clausenThirdCut] h) =
      (a : ℝ) + b * Real.pi ^ 2 + c * value clausenThirdStep := by
    intro a b c
    rw [hx, pi_eq_value]
    simp [evalR, cdtForm]
    rfl
  rw [Fintype.linearIndependent_iff]
  unfold CDTCut
  simp only [polyApart_iff _ _ h, key, Fin.sum_univ_three, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Rat.smul_def]
  constructor
  · intro H g hg i
    by_contra hne
    have : (g 0, g 1, g 2) ≠ (0, 0, 0) := by
      intro h0
      simp only [Prod.mk.injEq] at h0
      fin_cases i <;> simp_all
    exact H _ _ _ this (by linarith [hg])
  · intro H a b c habc h0
    have := H ![a, b, c] (by simpa using h0)
    apply habc
    simp only [Prod.mk.injEq]
    exact ⟨by simpa using this 0, by simpa using this 1, by simpa using this 2⟩


end QOU.Transcendental.Bridges.Periods.PeriodTranscendence
