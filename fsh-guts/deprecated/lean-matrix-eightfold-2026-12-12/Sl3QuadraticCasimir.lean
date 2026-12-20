import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# The sl₃ quadratic Casimir on the fundamental module (candidate, scope (a), nothing wired)

Over a commutative ring `R`, with the sl₃ Cartan matrix inverse `(1/3)[[2,1],[1,2]]` multiplied
through by 3 so that no fraction is needed:
`3·C = 2(H₁² + H₁H₂ + H₂²) + 3 Σ_{α>0} (E_αF_α + F_αE_α)`.
On the fundamental module `3·C = 8·1`, i.e. `C = 8/3` in the doubled normalisation
(`(λ,λ+2ρ) = 8/3` for λ = ω₁). This is the exponent behind the GS thread's N30 finding
`θ_W = t^8` with `t = q³`: the twist cubed is `q⁸`, so no fractional power is needed. The Casimir is scalar on the
module, so it commutes with every generator on the module; centrality in the full algebra
needs the abstract presentation of `U(sl₃)`, which is not in Lean and is not claimed here.
Weight-lattice arithmetic is proved in `ℤ`. No measured value enters.
-/

namespace QOU.EightfoldWay.Sl3Casimir

open Matrix

variable {R : Type*} [CommRing R]

def e12 : Matrix (Fin 3) (Fin 3) R := !![0,1,0; 0,0,0; 0,0,0]
def e23 : Matrix (Fin 3) (Fin 3) R := !![0,0,0; 0,0,1; 0,0,0]
def e13 : Matrix (Fin 3) (Fin 3) R := !![0,0,1; 0,0,0; 0,0,0]
def e21 : Matrix (Fin 3) (Fin 3) R := !![0,0,0; 1,0,0; 0,0,0]
def e32 : Matrix (Fin 3) (Fin 3) R := !![0,0,0; 0,0,0; 0,1,0]
def e31 : Matrix (Fin 3) (Fin 3) R := !![0,0,0; 0,0,0; 1,0,0]
def H1 : Matrix (Fin 3) (Fin 3) R := !![1,0,0; 0,-1,0; 0,0,0]
def H2 : Matrix (Fin 3) (Fin 3) R := !![0,0,0; 0,1,0; 0,0,-1]

/-- Three times the sl₃ quadratic Casimir on the fundamental module. -/
def threeCasimir : Matrix (Fin 3) (Fin 3) R :=
  (2 : R) • (H1 * H1 + H1 * H2 + H2 * H2)
    + (3 : R) • ((e12 * e21 + e21 * e12) + (e23 * e32 + e32 * e23) + (e13 * e31 + e31 * e13))

/-- On the fundamental module, `3·C = 8·1`, i.e. `C = 8/3`. -/
theorem threeCasimir_fundamental :
    (threeCasimir : Matrix (Fin 3) (Fin 3) R) = (8 : R) • (1 : Matrix (Fin 3) (Fin 3) R) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [threeCasimir, H1, H2, e12, e21, e23, e32, e13, e31, Matrix.mul_apply] <;> ring

/-- Hence the Casimir commutes with every matrix on the module, in particular with the
images of all six generators. -/
theorem threeCasimir_commutes (X : Matrix (Fin 3) (Fin 3) R) :
    threeCasimir * X = X * threeCasimir := by
  rw [threeCasimir_fundamental]; simp [Matrix.smul_mul, Matrix.mul_smul]

/-- Weight lattice arithmetic, in ℤ with the Cartan inverse multiplied by 3:
`3 (λ, λ + 2ρ)` for `λ = a ω₁ + b ω₂` is `2(a²+ab+b²) + 6(a+b)`.
The fundamental (a,b) = (1,0) gives 8, the adjoint (1,1) gives 18 (= 3·6), the 6̄/6 (2,0) gives 20. -/
def threeCasimirWeight (a b : ℤ) : ℤ := 2 * (a ^ 2 + a * b + b ^ 2) + 6 * (a + b)

theorem fundamental_weight : threeCasimirWeight 1 0 = 8 := by decide
theorem antifundamental_weight : threeCasimirWeight 0 1 = 8 := by decide
theorem adjoint_weight : threeCasimirWeight 1 1 = 18 := by decide
theorem sextet_weight : threeCasimirWeight 2 0 = 20 := by decide

end QOU.EightfoldWay.Sl3Casimir
