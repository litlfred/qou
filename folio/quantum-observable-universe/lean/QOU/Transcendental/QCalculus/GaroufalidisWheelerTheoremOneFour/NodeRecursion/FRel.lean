/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesDuality.Dual
import QCalculus.GaroufalidisWheelerCocycleEntries

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `f_rel`

The recursion of the node sums in the shift of the argument.

Archimedean step: T3 `f_rel`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

variable {a b : ι → ℂ} {q : ℂ}

/-- the difference equation, the same for all nodes -/
theorem f_rel (h : GenericParam a b q) (j : ι) {t : ℂ} (ht : ∀ n : ℕ, t * q ^ n ≠ 1) :
    ∑ s ∈ Finset.range (Fintype.card ι + 1), diffCoef a b q s t * ((q / b j) ^ s * qhCont (nodeParam a b q j (q ^ s * t))) = 0 := by
  have h1 := qhCont_rel (h.fw j t) ht
  have e1 : ∀ (c : ι → ℂ) s, (prodPoly fun i => q * c i / b j).coeff s = (q / b j) ^ s * (prodPoly c).coeff s := fun c s => by
    rw [← prodPoly_smul]; congr 2; exact congrArg _ (funext fun i => by ring)
  have h2 : ∑ s ∈ Finset.range (Fintype.card ι + 1), (prodPoly (nodeParam a b q j t).2.2.1).coeff s * ((nodeParam a b q j t).2.2.2⁻¹) ^ s = 0 := by
    rw [← prodPoly_eval_sum]
    refine Finset.prod_eq_zero (Finset.mem_univ j) ?_
    simp only [nodeParam]; have := h.b0 j; have := h.q0; field_simp; ring
  rw [h2, zero_sub] at h1
  simp only [nodeParam, e1] at h1
  rw [Finset.sum_range_succ', diffCoef_zero, pow_zero, pow_zero, one_mul, one_mul, nodeParam, h1, ← sub_eq_add_neg, sub_eq_zero]
  refine Finset.sum_congr rfl fun s _ => ?_
  simp only [diffCoef, shiftParam, nodeParam]; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
