/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ScalarFormulas.PrefactorNonzeroSw

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `invScalar_eq`

The two scalar functions whose shifts give the cocycle of `S` and its inverse.

Archimedean step: T3 `invScalar_eq`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem invScalar_eq {z τ : ℂ} {p : Param n} (h : 0 < τ.im) (hr : RegularStrip z p τ) (hE : PrefactorNonzero z p τ) :
    invScalar z p τ = ∑ j, diagWeight τ j * prefactor j z p τ * nodeWeight (b (-1 / τ) (τ⁻¹ • p)) j / prefactor j (z / τ) (τ⁻¹ • p) (-1 / τ) *
      (qhCont (nodeParam (a p) (b τ p) (e τ) j (e z)) * qhCont (dualNodeParam (a (τ⁻¹ • p)) (b (-1 / τ) (τ⁻¹ • p)) (e (-1 / τ)) j (e (z / τ)))) := by
  rw [invScalar, stateIntegral_eq_residueSum h hr, residueSum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [seriesTau_eq, seriesOne_eq (im_swapPeriods h), ← mul_assoc]
  congr 1
  have h1 := pre_one h hr.nr hr.zl j
  have h2 := poleResidue_ne (z := z) h hr.nr 0
  have h3 := hE.sw h hr j
  rw [div_mul_eq_mul_div, div_eq_div_iff h2 h3, h1]
  simp only [integralPoint]; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
