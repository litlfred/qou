import QOU.Transcendental.MathlibExt.CompactSurface.CurveFunctions.RatioDiv

/-!
# Ratios of the coordinates of a projective curve

For a map of `X` to projective space with holomorphic homogeneous coordinates, `ratio` is the
quotient of two coordinates as a meromorphic function. `aeval_merFun`: the homogeneous equations
of the curve hold for the coordinates.

Archimedean step: T3 aeval_merFun
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface} {n : ℕ}

open MvPolynomial in
/-- The value of a polynomial in meromorphic functions, at a point. -/
theorem aeval_merFun (f : Fin (n + 1) → merFun X.X) (p : MvPolynomial (Fin (n + 1)) ℂ) (y : X.X) :
    ((MvPolynomial.aeval f p : merFun X.X) : X.X → ℂ) y =
      eval (fun i => (f i : X.X → ℂ) y) p := by
  induction p using MvPolynomial.induction_on with
  | C a => rw [MvPolynomial.aeval_C, eval_C]; rfl
  | add p q hp hq => rw [map_add, map_add, ← hp, ← hq]; rfl
  | mul_X p i hp => rw [map_mul, map_mul, MvPolynomial.aeval_X, eval_X, ← hp]; rfl

end CompactSurface
