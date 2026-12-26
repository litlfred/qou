/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PeriodSwap.SwapPeriodsAn

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `splitIntegral_ana`

Exchange of the periods, and the continuation to the lower half plane.

Archimedean step: T3 `splitIntegral_ana`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem splitIntegral_ana [Nonempty ι] {p : StateParam ι} (h : OffTruePoles p) (hp : p.2.im ≠ 0) : MultiAnalytic (fun q : StateParam ι => splitIntegral q.1 q.2) p := by
  have hτ : p.2 ≠ 0 := by intro h0; rw [h0] at hp; simp at hp
  have hc : ContinuousAt (fun q : StateParam ι => q.2.im) p := by fun_prop
  rcases lt_or_gt_of_ne hp with h1 | h1
  · have hi : 0 < (swapPeriods p).2.im := by
      simp only [swapPeriods]; rw [inv_im]; exact div_pos (by linarith) (normSq_pos.2 hτ)
    have h2 : MultiAnalytic (fun q : StateParam ι => q.2 * upperIntegral (swapPeriods q)) p :=
      (MultiAnalytic.of_analyticAt analyticAt_snd).mul ((upperIntegral_ana hi (h.sw hτ).not_tr).comp (swapPeriods_an hτ) rfl)
    refine h2.congr ?_
    filter_upwards [hc.eventually (gt_mem_nhds h1)] with q hq
    simp only [splitIntegral, if_neg (not_lt.2 hq.le)]
  · refine (upperIntegral_ana h1 h.not_tr).congr ?_
    filter_upwards [hc.eventually (lt_mem_nhds h1)] with q hq
    simp only [splitIntegral, if_pos hq]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
