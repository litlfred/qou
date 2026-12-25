/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import MathlibExt.BalancedPolarPart
import QOU.Transcendental.MathlibExt.LineResidue.IntegrableInvSubInv
import QOU.Transcendental.MathlibExt.LineResidue.IntegralInvPowLine
import QOU.Transcendental.MathlibExt.LineResidue.IntegralInvSubInvAcross
import QOU.Transcendental.MathlibExt.LineResidue.IntegralInvSubInvBelow

/-!
# Residues along horizontal lines

Archimedean step: T3 `integral_balancedPolar`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- The integral of the balanced polar part along a line sees the residue exactly when the line runs below `a`. -/
theorem integral_balancedPolar {b a : ℂ} (A : ℂ[X]) {y : ℝ} (hb : b.im < y) (ha : a.im ≠ y) :
    Integrable (fun x : ℝ => balancedPolar A ((x : ℂ) + y * I - a)⁻¹ ((x : ℂ) + y * I - b)⁻¹) ∧
    ∫ x : ℝ, balancedPolar A ((x : ℂ) + y * I - a)⁻¹ ((x : ℂ) + y * I - b)⁻¹ = if y < a.im then 2 * Real.pi * I * A.coeff 1 else 0 := by
  have h1 := (integrable_inv_sub_inv ha hb.ne).const_mul (A.coeff 1)
  have h2 : ∀ r ∈ Finset.range A.natDegree, Integrable fun x : ℝ => A.coeff (r + 2) * ((x : ℂ) + y * I - a)⁻¹ ^ (r + 2) :=
    fun r _ => (integral_inv_pow_line ha r).1.const_mul _
  refine ⟨h1.add (integrable_finset_sum _ h2), ?_⟩
  unfold balancedPolar
  rw [integral_add h1 (integrable_finset_sum _ h2), integral_finset_sum _ h2, integral_const_mul]
  simp_rw [integral_const_mul, (integral_inv_pow_line ha _).2]
  split_ifs with h
  · rw [integral_inv_sub_inv_across h hb]; simp; ring
  · rw [integral_inv_sub_inv_below (lt_of_le_of_ne (not_lt.1 h) ha) hb]; simp

end Complex.LineResidue
