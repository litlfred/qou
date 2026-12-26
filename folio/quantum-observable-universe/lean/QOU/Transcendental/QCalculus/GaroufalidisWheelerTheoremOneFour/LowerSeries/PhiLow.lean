/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerSeries.TermFactorDual

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `phi_low`

The solutions for `|q| > 1` are the dual series at `q⁻¹`.

Archimedean step: T3 `phi_low`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant phi)

open MathlibExt.QPochhammerTheta

variable {n : ℕ}

theorem phi_low {τ t : ℂ} (p : Param n) (ht : ‖t * ∏ i, a p i / b τ p i‖ < 1) (j : Fin (n + 1)) :
    phi (fun i => e τ * a p i / b τ p j) (fun i => e τ * b τ p (j.succAbove i) / b τ p j) (e τ) t =
      qhCont (dualNodeParam (a (inverseParam τ p)) (b (-τ) (inverseParam τ p)) (e (-τ)) j t) := by
  have hb := b_ne τ p j
  rw [qhCont_eq_qhSeries (by simp only [dualNodeParam]; rwa [prod_ratio]), qhSeries]
  unfold phi
  refine tsum_congr fun k => ?_
  rw [← Finset.prod_congr rfl fun l _ => termFactor_dual τ t p j l, prod_nodeParam, upperTerm, mul_comm]
  congr 1
  simp only [prod_qPochFin]
  rw [Finset.prod_comm (s := Finset.range k)]
  simp only [Finset.prod_div_distrib]
  congr 1
  rw [Fin.prod_univ_succAbove _ j, mul_div_cancel_right₀ _ hb, mul_comm]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
