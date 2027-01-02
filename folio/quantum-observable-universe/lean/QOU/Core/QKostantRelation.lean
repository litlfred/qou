/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.QKostantSquare

/-!
# The third relation from the quantum group

`q p : R` with `q * p = 1`, and `E F K L` in an `R`-algebra with `L` the inverse of `K` and the
weight laws `K E = q² E K`, `K F = q⁻² F K`. The particle is the vertical operator `d` with
`(q - q⁻¹) d = 1 - L`, the raising operator `2 E L` and the lowering operator `2 q⁻¹ F`.

* `weight_eq`: the weight operator of the particle is `L`.
* `raise_law`, `lower_law`: the two laws of the three-dimensional calculus.
* `third_diff`: the left side of the third relation is `4 (E F - F E) L`.
* `thirdLaw_iff`: the third relation is the commutator of the quantum group.
* `q_kostant_relation_quantum_group`: the statement of the paper.

LaTeX label: `prop:q-kostant-relation-quantum-group`.
-/

set_option autoImplicit false

namespace QOU.Core.QKostantRelation

open QOU.Core.QKostantSquare

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The raising operator of the particle. -/
def raise (E L : A) : A := (2 : R) • (E * L)
/-- The lowering operator of the particle. -/
def lowerOp (p : R) (F : A) : A := (2 * p) • F

theorem weight_eq {q p : R} {L d : A} (hd : (q - p) • d = 1 - L) : weight q p d = L := by
  rw [weight, hd, sub_sub_cancel]

theorem inv_mul_E {q p : R} (h : q * p = 1) {E K L : A} (KL : K * L = 1) (LK : L * K = 1)
    (hE : K * E = (q ^ 2) • (E * K)) : L * E = (p ^ 2) • (E * L) := by
  have h2 : p ^ 2 * q ^ 2 = 1 := by linear_combination (q * p + 1) * h
  have h3 : E * K = (p ^ 2) • (K * E) := by rw [hE, smul_smul, h2, one_smul]
  calc L * E = L * (E * K) * L := by rw [mul_assoc, mul_assoc, KL, mul_one]
    _ = (p ^ 2) • (E * L) := by
      rw [h3, mul_smul_comm, ← mul_assoc, LK, one_mul, smul_mul_assoc]

theorem F_mul_inv {p : R} {F K L : A} (KL : K * L = 1) (LK : L * K = 1)
    (hF : K * F = (p ^ 2) • (F * K)) : F * L = (p ^ 2) • (L * F) := by
  calc F * L = L * (K * F) * L := by rw [← mul_assoc L, LK, one_mul]
    _ = (p ^ 2) • (L * F) := by
      rw [hF, mul_smul_comm, smul_mul_assoc, mul_assoc, mul_assoc, KL, mul_one]

/-- The first law of the calculus. -/
theorem raise_law {q p : R} (h : q * p = 1) {E L d : A}
    (cancel : ∀ x : A, (q - p) • x = 0 → x = 0)
    (LE : L * E = (p ^ 2) • (E * L)) (hd : (q - p) • d = 1 - L) :
    d * raise (R := R) E L =
      p • raise (R := R) E L + (p ^ 2) • (raise (R := R) E L * d) := by
  have he : L * raise (R := R) E L = (p ^ 2) • (raise (R := R) E L * L) := by
    simp only [raise, mul_smul_comm, smul_mul_assoc]
    rw [← mul_assoc, LE, smul_mul_assoc, smul_comm]
  generalize raise (R := R) E L = e at he ⊢
  apply sub_eq_zero.mp; apply cancel
  have h1 : (q - p) • (d * e) = e - L * e := by rw [← smul_mul_assoc, hd, sub_mul, one_mul]
  have h2 : (q - p) • (e * d) = e - e * L := by rw [← mul_smul_comm, hd, mul_sub, mul_one]
  rw [smul_sub, smul_add, h1, smul_comm (q - p) (p ^ 2), h2, he]
  match_scalars
  · linear_combination (-1 : R) * h
  · ring

/-- The second law of the calculus. -/
theorem lower_law {q p : R} (h : q * p = 1) {F L d : A}
    (cancel : ∀ x : A, (q - p) • x = 0 → x = 0)
    (FL : F * L = (p ^ 2) • (L * F)) (hd : (q - p) • d = 1 - L) :
    lowerOp p F * d = p • lowerOp p F + (p ^ 2) • (d * lowerOp p F) := by
  have hf : lowerOp p F * L = (p ^ 2) • (L * lowerOp p F) := by
    simp only [lowerOp, mul_smul_comm, smul_mul_assoc]
    rw [FL, smul_comm]
  generalize lowerOp p F = f at hf ⊢
  apply sub_eq_zero.mp; apply cancel
  have h1 : (q - p) • (f * d) = f - f * L := by rw [← mul_smul_comm, hd, mul_sub, mul_one]
  have h2 : (q - p) • (d * f) = f - L * f := by rw [← smul_mul_assoc, hd, sub_mul, one_mul]
  rw [smul_sub, smul_add, h1, smul_comm (q - p) (p ^ 2), h2, hf]
  match_scalars
  · linear_combination (-1 : R) * h
  · ring

/-- The left side of the third relation is four commutators times the weight. -/
theorem third_diff {q p : R} (h : q * p = 1) {E F L : A}
    (FL : F * L = (p ^ 2) • (L * F)) :
    p • (raise (R := R) E L * lowerOp p F) - q • (lowerOp p F * raise (R := R) E L) =
      (4 : R) • ((E * F - F * E) * L) := by
  have h1 : L * F = (q ^ 2) • (F * L) := by
    have : q ^ 2 * p ^ 2 = 1 := by linear_combination (q * p + 1) * h
    rw [FL, smul_smul, this, one_smul]
  have h2 : E * L * F = (q ^ 2) • (E * F * L) := by
    rw [mul_assoc, h1, mul_smul_comm, mul_assoc]
  simp only [raise, lowerOp, smul_mul_assoc, mul_smul_comm, smul_smul, h2, sub_mul, smul_sub,
    ← mul_assoc]
  congr 2
  · linear_combination (4 * q * p + 4) * h
  · linear_combination 4 * h

/-- The third relation holds exactly when `E` and `F` have the commutator of the quantum group. -/
theorem thirdLaw_iff {q p : R} (h : q * p = 1) {E F K L d : A}
    (cancel : ∀ x : A, (q - p) • x = 0 → x = 0) (four : ∀ x : A, (4 : R) • x = 0 → x = 0)
    (KL : K * L = 1) (LK : L * K = 1)
    (FL : F * L = (p ^ 2) • (L * F)) (hd : (q - p) • d = 1 - L) :
    ThirdLaw q p d (raise (R := R) E L) (lowerOp p F) ↔
      (q - p) • (E * F - F * E) = K - L := by
  have h2 : (q - p) • (d * (1 + L)) = 1 - L * L := by
    rw [← smul_mul_assoc, hd]; noncomm_ring
  rw [ThirdLaw, third_diff h FL, weight_eq hd]
  constructor
  · intro h3
    have h4 : (E * F - F * E) * L = d * (1 + L) := by
      apply sub_eq_zero.mp; apply four; rw [smul_sub, h3, sub_self]
    calc (q - p) • (E * F - F * E)
        = ((q - p) • ((E * F - F * E) * L)) * K := by
          rw [smul_mul_assoc, mul_assoc, LK, mul_one]
      _ = K - L := by rw [h4, h2, sub_mul, one_mul, mul_assoc, LK, mul_one]
  · intro h3
    congr 1
    apply sub_eq_zero.mp; apply cancel
    rw [smul_sub, h2, ← smul_mul_assoc, h3, sub_mul, KL, sub_self]

/-- **The third relation from the quantum group.** With the weight laws of the quantum group, the
particle `d`, `2 E L`, `2 q⁻¹ F` satisfies both laws of the calculus, its weight operator is `L`,
and the third relation holds exactly when `E` and `F` have the commutator of the quantum group. -/
theorem q_kostant_relation_quantum_group {q p : R} (h : q * p = 1) {E F K L d : A}
    (cancel : ∀ x : A, (q - p) • x = 0 → x = 0) (four : ∀ x : A, (4 : R) • x = 0 → x = 0)
    (KL : K * L = 1) (LK : L * K = 1)
    (hE : K * E = (q ^ 2) • (E * K)) (hF : K * F = (p ^ 2) • (F * K))
    (hd : (q - p) • d = 1 - L) :
    weight q p d = L ∧
    d * raise (R := R) E L =
      p • raise (R := R) E L + (p ^ 2) • (raise (R := R) E L * d) ∧
    lowerOp p F * d = p • lowerOp p F + (p ^ 2) • (d * lowerOp p F) ∧
    (ThirdLaw q p d (raise (R := R) E L) (lowerOp p F) ↔
      (q - p) • (E * F - F * E) = K - L) :=
  ⟨weight_eq hd, raise_law h cancel (inv_mul_E h KL LK hE) hd,
    lower_law h cancel (F_mul_inv KL LK hF) hd,
    thirdLaw_iff h cancel four KL LK (F_mul_inv KL LK hF) hd⟩

end QOU.Core.QKostantRelation
