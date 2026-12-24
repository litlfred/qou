/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.HilbertSchmidt.AdjointSum
import Mathlib.Analysis.CStarAlgebra.ContinuousLinearMap
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Basic
import Mathlib.Analysis.InnerProductSpace.StarOrder

/-!
# The trace of a positive operator does not depend on the basis

For a positive bounded operator `P` on a complex Hilbert space and Hilbert bases `b`, `c`,

`∑ᵢ ⟪bᵢ, P bᵢ⟫ = ∑ⱼ ⟪cⱼ, P cⱼ⟫` in `ℝ≥0∞` (`tsum_inner_apply_nonneg_eq`).

Write `P = S S` with `S = √P` self-adjoint (continuous functional calculus). Then
`⟪x, P x⟫ = ‖S x‖²`, and the Hilbert–Schmidt sum of `S` equals that of `S† = S` in any other basis
(`tsum_enorm_sq_apply_eq_adjoint`). Applied to `P = √(T†T) = |T|` this makes the trace norm
`‖T‖₁ = tr |T|` a basis-free quantity.

Archimedean step: T3 tsum_inner_apply_nonneg_eq

No `sorry`, no axiom, no empirical input.
-/

open scoped ENNReal InnerProductSpace

namespace MathlibExt

variable {E ι κ : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

theorem tsum_inner_apply_nonneg_eq (b : HilbertBasis ι ℂ E) (c : HilbertBasis κ ℂ E)
    (P : E →L[ℂ] E) (hP : 0 ≤ P) :
    ∑' i, ENNReal.ofReal (RCLike.re ⟪b i, P (b i)⟫_ℂ) =
      ∑' j, ENNReal.ofReal (RCLike.re ⟪c j, P (c j)⟫_ℂ) := by
  set S := CFC.sqrt P
  have hS : IsSelfAdjoint S := (CFC.sqrt_nonneg P).isSelfAdjoint
  have hSS : S * S = P := CFC.sqrt_mul_sqrt_self P hP
  have hadj : ContinuousLinearMap.adjoint S = S := by
    rw [← ContinuousLinearMap.star_eq_adjoint]; exact hS.star_eq
  have hval : ∀ x, ENNReal.ofReal (RCLike.re ⟪x, P x⟫_ℂ) = ‖S x‖ₑ ^ 2 := fun x => by
    rw [← hSS, ContinuousLinearMap.mul_apply, ← ContinuousLinearMap.adjoint_inner_left, hadj,
      inner_self_eq_norm_sq, ← ofReal_norm, ENNReal.ofReal_pow (norm_nonneg _)]
  simp only [hval]
  rw [tsum_enorm_sq_apply_eq_adjoint b c S, hadj]

end MathlibExt
