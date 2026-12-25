/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovedSwap.SplitIntegralNAna

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `splitIntegralN_eq`

The state integral times this product, on both half planes.

Archimedean step: T3 `splitIntegralN_eq`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem splitIntegralN_eq [Nonempty ι] (N : ℕ) {p : StateParam ι} (h : OffTruePoles p) (hp : p.2.im ≠ 0) : splitIntegralN N p.1 p.2 = splitIntegral p.1 p.2 * poleKiller N p := by
  have hτ : p.2 ≠ 0 := by intro h0; rw [h0] at hp; simp at hp
  rcases lt_or_gt_of_ne hp with h1 | h1
  · have hi : 0 < (swapPeriods p).2.im := by
      simp only [swapPeriods]; rw [inv_im]; exact div_pos (by linarith) (normSq_pos.2 hτ)
    simp only [splitIntegralN, splitIntegral, if_neg (not_lt.2 h1.le)]
    rw [upperIntegralN_eq N hi (h.sw hτ).not_tr, poleKiller_swapPeriods N hτ]; ring
  · simp only [splitIntegralN, splitIntegral, if_pos h1]
    exact upperIntegralN_eq N h1 h.not_tr

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
