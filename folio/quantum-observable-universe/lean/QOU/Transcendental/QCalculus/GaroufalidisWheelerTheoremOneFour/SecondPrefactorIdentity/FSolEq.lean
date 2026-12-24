/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SecondPrefactorIdentity.PrefactorAddNat

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `fSol_eq`

The second identity between the prefactors and the residues, and the Wronskian continued in `z`.

Archimedean step: T3 `fSol_eq`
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

/-- the Wronskian, continued to all `z` -/
noncomputable def wronskCont (z : ℂ) (p : Param n) (τ : ℂ) : Module.End ℂ (Fin (n + 1) → ℂ) :=
  normWronsk (a p) (b τ p) (e τ) (e z) * Module.End.scale fun j => prefactor j z p τ

theorem fSol_eq {τ z : ℂ} (h : 0 < τ.im) (p : Param n) (hz : ‖e z‖ < 1) (j : Fin (n + 1)) :
    fSol j z p τ = prefactor j z p τ * qhCont (nodeParam (a p) (b τ p) (e τ) j (e z)) := by
  have hb : b τ p j ≠ 0 := by rw [← e_shiftB]; exact e_ne_zero _
  rw [qhCont_eq_qhSeries (w := nodeParam (a p) (b τ p) (e τ) j (e z)) hz, qhSeries]
  unfold fSol prefactor phi
  simp only
  congr 1
  refine tsum_congr fun k => ?_
  rw [prod_nodeParam, upperTerm, mul_comm]
  congr 1
  simp only [prod_qPochFin]
  rw [Finset.prod_comm (s := Finset.range k)]
  simp only [Finset.prod_div_distrib]
  congr 1
  rw [Fin.prod_univ_succAbove _ j, mul_div_cancel_right₀ _ hb, mul_comm]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
