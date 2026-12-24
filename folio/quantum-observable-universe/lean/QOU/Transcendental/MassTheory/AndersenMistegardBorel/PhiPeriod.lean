/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SurgeryDefs
import QOU.Transcendental.MathlibExt.LineResidue.Defs
import QOU.Transcendental.MathlibExt.LineResidue.SinhAddInt

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `Phi_period`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

variable {n : ℕ}

/-- periodicity: `Φ(w)` depends on `w` modulo `2πiP` only -/
theorem Phi_period (p : Fin n → ℕ) (hp : ∀ j, p j ≠ 0) (t : ℤ) (w : ℂ) :
    Phi p (w + t * (2 * π * I * (∏ j, p j : ℕ))) = Phi p w := by
  have h : ∀ (a : ℕ) (w : ℂ), sinh (w + t * (2 * π * I * a)) = sinh w := fun a w => by
    have := sinh_add_int (2 * t * a) w
    rw [zpow_mul, zpow_mul] at this
    norm_num at this
    rw [← this]; congr 1; ring
  unfold Phi
  rw [h]
  congr 2
  refine Finset.prod_congr rfl fun j _ => ?_
  have hpj : (p j : ℂ) ≠ 0 := Nat.cast_ne_zero.2 (hp j)
  rw [← h (∏ i ∈ Finset.univ.erase j, p i) (w / p j)]
  congr 1
  rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ j)]
  push_cast; field_simp

end QOU.Mass.AndersenMistegard
