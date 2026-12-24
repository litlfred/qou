/-
# The Kauffman crossing satisfies a Hecke quadratic

Bean `qou-x09d` asks whether the Hecke relation on `V ⊗ V` follows from the QOU axioms. It does
not follow from `Λ²V ≅ 𝟙` alone (spin-1 counterexample in
`ExteriorPivotalTraceAndWedgeDuality.lean`). This module proves the reduction that does hold:
**if** the crossing is the Kauffman element `c = A + A⁻¹·e` of a Temperley–Lieb generator `e`
with `e² = δ·e` and loop value `δ = −(A² + A⁻²)`, **then**

  `(c − A)·(c + A⁻³) = 0`,

so every eigenvalue of `c` is `A` or `−A⁻³` (over a domain)
(Kauffman 1987 `[kauffman1987]`; Kassel 1995 `[kassel1995]` Ch. XII).

**Scope.** The Temperley–Lieb premise `e² = δ·e` is a hypothesis, not a consequence of the QOU
axioms. Generic commutative base ring `K`, any `K`-algebra `R`; `A` is a unit of `K`. No ordering,
no `ℝ`.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

namespace QOU.Core.KauffmanCrossing

variable {K R : Type*} [CommRing K] [Ring R] [Algebra K R]

/-- The Kauffman crossing `A + A⁻¹·e`. -/
def crossing (A : Kˣ) (e : R) : R := algebraMap K R (A : K) + ((A⁻¹ : Kˣ) : K) • e

/-- The Temperley–Lieb loop value `δ = −(A² + A⁻²)`. -/
def loop (A : Kˣ) : K := -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2)

/-- **Hecke quadratic of the Kauffman crossing**, conditional on the Temperley–Lieb relation
`e² = δ·e`: `(c − A)(c + A⁻³) = 0`. -/
theorem hecke_quadratic_of_tl (A : Kˣ) (e : R) (he : e * e = loop A • e) :
    (crossing A e - algebraMap K R (A : K)) *
        (crossing A e + algebraMap K R (((A⁻¹ : Kˣ) : K) ^ 3)) = 0 := by
  set a : K := (A : K)
  set b : K := ((A⁻¹ : Kˣ) : K)
  have hab : a * b = 1 := A.mul_inv
  have h1 : crossing A e - algebraMap K R a = b • e := by
    simp [crossing, a, b]
  rw [h1, crossing]
  have hee : (b • e) * (b • e) = (b * b * loop A) • e := by
    rw [smul_mul_smul_comm, he, smul_smul]
  have hal : ∀ x : K, (b • e) * algebraMap K R x = (b * x) • e := by
    intro x
    rw [Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one, smul_smul, mul_comm]
  rw [mul_add, mul_add, hal, hee, hal, ← add_smul, ← add_smul]
  have hcoef : b * a + b * b * loop A + b * b ^ 3 = 0 := by
    simp only [loop]
    linear_combination (-(a * b)) * hab
  rw [hcoef, zero_smul]

end QOU.Core.KauffmanCrossing
