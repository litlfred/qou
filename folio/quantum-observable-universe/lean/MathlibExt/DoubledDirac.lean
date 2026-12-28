import Mathlib.Algebra.Algebra.Basic
import Mathlib.LinearAlgebra.Prod
import Mathlib.Tactic.Module

/-!
# An operator whose square is a cone form, for every element of an algebra

`R` is a commutative ring, `A` an `R`-algebra (not necessarily commutative), `x : A`, `c : R`. On two
copies of `A` put

  `nabla x (a, b) = (-(x b), a)`,   `iota c x (a, b) = c (x b, a)`.

* `nabla_sq`, `iota_sq`, `anticomm`: `∇² = -x`, `ι² = c² x`, `∇ι + ι∇ = 0`.
* `dirac_sq`: `(h ∇ + r ι)² = (c² r² - h²) x` for all scalars `h`, `r`.
* `traced_dirac_sq`: so every linear functional of the square is a multiple of `c² r² - h²`.
* `dtr_mulBoth`: for a functional `φ` of `A` summed over the two copies, the coefficient is
  `φ x + φ x`.
* `dirac_sq_smul`: the operator of `s x` has the same form, with coefficient `s` times as large. So
  the form does not determine the coefficient.
-/

set_option autoImplicit false

namespace DoubledDirac

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The horizontal part, `(a, b) ↦ (-(x b), a)`. -/
def nabla (x : A) : A × A →ₗ[R] A × A where
  toFun p := (-(x * p.2), p.1)
  map_add' p p' := by ext <;> simp [mul_add, add_comm]
  map_smul' s p := by ext <;> simp

/-- The vertical part, `(a, b) ↦ c (x b, a)`. -/
def iota (c : R) (x : A) : A × A →ₗ[R] A × A where
  toFun p := (c • (x * p.2), c • p.1)
  map_add' p p' := by ext <;> simp [mul_add, smul_add]
  map_smul' s p := by ext <;> simp [smul_comm c s]

/-- Left multiplication by `x` on both copies. -/
def mulBoth (x : A) : A × A →ₗ[R] A × A where
  toFun p := (x * p.1, x * p.2)
  map_add' p p' := by ext <;> simp [mul_add]
  map_smul' s p := by ext <;> simp

theorem nabla_sq (x : A) :
    nabla (R := R) x ∘ₗ nabla x = -mulBoth x := by
  ext p <;> simp [nabla, mulBoth]

theorem iota_sq (c : R) (x : A) : iota c x ∘ₗ iota c x = (c ^ 2) • mulBoth x := by
  ext p <;> simp [iota, mulBoth, smul_smul, pow_two]

theorem anticomm (c : R) (x : A) : nabla x ∘ₗ iota c x + iota c x ∘ₗ nabla x = 0 := by
  ext p <;> simp [nabla, iota]

/-- **The square is the cone form times `x`.** -/
theorem dirac_sq (c h r : R) (x : A) :
    (h • nabla x + r • iota c x) ∘ₗ (h • nabla x + r • iota c x)
      = (c ^ 2 * r ^ 2 - h ^ 2) • mulBoth x := by
  have e : (h • nabla x + r • iota c x) ∘ₗ (h • nabla x + r • iota c x)
      = (h ^ 2) • (nabla x ∘ₗ nabla x) + (r ^ 2) • (iota c x ∘ₗ iota c x)
        + (h * r) • (nabla x ∘ₗ iota c x + iota c x ∘ₗ nabla x) := by
    simp only [LinearMap.add_comp, LinearMap.comp_add, LinearMap.smul_comp, LinearMap.comp_smul]
    module
  rw [e, nabla_sq, iota_sq, anticomm]
  module

/-- Every linear functional of the square is a multiple of the cone form. -/
theorem traced_dirac_sq (τ : (A × A →ₗ[R] A × A) →ₗ[R] R) (c h r : R) (x : A) :
    τ ((h • nabla x + r • iota c x) ∘ₗ (h • nabla x + r • iota c x))
      = (c ^ 2 * r ^ 2 - h ^ 2) * τ (mulBoth x) := by
  rw [dirac_sq, map_smul, smul_eq_mul]

/-- **The coefficient is free.** The operator of `s x` has the same form, `s` times as large. -/
theorem dirac_sq_smul (c h r s : R) (x : A) :
    (h • nabla (s • x) + r • iota c (s • x)) ∘ₗ (h • nabla (s • x) + r • iota c (s • x))
      = (s * (c ^ 2 * r ^ 2 - h ^ 2)) • mulBoth x := by
  rw [dirac_sq]
  ext p <;> simp [mulBoth, smul_smul, mul_comm]

/-- A functional `φ` of `A`, summed over the diagonal entries at `1` of the two copies. -/
def dtr (φ : A →ₗ[R] R) (T : A × A →ₗ[R] A × A) : R := φ (T (1, 0)).1 + φ (T (0, 1)).2

/-- For this functional the coefficient is twice `φ x`. -/
theorem dtr_mulBoth (φ : A →ₗ[R] R) (x : A) : dtr φ (mulBoth x) = φ x + φ x := by
  simp [dtr, mulBoth]

end DoubledDirac
