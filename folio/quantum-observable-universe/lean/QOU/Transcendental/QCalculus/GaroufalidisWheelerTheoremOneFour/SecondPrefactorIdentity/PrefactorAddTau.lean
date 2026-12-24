/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SecondPrefactorIdentity.PrefactorAddOne

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `prefactor_add_tau`

The second identity between the prefactors and the residues, and the Wronskian continued in `z`.

Archimedean step: T3 `prefactor_add_tau`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant U ULocus fSol phi qPochFin wronskian)

open MathlibExt.QPochhammerTheta

variable {n : ℕ}

theorem prefactor_add_tau {τ : ℂ} (h : 0 < τ.im) (j : Fin (n + 1)) (z : ℂ) (p : Param n) : prefactor j (z + τ) p τ = e τ / b τ p j * prefactor j z p τ := by
  have hb : b τ p j ≠ 0 := by rw [← e_shiftB]; exact e_ne_zero _
  have hz := e_ne_zero z
  have hq := e_ne_zero τ
  unfold prefactor
  rw [e_add, show (e τ)⁻¹ * b τ p j * (e z * e τ) = e τ * ((e τ)⁻¹ * b τ p j * e z) by ring, mul_comm (e z) (e τ),
    jacobiTheta_mul_q (mul_ne_zero (mul_ne_zero (inv_ne_zero hq) hb) hz) hq (norm_e_lt h), jacobiTheta_mul_q hz hq (norm_e_lt h)]
  field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
