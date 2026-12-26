/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovedSwap.OffTruePolesNNotTr

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `splitIntegralN_ana`

The state integral times this product, on both half planes.

Archimedean step: T3 `splitIntegralN_ana`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- the state integral times `poleKiller N`, on both half planes -/
noncomputable def splitIntegralN (N : ℕ) (x : LineParam ι) (τ : ℂ) : ℂ := if 0 < τ.im then upperIntegralN N (x, τ) else τ * upperIntegralN N (swapPeriods (x, τ))

theorem splitIntegralN_ana [Nonempty ι] {N : ℕ} {p : StateParam ι} (h : OffTruePolesN N p) (hp : p.2.im ≠ 0) : MultiAnalytic (fun q : StateParam ι => splitIntegralN N q.1 q.2) p := by
  have hτ : p.2 ≠ 0 := by intro h0; rw [h0] at hp; simp at hp
  have hc : ContinuousAt (fun q : StateParam ι => q.2.im) p := by fun_prop
  rcases lt_or_gt_of_ne hp with h1 | h1
  · have hi : 0 < (swapPeriods p).2.im := by
      simp only [swapPeriods]; rw [inv_im]; exact div_pos (by linarith) (normSq_pos.2 hτ)
    have h2 : MultiAnalytic (fun q : StateParam ι => q.2 * upperIntegralN N (swapPeriods q)) p :=
      (MultiAnalytic.of_analyticAt analyticAt_snd).mul ((upperIntegralN_ana N hi (h.sw hτ).not_tr).comp (swapPeriods_an hτ) rfl)
    refine h2.congr ?_
    filter_upwards [hc.eventually (gt_mem_nhds h1)] with q hq
    simp only [splitIntegralN, if_neg (not_lt.2 hq.le)]
  · refine (upperIntegralN_ana N h1 h.not_tr).congr ?_
    filter_upwards [hc.eventually (lt_mem_nhds h1)] with q hq
    simp only [splitIntegralN, if_pos hq]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
