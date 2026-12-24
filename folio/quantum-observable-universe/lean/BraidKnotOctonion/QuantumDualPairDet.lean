import BraidKnotOctonion.QuantumDualPair

/-!
# The quantum determinant commutes with both actions of the dual pair

On functions of a quantum `2 × 2` matrix, in the monomial basis, multiplication by the quantum
determinant is the operator

  `D = q x₁₁ k₂₁ k₁₂ x₂₂ − x₂₁ x₁₂`

in the four `q`-oscillators (`Osc.det`). It commutes with the action on the rows and with the action
on the columns (`det_colE`, `det_colF`, `det_colKp`, `det_rowE`, `det_rowF`, `det_rowKp`).

So the vectors `D^i X₁₁^p X₁₂^r` are highest-weight vectors for the row algebra, and the column
algebra moves them as it moves `X₁₁^p X₁₂^r` (`rowE_det_pow`, `colE_det_pow`): Toledano Laredo's
Lemma 6.1 and Lemma 6.3 without the sums over `q`-binomials.

All statements hold over any commutative ring with a unit `q`.

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), §6, Lemmas 6.1 and 6.3.
-/

namespace QOU.Mass.QuantumSl2.Alg.Osc

open QOU.Mass.QuantumSl2
open scoped TensorProduct
open Algebra.TensorProduct (tmul_mul_tmul)

variable {R : Type*} [CommRing R] {q qi : R}
variable {A₁₁ A₂₁ A₁₂ A₂₂ : Type*} [Ring A₁₁] [Algebra R A₁₁] [Ring A₂₁] [Algebra R A₂₁]
  [Ring A₁₂] [Algebra R A₁₂] [Ring A₂₂] [Algebra R A₂₂]
  (o₁₁ : Osc q qi A₁₁) (o₂₁ : Osc q qi A₂₁) (o₁₂ : Osc q qi A₁₂) (o₂₂ : Osc q qi A₂₂)

/-- Multiplication by the quantum determinant. -/
def det : (A₁₁ ⊗[R] A₂₁) ⊗[R] (A₁₂ ⊗[R] A₂₂) :=
  ((q • o₁₁.x) ⊗ₜ o₂₁.k) ⊗ₜ (o₁₂.k ⊗ₜ o₂₂.x) + ((-1) ⊗ₜ o₂₁.x) ⊗ₜ (o₁₂.x ⊗ₜ 1)

lemma smul_q {B : Type*} [Ring B] [Algebra R B] {a b : B} {u : R} (r : R)
    (h : a * b = u • (b * a)) : (r • a) * b = u • (b * (r • a)) := by
  rw [smul_mul_assoc, h, mul_smul_comm, smul_comm]

lemma neg_q {B : Type*} [Ring B] [Algebra R B] (b : B) :
    (-1 : B) * b = (1 : R) • (b * (-1)) := by simp

theorem det_rowE (hq : q * qi = 1) :
    Commute (det o₁₁ o₂₁ o₁₂ o₂₂) (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).E := by
  rw [det, rowE_eq]
  refine commute_add_add (commute_tmul (smul_q q (self_q _)) (self_q _) o₁₂.kd (o₂₂.xki hq)
    (by linear_combination hq))
    (commute_tmul (neg_q _) (self_q _) (q_one _) (one_q _)
    (by ring)) ?_
  simp only [tmul_mul_tmul, mul_one, one_mul, neg_mul, mul_neg, mul_smul_comm,
    kx, o₂₂.dx, o₁₂.dx']
  simp only [TensorProduct.neg_tmul, TensorProduct.tmul_smul,
    ← TensorProduct.smul_tmul', TensorProduct.tmul_add, TensorProduct.add_tmul,
    smul_neg, smul_smul, mul_comm qi q, hq, one_smul]
  abel

theorem det_rowF (hq : q * qi = 1) :
    Commute (det o₁₁ o₂₁ o₁₂ o₂₂) (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).F := by
  rw [det, rowF_eq, add_comm ((o₁₁.d ⊗ₜ[R] 1) ⊗ₜ[R] _)]
  refine commute_add_add (commute_tmul (smul_q q (o₁₁.xki hq)) o₂₁.kd (self_q _) (self_q _)
    (by linear_combination hq))
    (commute_tmul (neg_q _) (q_one _) (self_q _) (one_q _)
    (by ring)) ?_
  simp only [tmul_mul_tmul, mul_one, one_mul, neg_mul, mul_neg, smul_mul_assoc, mul_smul_comm,
    kx, o₁₁.dx, o₂₁.dx']
  simp only [TensorProduct.neg_tmul, TensorProduct.tmul_smul,
    ← TensorProduct.smul_tmul', TensorProduct.tmul_add, TensorProduct.add_tmul, smul_add,
    smul_neg, smul_smul, hq, one_smul]
  abel

theorem det_colE (hq : q * qi = 1) :
    Commute (det o₁₁ o₂₁ o₁₂ o₂₂) (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).E := by
  rw [det, colE_eq]
  refine commute_add_add (commute_tmul (smul_q q (self_q _)) o₂₁.kd (self_q _) (o₂₂.xki hq)
    (by linear_combination hq))
    (commute_tmul (neg_q _) (q_one _) (self_q _) (one_q _)
    (by ring)) ?_
  simp only [tmul_mul_tmul, mul_one, one_mul, neg_mul, mul_neg, mul_smul_comm,
    kx, o₂₂.dx, o₂₁.dx']
  simp only [TensorProduct.neg_tmul, TensorProduct.tmul_smul,
    ← TensorProduct.smul_tmul', TensorProduct.tmul_add, TensorProduct.add_tmul, smul_add,
    smul_neg, smul_smul, hq, one_smul]
  abel

theorem det_colF (hq : q * qi = 1) :
    Commute (det o₁₁ o₂₁ o₁₂ o₂₂) (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).F := by
  rw [det, colF_eq, add_comm ((o₁₁.d ⊗ₜ[R] o₂₁.x) ⊗ₜ[R] _)]
  refine commute_add_add (commute_tmul (smul_q q (o₁₁.xki hq)) (self_q _) o₁₂.kd (self_q _)
    (by linear_combination hq))
    (commute_tmul (neg_q _) (self_q _) (q_one _) (one_q _)
    (by ring)) ?_
  simp only [tmul_mul_tmul, mul_one, one_mul, neg_mul, mul_neg, smul_mul_assoc, mul_smul_comm,
    kx, o₁₁.dx, o₁₂.dx']
  simp only [TensorProduct.neg_tmul, TensorProduct.tmul_smul,
    ← TensorProduct.smul_tmul', TensorProduct.tmul_add, TensorProduct.add_tmul, smul_add,
    smul_neg, smul_smul, mul_comm qi q, hq, one_smul]
  abel

theorem det_rowKp (hq : q * qi = 1) :
    Commute (det o₁₁ o₂₁ o₁₂ o₂₂) (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).Kp := by
  rw [det, rowKp_eq]
  refine Commute.add_left ?_ ?_
  · exact commute_tmul (smul_q q (o₁₁.xk hq)) (self_q _) o₁₂.kki (o₂₂.xki hq)
      (by linear_combination hq)
  · exact commute_tmul (neg_q _) (o₂₁.xk hq) (o₁₂.xki hq) (one_q _)
      (by linear_combination hq)

theorem det_colKp (hq : q * qi = 1) :
    Commute (det o₁₁ o₂₁ o₁₂ o₂₂) (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).Kp := by
  rw [det, colKp_eq]
  refine Commute.add_left ?_ ?_
  · exact commute_tmul (smul_q q (o₁₁.xk hq)) o₂₁.kki (self_q _) (o₂₂.xki hq)
      (by linear_combination hq)
  · exact commute_tmul (neg_q _) (o₂₁.xki hq) (o₁₂.xk hq) (one_q _)
      (by linear_combination hq)

/-- `E D^i = D^i E` for the action on the columns. -/
theorem rowE_det_pow (hq : q * qi = 1) (i : ℕ) :
    Commute (det o₁₁ o₂₁ o₁₂ o₂₂ ^ i) (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).E :=
  (det_rowE o₁₁ o₂₁ o₁₂ o₂₂ hq).pow_left i

/-- `E D^i = D^i E` for the action on the rows: `D^i v` is a highest-weight vector when `v` is. -/
theorem colE_det_pow (hq : q * qi = 1) (i : ℕ) :
    Commute (det o₁₁ o₂₁ o₁₂ o₂₂ ^ i) (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).E :=
  (det_colE o₁₁ o₂₁ o₁₂ o₂₂ hq).pow_left i

end QOU.Mass.QuantumSl2.Alg.Osc
