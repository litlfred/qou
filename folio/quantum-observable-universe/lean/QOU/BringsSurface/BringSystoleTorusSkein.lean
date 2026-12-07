import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Tactic.Module
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination

namespace QOU.BringSystoleSkein
open LaurentPolynomial

abbrev V3 := ℤ × ℤ × ℤ

def ω (m n : V3) : ℤ :=
  m.1 * n.2.1 - m.2.1 * n.1 + m.2.1 * n.2.2 - m.2.2 * n.2.1 + m.2.2 * n.1 - m.1 * n.2.2

structure WeylSystem (R : Type*) [CommRing R] (A : Type*) [Ring A] [Algebra R[T;T⁻¹] A] where
  e : V3 → A
  e_mul : ∀ m n, e m * e n = (T (ω m n) : R[T;T⁻¹]) • e (m + n)

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R[T;T⁻¹] A]
variable (W : WeylSystem R A)

def Tab : A := W.e (1, 1, 0) + W.e (-1, -1, 0) + W.e (-1, 1, 0)
def Tbc : A := W.e (0, 1, 1) + W.e (0, -1, -1) + W.e (0, -1, 1)
def Tca : A := W.e (1, 0, 1) + W.e (-1, 0, -1) + W.e (1, 0, -1)

theorem rel_ab_bc :
    (T (-1) : R[T;T⁻¹]) • (Tab W * Tbc W) - (T 1 : R[T;T⁻¹]) • (Tbc W * Tab W)
      = ((T (-2) : R[T;T⁻¹]) - T 2) • Tca W := by
  simp only [Tab, Tbc, Tca, mul_add, add_mul, W.e_mul, smul_add, smul_smul, ← T_add, ω,
    Prod.mk_add_mk]
  norm_num
  module

theorem rel_bc_ca :
    (T (-1) : R[T;T⁻¹]) • (Tbc W * Tca W) - (T 1 : R[T;T⁻¹]) • (Tca W * Tbc W)
      = ((T (-2) : R[T;T⁻¹]) - T 2) • Tab W := by
  simp only [Tab, Tbc, Tca, mul_add, add_mul, W.e_mul, smul_add, smul_smul, ← T_add, ω,
    Prod.mk_add_mk]
  norm_num
  module

theorem rel_ca_ab :
    (T (-1) : R[T;T⁻¹]) • (Tca W * Tab W) - (T 1 : R[T;T⁻¹]) • (Tab W * Tca W)
      = ((T (-2) : R[T;T⁻¹]) - T 2) • Tbc W := by
  simp only [Tab, Tbc, Tca, mul_add, add_mul, W.e_mul, smul_add, smul_smul, ← T_add, ω,
    Prod.mk_add_mk]
  norm_num
  module

theorem casimir :
    -((T (-1) : R[T;T⁻¹]) • (Tab W * Tbc W * Tca W)) + (T (-2) : R[T;T⁻¹]) • (Tab W * Tab W)
      + (T 2 : R[T;T⁻¹]) • (Tbc W * Tbc W) + (T (-2) : R[T;T⁻¹]) • (Tca W * Tca W)
      = ((T 2 : R[T;T⁻¹]) + T (-2)) • W.e (0, 0, 0) - W.e (2, 2, 2) - W.e (-2, -2, -2) := by
  simp only [Tab, Tbc, Tca, mul_add, add_mul, W.e_mul, smul_add, smul_smul, ← T_add, ω,
    Prod.mk_add_mk, smul_mul_assoc]
  norm_num
  module

theorem boundary_central (m : V3) : W.e (2, 2, 2) * W.e m = W.e m * W.e (2, 2, 2) := by
  rw [W.e_mul, W.e_mul, add_comm]
  congr 2
  simp only [ω]
  ring

/-- Classical (q = 1) Fricke identity for Bring's systole torus: traces 2 + 5φ, 2 + 5φ, 12 + 20φ
give commutator trace −648 − 1050φ. -/
theorem bring_fricke {S : Type*} [CommRing S] (φ : S) (hφ : φ ^ 2 = φ + 1) :
    2 * (2 + 5 * φ) ^ 2 + (12 + 20 * φ) ^ 2 - (2 + 5 * φ) ^ 2 * (12 + 20 * φ) - 2
      = -648 - 1050 * φ := by
  have h3 : φ ^ 3 = 2 * φ + 1 := by linear_combination (φ + 1) * hφ
  linear_combination (-250 : S) * hφ - 500 * h3

end QOU.BringSystoleSkein
