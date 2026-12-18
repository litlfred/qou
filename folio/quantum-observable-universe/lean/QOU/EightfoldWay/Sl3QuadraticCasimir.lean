import QOU.EightfoldWay.RingUnits
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module

/-!
# The sl₃ quadratic Casimir on the fundamental module (candidate, scope (a), nothing wired)

Over a commutative ring `R` acting on a ring `A` carrying elementary units (`RingUnits`), with the
sl₃ Cartan matrix inverse `(1/3)[[2,1],[1,2]]` multiplied through by 3 so that no fraction is
needed: `3·C = 2(H₁² + H₁H₂ + H₂²) + 3 Σ_{α>0} (E_αF_α + F_αE_α)`.
On the fundamental module `3·C = 8·1`, i.e. `C = 8/3` in the doubled normalisation
(`(λ,λ+2ρ) = 8/3` for λ = ω₁). This is the exponent behind the GS thread's N30 finding
`θ_W = t^8` with `t = q³`: the twist cubed is `q⁸`, so no fractional power is needed. The Casimir is
scalar on the module, so it commutes with every element of the unit algebra; centrality in the full
algebra needs the abstract presentation of `U(sl₃)`, which is not in Lean and is not claimed here.
Weight-lattice arithmetic is proved in `ℤ`. No measured value enters.

The operators are ring elements built from the units `e_{ij}`; nothing here indexes entries.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.Sl3Casimir

open QOU.EightfoldWay

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (U : RingUnits (Fin 3) A)

def e12 : A := U.e (0, 1)
def e23 : A := U.e (1, 2)
def e13 : A := U.e (0, 2)
def e21 : A := U.e (1, 0)
def e32 : A := U.e (2, 1)
def e31 : A := U.e (2, 0)
def H1 : A := U.e (0, 0) - U.e (1, 1)
def H2 : A := U.e (1, 1) - U.e (2, 2)

/-- Three times the sl₃ quadratic Casimir on the fundamental module. -/
def threeCasimir (R : Type*) [CommRing R] [Algebra R A] : A :=
  (2 : R) • (H1 U * H1 U + H1 U * H2 U + H2 U * H2 U)
    + (3 : R) • ((e12 U * e21 U + e21 U * e12 U) + (e23 U * e32 U + e32 U * e23 U)
        + (e13 U * e31 U + e31 U * e13 U))

/-- On the fundamental module, `3·C = 8·1`, i.e. `C = 8/3`. -/
theorem threeCasimir_fundamental :
    threeCasimir U R = (8 : R) • (1 : A) := by
  rw [← U.one_three]
  simp only [threeCasimir, H1, H2, e12, e21, e23, e32, e13, e31, sub_mul,
    mul_sub, U.mul]
  simp
  module

/-- Hence the Casimir is central in `A`: it commutes with every element, in particular with the
images of all six generators. -/
theorem threeCasimir_commutes (X : A) :
    threeCasimir U R * X = X * threeCasimir U R := by
  rw [threeCasimir_fundamental]; simp [Algebra.smul_def, Algebra.commutes]

/-- Weight lattice arithmetic, in ℤ with the Cartan inverse multiplied by 3:
`3 (λ, λ + 2ρ)` for `λ = a ω₁ + b ω₂` is `2(a²+ab+b²) + 6(a+b)`.
The fundamental (a,b) = (1,0) gives 8, the adjoint (1,1) gives 18 (= 3·6), the 6̄/6 (2,0) gives 20. -/
def threeCasimirWeight (a b : ℤ) : ℤ := 2 * (a ^ 2 + a * b + b ^ 2) + 6 * (a + b)

theorem fundamental_weight : threeCasimirWeight 1 0 = 8 := by decide
theorem antifundamental_weight : threeCasimirWeight 0 1 = 8 := by decide
theorem adjoint_weight : threeCasimirWeight 1 1 = 18 := by decide
theorem sextet_weight : threeCasimirWeight 2 0 = 20 := by decide

end QOU.EightfoldWay.Sl3Casimir
