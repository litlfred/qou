/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.NodeRecursion.FRel

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `nodeSum_rel`

The recursion of the node sums in the shift of the argument.

Archimedean step: T3 `nodeSum_rel`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

variable {a b : ι → ℂ} {q : ℂ}

theorem nodeSum_rel [DecidableEq ι] (h : GenericParam a b q) (m : ℕ) {t : ℂ} (ht : ∀ n : ℕ, t * q ^ n ≠ 1) :
    ∑ s ∈ Finset.range (Fintype.card ι + 1), diffCoef a b q s (q ^ m * t) * nodeSum a b q (m + s) t = 0 := by
  simp only [nodeSum, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_eq_zero fun j _ => ?_
  have h1 := f_rel h j (t := q ^ m * t) fun n => by have := ht (m + n); rw [pow_add] at this; intro h2; exact this (by rw [← h2]; ring)
  calc _ = nodeWeight b j * (q / b j) ^ m * qhCont (dualNodeParam a b q j t) * ∑ s ∈ Finset.range (Fintype.card ι + 1),
        diffCoef a b q s (q ^ m * t) * ((q / b j) ^ s * qhCont (nodeParam a b q j (q ^ s * (q ^ m * t)))) := by
        rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun s _ => ?_
        rw [show q ^ (m + s) * t = q ^ s * (q ^ m * t) by ring, pow_add (q / b j)]; ring
    _ = 0 := by rw [h1, mul_zero]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
