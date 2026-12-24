/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree

/-!
# Seifert homology spheres: the surgery sum and its expansion
-/

set_option autoImplicit false

open Polynomial

namespace Complex.LineResidue

/-- The coefficient of `X` after the substitution `X ↦ cX`. -/
theorem coeff_one_comp {R : Type*} [CommSemiring R] (c : R) (A : R[X]) : (A.comp (C c * X)).coeff 1 = c * A.coeff 1 := by
  rw [comp_C_mul_X_coeff, pow_one, mul_comm]

end Complex.LineResidue
