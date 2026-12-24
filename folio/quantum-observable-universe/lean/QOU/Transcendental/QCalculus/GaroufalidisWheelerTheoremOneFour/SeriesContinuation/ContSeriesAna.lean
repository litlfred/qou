/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesContinuation.AnCoord

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `contSeries_ana`

Continuation of the `q`-hypergeometric series in its argument, by the `q`-difference equation.

Archimedean step: T3 `contSeries_ana`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

theorem contSeries_ana (N : ℕ) : ∀ {w : SeriesParam ι}, SeriesOK w → ArgOK w → ‖w.1‖ * ‖w.2.2.2‖ ^ N < 1 → MultiAnalytic (contSeries N) w := by
  obtain ⟨a1, a2, a3, a4⟩ := an_coord (ι := ι)
  induction N with
  | zero => intro w h _ ht; exact qhSeries_ana h (by simpa using ht)
  | succ N ih =>
    intro w h h' ht
    have h1 : 1 - w.1 ≠ 0 := sub_ne_zero.2 fun h2 => h' 0 (by rw [pow_zero, mul_one, ← h2])
    have hqi : AnalyticAt ℂ (fun w : SeriesParam ι => (w.2.2.2)⁻¹) w := (a2 w).inv h.1
    have pa := fun s => prodPoly_ana (b := fun w : SeriesParam ι => w.2.1) (x := w) (fun i => .of_analyticAt (a3 i w)) s
    have basePoint := fun s => prodPoly_ana (b := fun w : SeriesParam ι => w.2.2.1) (x := w) (fun i => .of_analyticAt (a4 i w)) s
    refine MultiAnalytic.div (MultiAnalytic.sub (MultiAnalytic.sum _ fun s _ => (basePoint s).mul (.of_analyticAt (hqi.pow s))) (MultiAnalytic.sum _ fun s _ => ?_))
      ((MultiAnalytic.const 1).sub (.of_analyticAt (a1 w))) h1
    refine (((basePoint (s + 1)).mul (.of_analyticAt (hqi.pow (s + 1)))).sub ((MultiAnalytic.of_analyticAt (a1 w)).mul (pa (s + 1)))).mul ?_
    refine (ih (shiftParam_ok h (s + 1)) (h'.sh (s + 1)) (norm_shiftParam s N h.2.1 ht)).comp (φ := fun w : SeriesParam ι => shiftParam w (s + 1)) ?_ rfl
    exact (((a2 w).pow (s + 1)).mul (a1 w)).prod analyticAt_snd

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
