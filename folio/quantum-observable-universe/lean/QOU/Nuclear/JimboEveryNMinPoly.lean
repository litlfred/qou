/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.JimboEveryN

/-!
# The Casimir minimal polynomial on `V^{⊗n}`

Any commutative ring `R`, `q : Rˣ`. No `sorry`, no `ℝ`.
-/

set_option autoImplicit false

universe u

namespace QOU.Nuclear.JimboEveryN

open Matrix QOU.Nuclear.TwoRowSpinDuality

variable {R : Type u} [CommRing R] {q : Rˣ}
variable {A : Type*} [Ring A] [Algebra R A]

theorem UqRep.E_Ki (ρ : UqRep q A) : ρ.E * ρ.Ki = qp q 2 • (ρ.Ki * ρ.E) := by
  calc ρ.E * ρ.Ki = ρ.Ki * ρ.K * ρ.E * ρ.Ki := by rw [ρ.Ki_K, one_mul]
    _ = ρ.Ki * (ρ.K * ρ.E) * ρ.Ki := by simp only [mul_assoc]
    _ = ρ.Ki * (qp q 2 • (ρ.E * ρ.K)) * ρ.Ki := by rw [ρ.K_E]
    _ = qp q 2 • (ρ.Ki * ρ.E * (ρ.K * ρ.Ki)) := by
      simp only [mul_smul_comm, smul_mul_assoc, mul_assoc]
    _ = qp q 2 • (ρ.Ki * ρ.E) := by rw [ρ.K_Ki, mul_one]

theorem UqRep.F_Ki (ρ : UqRep q A) : ρ.F * ρ.Ki = qp q (-2) • (ρ.Ki * ρ.F) := by
  calc ρ.F * ρ.Ki = ρ.Ki * ρ.K * ρ.F * ρ.Ki := by rw [ρ.Ki_K, one_mul]
    _ = ρ.Ki * (ρ.K * ρ.F) * ρ.Ki := by simp only [mul_assoc]
    _ = ρ.Ki * (qp q (-2) • (ρ.F * ρ.K)) * ρ.Ki := by rw [ρ.K_F]
    _ = qp q (-2) • (ρ.Ki * ρ.F * (ρ.K * ρ.Ki)) := by
      simp only [mul_smul_comm, smul_mul_assoc, mul_assoc]
    _ = qp q (-2) • (ρ.Ki * ρ.F) := by rw [ρ.K_Ki, mul_one]

/-- The commutator relation `(q − q⁻¹)(EF − FE) = K − K⁻¹`. -/
def UqRep.EFrel (ρ : UqRep q A) : Prop :=
  hq q • (ρ.E * ρ.F - ρ.F * ρ.E) = ρ.K - ρ.Ki

theorem trivialRep_EFrel : (trivialRep (q := q)).EFrel := by
  simp [UqRep.EFrel, trivialRep]

theorem tensorV_EFrel (ρ : UqRep q A) (h : ρ.EFrel) : ρ.tensorV.EFrel := by
  have hxy := qp_one_mul_neg q
  unfold UqRep.EFrel at h ⊢
  simp only [hq] at h
  rw [smul_sub] at h
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [UqRep.tensorV, hq, Matrix.mul_apply, Fin.sum_univ_two, smul_smul, smul_sub, sub_smul,
      smul_add, mul_smul_comm, smul_mul_assoc, ρ.E_Ki, ρ.F_Ki, qp_two_eq, qp_neg_two_eq]
  all_goals first
    | (match_scalars <;> grind)
    | (linear_combination (norm := skip) qp q 1 • h; match_scalars <;> grind)
    | (linear_combination (norm := skip) qp q (-1) • h; match_scalars <;> grind)

/-! ### The Casimir is central -/

theorem UqRep.K_E' (ρ : UqRep q A) (x : A) : ρ.K * (ρ.E * x) = qp q 2 • (ρ.E * (ρ.K * x)) := by
  rw [← mul_assoc, ρ.K_E, smul_mul_assoc, mul_assoc]

theorem UqRep.K_F' (ρ : UqRep q A) (x : A) :
    ρ.K * (ρ.F * x) = qp q (-2) • (ρ.F * (ρ.K * x)) := by
  rw [← mul_assoc, ρ.K_F, smul_mul_assoc, mul_assoc]

theorem UqRep.E_Ki' (ρ : UqRep q A) (x : A) :
    ρ.E * (ρ.Ki * x) = qp q 2 • (ρ.Ki * (ρ.E * x)) := by
  rw [← mul_assoc, ρ.E_Ki, smul_mul_assoc, mul_assoc]

theorem UqRep.F_Ki' (ρ : UqRep q A) (x : A) :
    ρ.F * (ρ.Ki * x) = qp q (-2) • (ρ.Ki * (ρ.F * x)) := by
  rw [← mul_assoc, ρ.F_Ki, smul_mul_assoc, mul_assoc]

theorem UqRep.Ki_K' (ρ : UqRep q A) (x : A) : ρ.Ki * (ρ.K * x) = x := by
  rw [← mul_assoc, ρ.Ki_K, one_mul]

theorem UqRep.K_Ki' (ρ : UqRep q A) (x : A) : ρ.K * (ρ.Ki * x) = x := by
  rw [← mul_assoc, ρ.K_Ki, one_mul]

theorem UqRep.cas_K (ρ : UqRep q A) : ρ.cas * ρ.K = ρ.K * ρ.cas := by
  have hxy := qp_one_mul_neg q
  simp only [UqRep.cas, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, mul_assoc, ρ.K_F',
    ρ.K_E, ρ.K_Ki, ρ.Ki_K, smul_smul, qp_two_eq, qp_neg_two_eq]
  match_scalars <;> grind

theorem UqRep.cas_E (ρ : UqRep q A) (hEF : ρ.EFrel) : ρ.cas * ρ.E = ρ.E * ρ.cas := by
  have hxy := qp_one_mul_neg q
  unfold UqRep.EFrel at hEF
  have r := congrArg (· * ρ.E) hEF
  simp only [smul_mul_assoc, sub_mul, mul_assoc, smul_sub] at r
  simp only [UqRep.cas, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, mul_assoc, ρ.E_Ki,
    smul_smul] at r ⊢
  rw [ρ.K_E] at r ⊢
  simp only [hq] at r ⊢
  linear_combination (norm := skip) (-(qp q 1 - qp q (-1))) • r
  simp only [smul_sub, smul_smul, qp_two_eq, qp_neg_two_eq]
  match_scalars <;> grind

theorem UqRep.cas_F (ρ : UqRep q A) (hEF : ρ.EFrel) : ρ.cas * ρ.F = ρ.F * ρ.cas := by
  have hxy := qp_one_mul_neg q
  unfold UqRep.EFrel at hEF
  have r := congrArg (ρ.F * ·) hEF
  simp only [mul_smul_comm, mul_sub, mul_assoc, smul_sub] at r
  simp only [UqRep.cas, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, mul_assoc, ρ.F_Ki,
    smul_smul] at r ⊢
  rw [ρ.K_F]
  simp only [hq] at r ⊢
  linear_combination (norm := skip) (qp q 1 - qp q (-1)) • r
  simp only [smul_sub, smul_smul, qp_two_eq, qp_neg_two_eq]
  match_scalars <;> grind

theorem UqRep.cas_Ki (ρ : UqRep q A) : ρ.cas * ρ.Ki = ρ.Ki * ρ.cas := by
  calc ρ.cas * ρ.Ki = ρ.Ki * (ρ.K * ρ.cas) * ρ.Ki := by rw [← mul_assoc, ρ.Ki_K, one_mul]
    _ = ρ.Ki * (ρ.cas * ρ.K) * ρ.Ki := by rw [ρ.cas_K]
    _ = ρ.Ki * ρ.cas := by rw [mul_assoc, mul_assoc, ρ.K_Ki, mul_one]

/-! ### The Casimir of `M ⊗ V` in terms of the Casimir of `M` -/

/-- `Δ(C)` on `M ⊗ V`, written with `C_M` as an atom. -/
theorem tensorV_cas_eq (ρ : UqRep q A) :
    ρ.tensorV.cas = !![qp q 1 • ρ.cas - (hq q * qp q (-1)) • ρ.Ki, hq q ^ 2 • ρ.F;
      ((qp q 2 - 1) * hq q) • (ρ.Ki * ρ.E), (qp q 2 - 1) • ρ.Ki + qp q (-1) • ρ.cas] := by
  have hxy := qp_one_mul_neg q
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [UqRep.tensorV, UqRep.cas, hq, Matrix.mul_apply, Fin.sum_univ_two, smul_smul, smul_sub,
      smul_add, mul_smul_comm, smul_mul_assoc, qp_two_eq]
  all_goals (match_scalars <;> grind)

theorem UqRep.Ki_cas' (ρ : UqRep q A) (x : A) : ρ.Ki * (ρ.cas * x) = ρ.cas * (ρ.Ki * x) := by
  rw [← mul_assoc, ← ρ.cas_Ki, mul_assoc]

theorem UqRep.F_cas' (ρ : UqRep q A) (hEF : ρ.EFrel) (x : A) :
    ρ.F * (ρ.cas * x) = ρ.cas * (ρ.F * x) := by
  rw [← mul_assoc, ← ρ.cas_F hEF, mul_assoc]

theorem UqRep.E_cas' (ρ : UqRep q A) (hEF : ρ.EFrel) (x : A) :
    ρ.E * (ρ.cas * x) = ρ.cas * (ρ.E * x) := by
  rw [← mul_assoc, ← ρ.cas_E hEF, mul_assoc]

/-- **The quadratic relation on `M ⊗ V`.** With `C' = Δ(C)` and `c = C ⊗ 1`,
`C'² − [2] c C' + c² + (q − q⁻¹)² = 0`. On a block where `c = cas(m)` its roots are
`cas(m + 1)` and `cas(m − 1)`. -/
theorem tensorV_cas_quadratic (ρ : UqRep q A) (hEF : ρ.EFrel) :
    ρ.tensorV.cas * ρ.tensorV.cas - (qp q 1 + qp q (-1)) • (diag2 ρ.cas * ρ.tensorV.cas)
      + diag2 (ρ.cas * ρ.cas) + hq q ^ 2 • (1 : Matrix (Fin 2) (Fin 2) A) = 0 := by
  have hxy := qp_one_mul_neg q
  have rFE : hq q ^ 2 • (ρ.Ki * (ρ.F * ρ.E)) =
      ρ.cas * ρ.Ki - qp q 1 • (1 : A) - qp q (-1) • (ρ.Ki * ρ.Ki) := by
    have e : ρ.Ki * ρ.cas = hq q ^ 2 • (ρ.Ki * (ρ.F * ρ.E)) + qp q 1 • (1 : A)
        + qp q (-1) • (ρ.Ki * ρ.Ki) := by
      simp only [UqRep.cas, mul_add, mul_smul_comm, ρ.Ki_K]
    rw [← ρ.cas_Ki] at e
    rw [e]; abel
  have rEF := congrArg (ρ.Ki * ·) hEF
  simp only [hq, mul_smul_comm, mul_sub, ← mul_assoc, ρ.Ki_K] at rEF
  simp only [mul_assoc] at rEF
  rw [tensorV_cas_eq]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [diag2, Matrix.mul_apply, Fin.sum_univ_two, smul_smul, smul_sub, sub_smul,
      smul_add, add_smul, mul_smul_comm, smul_mul_assoc, mul_add, add_mul, mul_sub, sub_mul,
      mul_assoc, ρ.Ki_cas', ρ.F_cas' hEF, ρ.E_cas' hEF, ← ρ.cas_F hEF, ← ρ.cas_E hEF,
      ← ρ.cas_Ki, ρ.F_Ki', ρ.E_Ki', ρ.F_Ki, ρ.E_Ki, ρ.Ki_K', ρ.Ki_K, qp_two_eq, qp_neg_two_eq, hq]
  all_goals simp only [hq, qp_neg_two_eq] at rFE
  all_goals first
    | (match_scalars <;> grind)
    | (linear_combination (norm := skip)
        ((qp q 1 - qp q (-1)) * (1 - qp q (-1) ^ 2)) • rFE
       match_scalars <;> grind)
    | (linear_combination (norm := skip)
        ((qp q 1 ^ 2 - 1) * (qp q 1 - qp q (-1)) ^ 2) • rEF +
          ((qp q 1 ^ 2 - 1) * (qp q 1 - qp q (-1))) • rFE
       match_scalars <;> grind)

end QOU.Nuclear.JimboEveryN
