/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ResidueSeries.StepTauTendsto

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `stepOne_eq`

The state integral equals the series of its residues.

Archimedean step: T3 `stepOne_eq`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

theorem stepOne_eq {z τ : ℂ} {A B : ι → ℂ} (h : 0 < τ.im) (hB : GenericLower B τ) (j : ι) (l : ℕ) :
    stepOne z A B τ j l = e ((z + ∑ i, (A i - B i)) / τ) *
      ∏ i, (1 - e (-((polePoint B τ j + A i) / τ) + l * (-1 / τ))) / (1 - e (-((polePoint B τ j + B i) / τ) + l * (-1 / τ))) := by
  have hesum : e ((∑ i, (A i - B i)) / τ) = ∏ i, e ((A i - B i) / τ) := by
    unfold QOU.QCalculus.GaroufalidisWheelerSlash.e; rw [Finset.sum_div, Finset.mul_sum, exp_sum]
  rw [stepOne, add_div z, e_add, hesum, mul_assoc (e (z / τ)) (∏ i, e ((A i - B i) / τ)), ← Finset.prod_mul_distrib]
  congr 1
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [show -((polePoint B τ j + A i) / τ) + l * (-1 / τ) = -((polePoint B τ j + A i + l) / τ) by ring,
    show -((polePoint B τ j + B i) / τ) + l * (-1 / τ) = -((polePoint B τ j + B i + l) / τ) by ring,
    show (A i - B i) / τ = (polePoint B τ j + A i + l) / τ - (polePoint B τ j + B i + l) / τ by ring, e_neg, e_neg, e_sub]
  have hB' := polePoint_e' h.ne' hB i j l
  have h1 := e_ne_zero ((polePoint B τ j + A i + l) / τ)
  have h2 := e_ne_zero ((polePoint B τ j + B i + l) / τ)
  have h3 := sub_ne_zero.2 hB'.symm
  have h4 : 1 - (e ((polePoint B τ j + B i + l) / τ))⁻¹ ≠ 0 := by
    rw [sub_ne_zero, ne_comm, inv_ne_one]; exact hB'
  have h5 := sub_ne_zero.2 hB'
  field_simp
  ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
