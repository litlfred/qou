/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.LinearAlgebra.Matrix.StdBasis
import Mathlib.LinearAlgebra.Trace
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# The trace form of the adjoint action on the Cartan line of `2 × 2` matrices

For `H = diag(1, -1)`, the square of `ad (c H)` on `2 × 2` matrices has trace `8 c²`
(`trace_ad_cartan_sq`). The scalar matrices contribute zero, so this is the Killing form of
`𝔰𝔩₂` on the Cartan line: `K(cH, cH) = 8 c²`.

## References
- [leitner2026] brings-surface/mi-sw-abelianisation
-/

set_option autoImplicit false

namespace QOU.CartanTraceForm

/-- **`tr ((ad cH)²) = 8 c²`**, over any commutative ring. -/
theorem trace_ad_cartan_sq {R : Type*} [CommRing R] (c : R) :
    LinearMap.trace R (Matrix (Fin 2) (Fin 2) R)
      ((LinearMap.mulLeft R (c • !![(1:R), 0; 0, -1]) - LinearMap.mulRight R (c • !![(1:R), 0; 0, -1])) ^ 2)
      = 8 * c ^ 2 := by
  set L := (LinearMap.mulLeft R (c • !![(1:R), 0; 0, -1]) -
    LinearMap.mulRight R (c • !![(1:R), 0; 0, -1])) with hL
  have h1 : ∀ M, L M = !![0, 2 * c * M 0 1; -(2 * c * M 1 0), 0] := by
    intro M; ext i j
    fin_cases i <;> fin_cases j <;>
      simp [hL, Matrix.mul_apply, Fin.sum_univ_two, Matrix.vecMul, dotProduct] <;> ring
  have h : ∀ M, (L ^ 2) M = !![0, 4 * c ^ 2 * M 0 1; 4 * c ^ 2 * M 1 0, 0] := by
    intro M
    rw [pow_two, Module.End.mul_apply, h1, h1]
    ext i j; fin_cases i <;> fin_cases j <;> simp <;> ring
  have hr : ∀ (M : Matrix (Fin 2) (Fin 2) R) p, (Matrix.stdBasis R (Fin 2) (Fin 2)).repr M p
      = M p.1 p.2 := fun M p => rfl
  rw [LinearMap.trace_eq_matrix_trace R (Matrix.stdBasis R (Fin 2) (Fin 2))]
  simp only [Matrix.trace, Matrix.diag, Fintype.sum_prod_type, LinearMap.toMatrix_apply, hr, h,
    Matrix.stdBasis_eq_single, Fin.sum_univ_two]
  simp [Matrix.single]
  ring

end QOU.CartanTraceForm
