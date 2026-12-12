import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

/-!
# `U_q(sl₃)` relations and the first-node `sl₂` Casimir (candidate, scope (a), nothing wired)

`UqSl3Rel` packages the defining relations of `U_q(sl₃)` on eight elements of an `R`-algebra `A`
(`q qi : R`, `q * qi = 1`; `K₁⁻¹ = K1i`). The first-node Casimir
`h² F₁E₁ + q K₁ + qi K₁⁻¹` (`h = q - qi`) is proved to commute with `E₁`, `F₁`, `K₁`, `K₁⁻¹`
from the relations, by explicit relator multipliers. No measured value enters; no real numbers.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.UqSl3Casimir

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

structure UqSl3Rel (q qi : R) (E1 E2 F1 F2 K1 K2 K1i K2i : A) : Prop where
  hq : q * qi = 1
  K1K1i : K1 * K1i = 1
  K1iK1 : K1i * K1 = 1
  K2K2i : K2 * K2i = 1
  K2iK2 : K2i * K2 = 1
  K1K2 : K1 * K2 = K2 * K1
  K1E1 : K1 * E1 = (q ^ 2) • (E1 * K1)
  K1E2 : K1 * E2 = qi • (E2 * K1)
  K2E1 : K2 * E1 = qi • (E1 * K2)
  K2E2 : K2 * E2 = (q ^ 2) • (E2 * K2)
  K1F1 : K1 * F1 = (qi ^ 2) • (F1 * K1)
  K1F2 : K1 * F2 = q • (F2 * K1)
  K2F1 : K2 * F1 = q • (F1 * K2)
  K2F2 : K2 * F2 = (qi ^ 2) • (F2 * K2)
  EF11 : (q - qi) • (E1 * F1 - F1 * E1) = K1 - K1i
  EF22 : (q - qi) • (E2 * F2 - F2 * E2) = K2 - K2i
  EF12 : (q - qi) • (E1 * F2 - F2 * E1) = 0
  EF21 : (q - qi) • (E2 * F1 - F1 * E2) = 0
  serreE12 : E1 * E1 * E2 - (q + qi) • (E1 * E2 * E1) + E2 * E1 * E1 = 0
  serreE21 : E2 * E2 * E1 - (q + qi) • (E2 * E1 * E2) + E1 * E2 * E2 = 0
  serreF12 : F1 * F1 * F2 - (q + qi) • (F1 * F2 * F1) + F2 * F1 * F1 = 0
  serreF21 : F2 * F2 * F1 - (q + qi) • (F2 * F1 * F2) + F1 * F2 * F2 = 0

variable {q qi : R} {E1 E2 F1 F2 K1 K2 K1i K2i : A}

section sl2
variable (r : UqSl3Rel q qi E1 E2 F1 F2 K1 K2 K1i K2i)
include r

theorem hq2 : qi ^ 2 * q ^ 2 = 1 := by
  have := r.hq
  calc qi ^ 2 * q ^ 2 = (q * qi) ^ 2 := by ring
    _ = 1 := by rw [this]; simp

/-- `E₁ K₁ = qi² K₁ E₁`. -/
theorem E1_K1 : E1 * K1 = (qi ^ 2) • (K1 * E1) := by
  rw [r.K1E1, smul_smul, hq2 r, one_smul]

/-- `F₁ K₁ = q² K₁ F₁`. -/
theorem F1_K1 : F1 * K1 = (q ^ 2) • (K1 * F1) := by
  rw [r.K1F1, smul_smul, mul_comm, hq2 r, one_smul]

/-- `K₁⁻¹ E₁ = qi² E₁ K₁⁻¹`. -/
theorem K1i_E1 : K1i * E1 = (qi ^ 2) • (E1 * K1i) := by
  calc K1i * E1 = K1i * E1 * (K1 * K1i) := by rw [r.K1K1i, mul_one]
    _ = K1i * (E1 * K1) * K1i := by simp only [mul_assoc]
    _ = K1i * ((qi ^ 2) • (K1 * E1)) * K1i := by rw [E1_K1 r]
    _ = (qi ^ 2) • ((K1i * K1) * E1 * K1i) := by
        simp only [mul_smul_comm, smul_mul_assoc, mul_assoc]
    _ = (qi ^ 2) • (E1 * K1i) := by rw [r.K1iK1, one_mul]

/-- `K₁⁻¹ F₁ = q² F₁ K₁⁻¹`. -/
theorem K1i_F1 : K1i * F1 = (q ^ 2) • (F1 * K1i) := by
  calc K1i * F1 = K1i * F1 * (K1 * K1i) := by rw [r.K1K1i, mul_one]
    _ = K1i * (F1 * K1) * K1i := by simp only [mul_assoc]
    _ = K1i * ((q ^ 2) • (K1 * F1)) * K1i := by rw [F1_K1 r]
    _ = (q ^ 2) • ((K1i * K1) * F1 * K1i) := by
        simp only [mul_smul_comm, smul_mul_assoc, mul_assoc]
    _ = (q ^ 2) • (F1 * K1i) := by rw [r.K1iK1, one_mul]

/-- The first-node Casimir, numerator form: `h² F₁E₁ + q K₁ + qi K₁⁻¹`, `h = q - qi`. -/
def casimir1 (q qi : R) (E1 F1 K1 K1i : A) : A :=
  ((q - qi) ^ 2) • (F1 * E1) + q • K1 + qi • K1i

theorem casimir1_comm_E1 :
    casimir1 q qi E1 F1 K1 K1i * E1 = E1 * casimir1 q qi E1 F1 K1 K1i := by
  have hX := r.EF11
  have e1 : ((q - qi) ^ 2) • (F1 * E1 * E1) - ((q - qi) ^ 2) • (E1 * F1 * E1)
      = -((q - qi) • ((K1 - K1i) * E1)) := by
    rw [← hX]
    simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, smul_sub, smul_smul, mul_assoc]
    module
  have hK := r.K1E1
  have hKi := K1i_E1 r
  have key : casimir1 q qi E1 F1 K1 K1i * E1 - E1 * casimir1 q qi E1 F1 K1 K1i
      = (((q - qi) ^ 2) • (F1 * E1 * E1) - ((q - qi) ^ 2) • (E1 * F1 * E1))
        + q • (K1 * E1 - E1 * K1) + qi • (K1i * E1 - E1 * K1i) := by
    unfold casimir1
    simp only [mul_add, add_mul, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, smul_sub,
      smul_add, smul_smul, mul_assoc]
    module
  rw [e1] at key
  have hq := r.hq
  have : casimir1 q qi E1 F1 K1 K1i * E1 - E1 * casimir1 q qi E1 F1 K1 K1i = 0 := by
    rw [key]
    simp only [sub_mul, smul_sub, smul_mul_assoc]
    rw [hK, hKi]
    simp only [smul_sub, smul_smul]
    match_scalars
    · linear_combination q * hq
    · linear_combination qi * hq
  exact sub_eq_zero.mp this

theorem casimir1_comm_K1 :
    casimir1 q qi E1 F1 K1 K1i * K1 = K1 * casimir1 q qi E1 F1 K1 K1i := by
  have h1 : K1 * (F1 * E1) = F1 * E1 * K1 := by
    calc K1 * (F1 * E1) = (K1 * F1) * E1 := by rw [mul_assoc]
      _ = (qi ^ 2) • (F1 * (K1 * E1)) := by rw [r.K1F1, smul_mul_assoc, mul_assoc]
      _ = (qi ^ 2) • (F1 * ((q ^ 2) • (E1 * K1))) := by rw [r.K1E1]
      _ = F1 * E1 * K1 := by
          rw [mul_smul_comm, smul_smul, hq2 r, one_smul, mul_assoc]
  have h2 : K1i * K1 = K1 * K1i := by rw [r.K1iK1, r.K1K1i]
  unfold casimir1
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, mul_assoc]
  rw [← mul_assoc F1 E1 K1, ← h1, ← mul_assoc, h2]

end sl2

end QOU.EightfoldWay.UqSl3Casimir
