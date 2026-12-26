/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDuality.LowerWronskInv

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `swap_core`

The self-duality of the equation (Proposition 3.1), and the exchange of the periods.

Archimedean step: T3 `swap_core`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

open MathlibExt.QPochhammerTheta

variable {n : ℕ}

/-- the two sides of the exchange of the periods, in terms of the solutions at `q⁻¹` -/
theorem swap_core {z z' τ τ' : ℂ} (h : τ.im < 0) (h' : τ'.im < 0) {p p' : Param n} (hr : RegularStrip z p τ) (hE : PrefactorRegular z p τ) (hr' : RegularStrip z' p' τ') (hE' : PrefactorRegular z' p' τ')
    (d : Fin (n + 1) → ℂ) {G : Fin (n + 1) → Fin (n + 1) → ℂ}
    (hG : ∀ i l, G i l = nodeWeight (b τ' p') 0 / nodeWeight (b τ p) 0 * entry (inverseWronsk z' p' τ' * scale d * Ring.inverse (inverseWronsk z p τ) * inverseRat z p τ) l i) :
    ofEntries G * Ring.inverse (ratMatrix z' p' τ') = lowerWronsk z p τ * scale d * Ring.inverse (lowerWronsk z' p' τ') := by
  rw [inverse_eq_of_mul_eq_one (lowerWronsk_inv h' hr' hE'), ← mul_assoc, lowerWronsk_dual h hr hE]
  congr 1
  rw [← mul_assoc, mul_assoc _ (scale _) (scale d), scale_mul, mul_assoc _ (scale _) (scale _), scale_mul]
  refine ext_entry fun i l => ?_
  rw [entry_ofEntries, hG, mul_assoc _ (Ring.inverse _), ← entry_transp, transp_mul, transp_mul (inverseWronsk z' p' τ'), transp_scale, ← mul_assoc, entry_mul, entry_mul, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [entry_mul_scale, entry_mul_scale]
  have := dualitySign_mul (R := ℂ) k
  linear_combination (-(entry (transp (Ring.inverse (inverseWronsk z p τ) * inverseRat z p τ)) i k * d k * entry (transp (inverseWronsk z' p' τ')) k l * nodeWeight (b τ' p') 0 / nodeWeight (b τ p) 0)) * this

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
