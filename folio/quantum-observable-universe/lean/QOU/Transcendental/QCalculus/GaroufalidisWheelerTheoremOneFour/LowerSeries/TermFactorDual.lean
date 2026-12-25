/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerSeries.ProdRatio

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `termFactor_dual`

The solutions for `|q| > 1` are the dual series at `q⁻¹`.

Archimedean step: T3 `termFactor_dual`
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

/-- the terms of the series at `q` are those of the dual series at `q⁻¹` -/
theorem termFactor_dual (τ t : ℂ) (p : Param n) (j : Fin (n + 1)) (l : ℕ) :
    termFactor (nodeParam (a p) (b τ p) (e τ) j t) l = termFactor (dualNodeParam (a (inverseParam τ p)) (b (-τ) (inverseParam τ p)) (e (-τ)) j t) l := by
  have h0 := e_ne_zero τ
  have flip : ∀ X : ℂ, X ≠ 0 → 1 - X * e τ ^ l = -(X * e τ ^ l) * (1 - X⁻¹ * (e τ)⁻¹ ^ l) := fun X hX => by
    rw [inv_pow]; have := pow_ne_zero l h0; field_simp; ring
  simp only [termFactor, nodeParam, dualNodeParam]
  rw [prod_ratio, mul_assoc, ← Finset.prod_mul_distrib]
  congr 1
  refine Finset.prod_congr rfl fun i _ => ?_
  have h1 := a_ne p i; have h2 := b_ne τ p i; have h3 := b_ne τ p j
  rw [flip _ (div_ne_zero (mul_ne_zero h0 h1) h3), flip _ (div_ne_zero (mul_ne_zero h0 h2) h3), a_inverseParam, b_inverseParam, b_inverseParam, e_neg,
    show (e τ * a p i / b τ p j)⁻¹ = (e τ ^ 2)⁻¹ * b τ p j / ((e τ)⁻¹ * a p i) by field_simp,
    show (e τ * b τ p i / b τ p j)⁻¹ = (e τ)⁻¹ * ((e τ ^ 2)⁻¹ * b τ p j) / ((e τ ^ 2)⁻¹ * b τ p i) by field_simp, mul_div_mul_comm]
  congr 1
  have := pow_ne_zero l h0
  field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
