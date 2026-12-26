/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ContinuedSolutions.WronskContRow

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `SeriesOK_inf`

The solutions at `t = 0`, continued to all `z`, and the solutions at `t = ∞`, are analytic in the variable and the parameters.

Archimedean step: T3 `SeriesOK_inf`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst Aconst fSol gSol InLattice Resonant phi Mexp)

open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (NonResonant row_eq)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta qPochInf)

variable {n : ℕ} {τ : ℂ}

variable (h : 0 < τ.im)

include h

/-- the series of the solutions at `t = ∞` have no zero in a denominator -/
theorem SeriesOK_inf {p : Param n} (hr : τ ∉ Resonant p) (l : Fin (n + 1)) (T : ℂ) : SeriesOK (nodeParam (fun i => (b τ p i)⁻¹) (fun i => (a p i)⁻¹) (e τ) l T) := by
  refine ⟨e_ne_zero _, norm_e_lt h, fun i k hk => ?_⟩
  simp only [nodeParam] at hk
  have h1 : e (p.1 l - p.1 i + ((k + 1 : ℕ) : ℂ) * τ) = 1 := by
    rw [← hk, e_add, e_sub, e_nat_mul, pow_succ]
    show a p l / a p i * _ = _
    rw [div_inv_eq_mul]; ring
  obtain ⟨m, hm⟩ := e_eq_one h1
  by_cases hli : l = i
  · rw [hli, sub_self, zero_add] at hm
    have h2 := congrArg im hm
    simp only [mul_im, natCast_re, natCast_im, zero_mul, add_zero, intCast_im] at h2
    exact mul_ne_zero (Nat.cast_ne_zero.2 k.succ_ne_zero) h.ne' h2
  · exact hr (Or.inr (Or.inr (Or.inr (Or.inl ⟨l, i, hli, m, -(k + 1 : ℕ), by push_cast at hm ⊢; linear_combination hm⟩))))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
