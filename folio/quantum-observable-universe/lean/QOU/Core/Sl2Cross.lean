import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.ToLin

/-!
# The metric cross product on `(sl₂(ℝ), diag(1,1,s²))`

Moved out of `QOU.Transcendental.FluidDynamics.LambCalculusArchimedean` by the per-theorem
strangler (names and namespace unchanged): a bilinear map given by explicit polynomial
coordinates, no limit or derivative.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.LambCalculusArchimedean

/-- The metric cross product of `diag(1,1,s²)`, orientation `(X, Y, V)`, in the basis
`(X, Y, V)`: pass to the orthonormal frame `(X, Y, V/s)`, take the cross product, and
pass back. -/
noncomputable def sl2Cross (s : ℝ) : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ) :=
  LinearMap.mk₂ ℝ
    (fun u w => ![s * (u 1 * w 2 - u 2 * w 1), s * (u 2 * w 0 - u 0 * w 2),
      (u 0 * w 1 - u 1 * w 0) / s])
    (fun _ _ _ => by ext i; fin_cases i <;> simp <;> ring)
    (fun _ _ _ => by ext i; fin_cases i <;> simp <;> ring)
    (fun _ _ _ => by ext i; fin_cases i <;> simp <;> ring)
    (fun _ _ _ => by ext i; fin_cases i <;> simp <;> ring)

theorem sl2Cross_apply (s : ℝ) (u w : Fin 3 → ℝ) :
    sl2Cross s u w = ![s * (u 1 * w 2 - u 2 * w 1), s * (u 2 * w 0 - u 0 * w 2),
      (u 0 * w 1 - u 1 * w 0) / s] := rfl

end QOU.FluidDynamics.LambCalculusArchimedean
