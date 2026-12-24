/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ScalarFormulas.InvScalarEq

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `cocycleScalar_eq`

The two scalar functions whose shifts give the cocycle of `S` and its inverse.

Archimedean step: T3 `cocycleScalar_eq`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem cocycleScalar_eq {z τ : ℂ} {p : Param n} (h : 0 < τ.im) (hr : RegularStrip z p τ) (hE : PrefactorNonzero z p τ) :
    cocycleScalar z p τ = ∑ j, prefactor j (z / τ) (τ⁻¹ • p) (-1 / τ) * nodeWeight (b τ p) j / (diagWeight τ j * prefactor j z p τ) *
      (qhCont (nodeParam (a (τ⁻¹ • p)) (b (-1 / τ) (τ⁻¹ • p)) (e (-1 / τ)) j (e (z / τ))) * qhCont (dualNodeParam (a p) (b τ p) (e τ) j (e z))) := by
  rw [cocycleScalar, stateIntegral_eq_residueSum h hr.dual, residueSum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [seriesTau_dual, seriesOne_dual (im_swapPeriods h), ← mul_assoc, mul_comm (qhCont (dualNodeParam _ _ _ _ _))]
  congr 1
  have h1 := pre_two h hr.nr hr.zl j
  have h2 := poleResidue_ne (z := dualArg τ p z) h hr.dual.nr 0
  have h3 := mul_ne_zero (diagWeight_ne (im_swapPeriods h) j) (hE j)
  rw [div_mul_eq_mul_div, div_eq_div_iff h2 h3, h1]
  simp only [integralPoint]; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
