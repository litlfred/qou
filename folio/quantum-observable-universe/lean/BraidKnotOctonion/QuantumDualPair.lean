import BraidKnotOctonion.QuantumSl2RepAlgebra
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing

/-!
# The quantum dual pair `(U_q(sl₂), U_q(sl₂))` on functions of a quantum `2 × 2` matrix

The monomials in the entries `X_ij` of a quantum matrix are a basis of its algebra of functions. On
the powers of one entry act the operators of a `q`-oscillator (`Osc`): `x` raises the exponent `m`,
`d` lowers it with coefficient `[m]`, and `k = q^m`. The powers themselves are one
(`Osc.monomials`). Two oscillators give a representation of `U_q(sl₂)` (`Osc.rep`),

  `E = x ⊗ d`,  `F = d ⊗ x`,  `K = k ⊗ k⁻¹`.

Four oscillators, one for each entry, carry two actions through the coproduct: `U_q(sl₂)` acts on
the two rows inside each column (`colE`, `colF`, `colK`), and on the two columns inside each row
(`rowE`, `rowF`, `rowK`). These are Toledano Laredo's formulas (5.17)–(5.22) for `k = n = 2`.

* `dual_pair`: the two actions commute (`colKp_rowE` and the lemmas after it for the Cartan part).
* `quasiR_eq`: **the two quasi-`R`-matrices are the same operator.** The series
  `Σ_n c_n Eⁿ ⊗ Fⁿ` for the first and second column equals the series for the first and second row,
  term by term, because `E ⊗ F` is `x ⊗ d ⊗ d ⊗ x` in both cases. This is why the `R`-matrix of the
  first algebra is the quantum Weyl group operator of the second one, up to a Cartan factor
  (Theorem 6.5, which is not proved here).

All statements hold over any commutative ring with a unit `q`.

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), §5, Theorem 5.4, §6.
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct
open Algebra.TensorProduct (tmul_mul_tmul tmul_pow)

variable {R : Type*} [CommRing R] {q qi : R}

/-- A `q`-oscillator in an algebra `A`. -/
structure Osc (q qi : R) (A : Type*) [Ring A] [Algebra R A] where
  /-- Raises the exponent. -/
  x : A
  /-- Lowers the exponent `m`, with coefficient `[m]`. -/
  d : A
  /-- `q^m`. -/
  k : A
  /-- `q^{−m}`. -/
  ki : A
  k_ki : k * ki = 1
  ki_k : ki * k = 1
  kx : k * x = q • (x * k)
  kd : k * d = qi • (d * k)
  kix : ki * x = qi • (x * ki)
  kid : ki * d = q • (d * ki)
  dx : d * x = q • (x * d) + ki
  dx' : d * x = qi • (x * d) + k

namespace Osc

variable {A : Type*} [Ring A] [Algebra R A] (o : Osc q qi A)

/-- **Two oscillators give a representation of `U_q(sl₂)`.** -/
def rep {B : Type*} [Ring B] [Algebra R B] (p : Osc q qi B) (_ : q * qi = 1) :
    RepIn q qi (A ⊗[R] B) where
  E := o.x ⊗ₜ p.d
  F := o.d ⊗ₜ p.x
  Kp := o.k ⊗ₜ p.ki
  Km := o.ki ⊗ₜ p.k
  Kp_Km := by rw [tmul_mul_tmul, o.k_ki, p.ki_k]; rfl
  Km_Kp := by rw [tmul_mul_tmul, o.ki_k, p.k_ki]; rfl
  KE := by
    simp only [tmul_mul_tmul, o.kx, p.kid, smul_mul_assoc, mul_assoc, o.k_ki, p.ki_k, mul_one,
      TensorProduct.smul_tmul, TensorProduct.tmul_smul, smul_smul, pow_two]
  KF := by
    simp only [tmul_mul_tmul, o.kd, p.kix, smul_mul_assoc, mul_assoc, o.k_ki, p.ki_k, mul_one,
      TensorProduct.smul_tmul, TensorProduct.tmul_smul, smul_smul, pow_two]
  EF := by
    have h1 : (q - qi) • (o.x * o.d) = o.k - o.ki := by
      have := o.dx.symm.trans o.dx'
      rw [sub_smul, sub_eq_sub_iff_add_eq_add, this, add_comm]
    have h2 : (q - qi) • (p.x * p.d) = p.k - p.ki := by
      have := p.dx.symm.trans p.dx'
      rw [sub_smul, sub_eq_sub_iff_add_eq_add, this, add_comm]
    rw [tmul_mul_tmul, tmul_mul_tmul, o.dx, p.dx]
    have h3 : (o.x * o.d) ⊗ₜ[R] (q • (p.x * p.d) + p.ki) -
        (q • (o.x * o.d) + o.ki) ⊗ₜ[R] (p.x * p.d) =
        (o.x * o.d) ⊗ₜ[R] p.ki - o.ki ⊗ₜ[R] (p.x * p.d) := by
      rw [TensorProduct.tmul_add, TensorProduct.add_tmul, TensorProduct.tmul_smul,
        TensorProduct.smul_tmul']
      abel
    rw [h3, smul_sub, TensorProduct.smul_tmul', h1, ← TensorProduct.tmul_smul, h2,
      TensorProduct.sub_tmul, TensorProduct.tmul_sub]
    abel

/-! ### The two actions on four oscillators -/

variable {A₁₁ A₂₁ A₁₂ A₂₂ : Type*} [Ring A₁₁] [Algebra R A₁₁] [Ring A₂₁] [Algebra R A₂₁]
  [Ring A₁₂] [Algebra R A₁₂] [Ring A₂₂] [Algebra R A₂₂]
  (o₁₁ : Osc q qi A₁₁) (o₂₁ : Osc q qi A₂₁) (o₁₂ : Osc q qi A₁₂) (o₂₂ : Osc q qi A₂₂)

/-- `U_q(sl₂)` acting on the two rows, on the first column tensor the second. -/
def colRep (hq : q * qi = 1) : RepIn q qi ((A₁₁ ⊗[R] A₂₁) ⊗[R] (A₁₂ ⊗[R] A₂₂)) :=
  (o₁₁.rep o₂₁ hq).tensor hq (o₁₂.rep o₂₂ hq)

/-- Exchange of the middle factors: row by row to column by column. -/
noncomputable def swapMid (R A₁₁ A₁₂ A₂₁ A₂₂ : Type*) [CommRing R] [Ring A₁₁] [Algebra R A₁₁]
    [Ring A₂₁] [Algebra R A₂₁] [Ring A₁₂] [Algebra R A₁₂] [Ring A₂₂] [Algebra R A₂₂] :
    (A₁₁ ⊗[R] A₁₂) ⊗[R] (A₂₁ ⊗[R] A₂₂) →ₐ[R] (A₁₁ ⊗[R] A₂₁) ⊗[R] (A₁₂ ⊗[R] A₂₂) :=
  (Algebra.TensorProduct.tensorTensorTensorComm R R R R A₁₁ A₁₂ A₂₁ A₂₂).toAlgHom

lemma swapMid_tmul (a : A₁₁) (b : A₁₂) (c : A₂₁) (e : A₂₂) :
    swapMid R A₁₁ A₁₂ A₂₁ A₂₂ ((a ⊗ₜ b) ⊗ₜ (c ⊗ₜ e)) = (a ⊗ₜ c) ⊗ₜ (b ⊗ₜ e) := rfl

/-- `U_q(sl₂)` acting on the two columns, on the first row tensor the second. -/
noncomputable def rowRep (hq : q * qi = 1) :
    RepIn q qi ((A₁₁ ⊗[R] A₂₁) ⊗[R] (A₁₂ ⊗[R] A₂₂)) :=
  ((o₁₁.rep o₁₂ hq).tensor hq (o₂₁.rep o₂₂ hq)).map (swapMid R A₁₁ A₁₂ A₂₁ A₂₂)

/-- **The two quasi-`R`-matrices are the same operator.** -/
theorem quasiR_eq (s si : R) (hsi : s ^ 2 * si ^ 2 = 1) (M : ℕ)
    (o₁₁ : Osc (s ^ 2) (si ^ 2) A₁₁) (o₂₁ : Osc (s ^ 2) (si ^ 2) A₂₁)
    (o₁₂ : Osc (s ^ 2) (si ^ 2) A₁₂) (o₂₂ : Osc (s ^ 2) (si ^ 2) A₂₂) :
    rSum s si (o₁₁.rep o₂₁ hsi).E (o₁₂.rep o₂₂ hsi).F M =
      swapMid R A₁₁ A₁₂ A₂₁ A₂₂
        (rSum s si (o₁₁.rep o₁₂ hsi).E (o₂₁.rep o₂₂ hsi).F M) := by
  rw [rSum, rSum, map_sum]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [map_smul]
  congr 1
  simp only [rep, tmul_pow, swapMid_tmul]

section Commute

variable {o₁₁ o₂₁ o₁₂ o₂₂}

/-- Two pure tensors commute when their factors commute up to scalars of product `1`. -/
lemma commute_tmul {a a' : A₁₁} {b b' : A₂₁} {c c' : A₁₂} {e e' : A₂₂} {u₁ u₂ u₃ u₄ : R}
    (h₁ : a * a' = u₁ • (a' * a)) (h₂ : b * b' = u₂ • (b' * b)) (h₃ : c * c' = u₃ • (c' * c))
    (h₄ : e * e' = u₄ • (e' * e)) (hu : u₁ * u₂ * (u₃ * u₄) = 1) :
    Commute ((a ⊗ₜ[R] b) ⊗ₜ[R] (c ⊗ₜ[R] e)) ((a' ⊗ₜ[R] b') ⊗ₜ[R] (c' ⊗ₜ[R] e')) := by
  show _ * _ = _ * _
  simp only [tmul_mul_tmul, h₁, h₂, h₃, h₄, ← TensorProduct.smul_tmul', TensorProduct.tmul_smul,
    smul_smul]
  rw [show u₄ * u₃ * (u₂ * u₁) = 1 by rw [← hu]; ring, one_smul]

lemma commute_add_add {a b c e : A} (h1 : Commute a c) (h2 : Commute b e)
    (h : a * e + b * c = e * a + c * b) : Commute (a + b) (c + e) := by
  show (a + b) * (c + e) = (c + e) * (a + b)
  calc (a + b) * (c + e) = a * c + b * e + (a * e + b * c) := by noncomm_ring
    _ = c * a + e * b + (e * a + c * b) := by rw [h1.eq, h2.eq, h]
    _ = _ := by noncomm_ring

lemma one_q {B : Type*} [Ring B] [Algebra R B] (b : B) : (1 : B) * b = (1 : R) • (b * 1) := by simp
lemma q_one {B : Type*} [Ring B] [Algebra R B] (b : B) : b * (1 : B) = (1 : R) • (1 * b) := by simp
lemma self_q {B : Type*} [Ring B] [Algebra R B] (b : B) : b * b = (1 : R) • (b * b) := by simp

lemma xk (o : Osc q qi A) (hq : q * qi = 1) : o.x * o.k = qi • (o.k * o.x) := by
  rw [o.kx, smul_smul, mul_comm, hq, one_smul]
lemma dk (o : Osc q qi A) (hq : q * qi = 1) : o.d * o.k = q • (o.k * o.d) := by
  rw [o.kd, smul_smul, hq, one_smul]
lemma xki (o : Osc q qi A) (hq : q * qi = 1) : o.x * o.ki = q • (o.ki * o.x) := by
  rw [o.kix, smul_smul, hq, one_smul]
lemma dki (o : Osc q qi A) (hq : q * qi = 1) : o.d * o.ki = qi • (o.ki * o.d) := by
  rw [o.kid, smul_smul, mul_comm, hq, one_smul]
lemma kki (o : Osc q qi A) : o.k * o.ki = (1 : R) • (o.ki * o.k) := by simp [o.k_ki, o.ki_k]
lemma kik (o : Osc q qi A) : o.ki * o.k = (1 : R) • (o.k * o.ki) := by simp [o.k_ki, o.ki_k]

end Commute

lemma rowE_eq (hq : q * qi = 1) : (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).E =
      (o₁₁.x ⊗ₜ o₂₁.k) ⊗ₜ (o₁₂.d ⊗ₜ o₂₂.ki) + (1 ⊗ₜ o₂₁.x) ⊗ₜ (1 ⊗ₜ o₂₂.d) := map_add _ _ _

lemma rowF_eq (hq : q * qi = 1) : (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).F =
      (o₁₁.d ⊗ₜ 1) ⊗ₜ (o₁₂.x ⊗ₜ 1) + (o₁₁.ki ⊗ₜ o₂₁.d) ⊗ₜ (o₁₂.k ⊗ₜ o₂₂.x) := map_add _ _ _

lemma rowKp_eq (hq : q * qi = 1) : (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).Kp = (o₁₁.k ⊗ₜ o₂₁.k) ⊗ₜ (o₁₂.ki ⊗ₜ o₂₂.ki) := rfl

lemma rowKm_eq (hq : q * qi = 1) : (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).Km = (o₁₁.ki ⊗ₜ o₂₁.ki) ⊗ₜ (o₁₂.k ⊗ₜ o₂₂.k) := rfl

lemma colE_eq (hq : q * qi = 1) : (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).E =
      (o₁₁.x ⊗ₜ o₂₁.d) ⊗ₜ (o₁₂.k ⊗ₜ o₂₂.ki) + (1 ⊗ₜ 1) ⊗ₜ (o₁₂.x ⊗ₜ o₂₂.d) := rfl

lemma colF_eq (hq : q * qi = 1) : (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).F =
      (o₁₁.d ⊗ₜ o₂₁.x) ⊗ₜ (1 ⊗ₜ 1) + (o₁₁.ki ⊗ₜ o₂₁.k) ⊗ₜ (o₁₂.d ⊗ₜ o₂₂.x) := rfl

lemma colKp_eq (hq : q * qi = 1) : (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).Kp = (o₁₁.k ⊗ₜ o₂₁.ki) ⊗ₜ (o₁₂.k ⊗ₜ o₂₂.ki) := rfl

lemma colKm_eq (hq : q * qi = 1) : (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).Km = (o₁₁.ki ⊗ₜ o₂₁.k) ⊗ₜ (o₁₂.ki ⊗ₜ o₂₂.k) := rfl

lemma colE_rowE (hq : q * qi = 1) : Commute (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).E
    (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).E := by
  rw [colE_eq, rowE_eq]
  refine commute_add_add (commute_tmul (self_q _) (o₂₁.dk hq) o₁₂.kd (self_q _) (by linear_combination hq))
    (commute_tmul (one_q _) (one_q _) (q_one _) (self_q _) (by ring)) ?_
  simp only [tmul_mul_tmul, mul_one, one_mul, kid, dx', TensorProduct.tmul_smul,
    ← TensorProduct.smul_tmul', TensorProduct.tmul_add, TensorProduct.add_tmul, smul_add,
    smul_smul, mul_comm qi q, hq, one_smul]
  abel

lemma colE_rowF (hq : q * qi = 1) : Commute (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).E
    (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).F := by
  rw [colE_eq, rowF_eq]
  rw [add_comm ((o₁₁.d ⊗ₜ[R] 1) ⊗ₜ[R] _)]
  refine commute_add_add (commute_tmul (o₁₁.xki hq) (self_q _) (self_q _) o₂₂.kix (by linear_combination hq))
    (commute_tmul (one_q _) (one_q _) (self_q _) (q_one _) (by ring)) ?_
  simp only [tmul_mul_tmul, mul_one, one_mul, kx, dx, TensorProduct.tmul_smul,
    ← TensorProduct.smul_tmul', TensorProduct.tmul_add, TensorProduct.add_tmul, smul_add]
  abel

lemma colE_rowKp (hq : q * qi = 1) : Commute (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).E
    (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).Kp := by
  rw [colE_eq, rowKp_eq]
  exact (commute_tmul (o₁₁.xk hq) (o₂₁.dk hq) o₁₂.kki (self_q _) (by linear_combination hq)).add_left
    (commute_tmul (one_q _) (one_q _) (o₁₂.xki hq) (o₂₂.dki hq) (by linear_combination hq))

lemma colE_rowKm (hq : q * qi = 1) : Commute (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).E
    (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).Km := by
  rw [colE_eq, rowKm_eq]
  exact (commute_tmul (o₁₁.xki hq) (o₂₁.dki hq) (self_q _) o₂₂.kik (by linear_combination hq)).add_left
    (commute_tmul (one_q _) (one_q _) (o₁₂.xk hq) (o₂₂.dk hq) (by linear_combination hq))

lemma colF_rowE (hq : q * qi = 1) : Commute (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).F
    (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).E := by
  rw [colF_eq, rowE_eq]
  rw [add_comm ((o₁₁.x ⊗ₜ[R] o₂₁.k) ⊗ₜ[R] _)]
  refine commute_add_add (commute_tmul (q_one _) (self_q _) (one_q _) (one_q _) (by ring))
    (commute_tmul o₁₁.kix (self_q _) (self_q _) (o₂₂.xki hq) (by linear_combination hq)) ?_
  simp only [tmul_mul_tmul, mul_one, one_mul, kx, dx, TensorProduct.tmul_smul,
    ← TensorProduct.smul_tmul', TensorProduct.tmul_add, TensorProduct.add_tmul, smul_add]
  abel

lemma colF_rowF (hq : q * qi = 1) : Commute (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).F
    (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).F := by
  rw [colF_eq, rowF_eq]
  refine commute_add_add (commute_tmul (self_q _) (q_one _) (one_q _) (one_q _) (by ring))
    (commute_tmul (self_q _) o₂₁.kd (o₁₂.dk hq) (self_q _) (by linear_combination hq)) ?_
  simp only [tmul_mul_tmul, mul_one, one_mul, kid, dx', TensorProduct.tmul_smul,
    ← TensorProduct.smul_tmul', TensorProduct.tmul_add, TensorProduct.add_tmul, smul_add,
    smul_smul, mul_comm qi q, hq, one_smul]
  abel

lemma colF_rowKp (hq : q * qi = 1) : Commute (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).F
    (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).Kp := by
  rw [colF_eq, rowKp_eq]
  exact (commute_tmul (o₁₁.dk hq) (o₂₁.xk hq) (one_q _) (one_q _) (by linear_combination hq)).add_left
    (commute_tmul o₁₁.kik (self_q _) (o₁₂.dki hq) (o₂₂.xki hq) (by linear_combination hq))

lemma colF_rowKm (hq : q * qi = 1) : Commute (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).F
    (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).Km := by
  rw [colF_eq, rowKm_eq]
  exact (commute_tmul (o₁₁.dki hq) (o₂₁.xki hq) (one_q _) (one_q _) (by linear_combination hq)).add_left
    (commute_tmul (self_q _) o₂₁.kki (o₁₂.dk hq) (o₂₂.xk hq) (by linear_combination hq))

lemma colKp_rowE (hq : q * qi = 1) : Commute (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).Kp
    (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).E := by
  rw [colKp_eq, rowE_eq]
  exact (commute_tmul o₁₁.kx o₂₁.kik o₁₂.kd (self_q _) (by linear_combination hq)).add_right
    (commute_tmul (q_one _) o₂₁.kix (q_one _) o₂₂.kid (by linear_combination hq))

lemma colKp_rowF (hq : q * qi = 1) : Commute (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).Kp
    (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).F := by
  rw [colKp_eq, rowF_eq]
  exact (commute_tmul o₁₁.kd (q_one _) o₁₂.kx (q_one _) (by linear_combination hq)).add_right
    (commute_tmul o₁₁.kki o₂₁.kid (self_q _) o₂₂.kix (by linear_combination hq))

lemma colKp_rowKp (hq : q * qi = 1) : Commute (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).Kp
    (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).Kp := by
  rw [colKp_eq, rowKp_eq]
  exact commute_tmul (self_q _) o₂₁.kik o₁₂.kki (self_q _) (by ring)

lemma colKp_rowKm (hq : q * qi = 1) : Commute (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).Kp
    (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).Km := by
  rw [colKp_eq, rowKm_eq]
  exact commute_tmul o₁₁.kki (self_q _) (self_q _) o₂₂.kik (by ring)

lemma colKm_rowE (hq : q * qi = 1) : Commute (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).Km
    (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).E := by
  rw [colKm_eq, rowE_eq]
  refine Commute.add_right ?_ ?_
  · exact commute_tmul o₁₁.kix (self_q _) o₁₂.kid o₂₂.kki (by linear_combination hq)
  · exact commute_tmul (q_one _) o₂₁.kx (q_one _) o₂₂.kd (by linear_combination hq)

lemma colKm_rowF (hq : q * qi = 1) : Commute (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).Km
    (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).F := by
  rw [colKm_eq, rowF_eq]
  exact (commute_tmul o₁₁.kid (q_one _) o₁₂.kix (q_one _) (by linear_combination hq)).add_right
    (commute_tmul (self_q _) o₂₁.kd o₁₂.kik o₂₂.kx (by linear_combination hq))

lemma colKm_rowKp (hq : q * qi = 1) : Commute (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).Km
    (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).Kp := by
  rw [colKm_eq, rowKp_eq]
  exact commute_tmul o₁₁.kik (self_q _) (self_q _) o₂₂.kki (by ring)

lemma colKm_rowKm (hq : q * qi = 1) : Commute (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).Km
    (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).Km := by
  rw [colKm_eq, rowKm_eq]
  exact commute_tmul (self_q _) o₂₁.kki o₁₂.kik (self_q _) (by ring)

/-- **The two actions commute.** For the Cartan generators see `colKp_rowE` and the lemmas after
it. -/
theorem dual_pair (hq : q * qi = 1) :
    Commute (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).E (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).E ∧
    Commute (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).E (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).F ∧
    Commute (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).F (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).E ∧
    Commute (colRep o₁₁ o₂₁ o₁₂ o₂₂ hq).F (rowRep o₁₁ o₂₁ o₁₂ o₂₂ hq).F :=
  ⟨colE_rowE o₁₁ o₂₁ o₁₂ o₂₂ hq,
    colE_rowF o₁₁ o₂₁ o₁₂ o₂₂ hq,
    colF_rowE o₁₁ o₂₁ o₁₂ o₂₂ hq,
    colF_rowF o₁₁ o₂₁ o₁₂ o₂₂ hq⟩

/-! ### The oscillator on the powers of a variable -/

/-- The powers `X^m`: `x X^m = X^{m+1}`, `d X^m = [m] X^{m-1}`, `k X^m = q^m X^m`. -/
noncomputable def monomials (hq : q * qi = 1) : Osc q qi (Module.End R (ℕ →₀ R)) :=
  let op : (ℕ → ℕ →₀ R) → Module.End R (ℕ →₀ R) := fun f => Finsupp.linearCombination R f
  have h : ∀ f m (r : R), op f (Finsupp.single m r) = r • f m := fun f m r =>
    Finsupp.linearCombination_single R r m
  have ext' : ∀ {f g : Module.End R (ℕ →₀ R)},
      (∀ m, f (Finsupp.single m 1) = g (Finsupp.single m 1)) → f = g := fun hfg =>
    Finsupp.lhom_ext fun m r => by
      rw [← mul_one r, ← smul_eq_mul, ← Finsupp.smul_single, map_smul, map_smul, hfg]
  have hq' : qi * q = 1 := by rw [mul_comm, hq]
  have hp : ∀ m, q ^ m * qi ^ m = 1 := fun m => by rw [← mul_pow, hq, one_pow]
  have hs : ∀ m, qintOf q qi (m + 1) = q * qintOf q qi m + qi ^ m := fun m => by
    have h0 : ∀ m, qintOf q qi (m + 1) = q ^ m + qi * qintOf q qi m := qintOf_succ q qi
    induction m with
    | zero => simp
    | succ m ih => rw [h0 (m + 1)]; linear_combination qi * ih - q * h0 m
  { x := op fun m => Finsupp.single (m + 1) 1
    d := op fun m => Finsupp.single (m - 1) (qintOf q qi m)
    k := op fun m => Finsupp.single m (q ^ m)
    ki := op fun m => Finsupp.single m (qi ^ m)
    k_ki := ext' fun m => by
      simp only [Module.End.mul_apply, LinearMap.smul_apply, h, smul_smul, one_smul,
        Finsupp.smul_single, smul_eq_mul, mul_one, Module.End.one_apply]
      rw [mul_comm, hp]
    ki_k := ext' fun m => by
      simp only [Module.End.mul_apply, LinearMap.smul_apply, h, smul_smul, one_smul,
        Finsupp.smul_single, smul_eq_mul, mul_one, Module.End.one_apply]
      rw [hp]
    kx := ext' fun m => by
      simp only [Module.End.mul_apply, LinearMap.smul_apply, h, smul_smul, one_smul,
        Finsupp.smul_single, smul_eq_mul, mul_one, Module.End.one_apply]
      rw [pow_succ']
    kd := ext' fun m => by
      simp only [Module.End.mul_apply, LinearMap.smul_apply, h, smul_smul, one_smul,
        Finsupp.smul_single, smul_eq_mul, mul_one, Module.End.one_apply]
      rcases m with _ | m
      · simp
      · congr 1; rw [Nat.add_sub_cancel, pow_succ']
        linear_combination -(qintOf q qi (m + 1) * q ^ m) * hq
    kix := ext' fun m => by
      simp only [Module.End.mul_apply, LinearMap.smul_apply, h, smul_smul, one_smul,
        Finsupp.smul_single, smul_eq_mul, mul_one, Module.End.one_apply]
      rw [pow_succ']
    kid := ext' fun m => by
      simp only [Module.End.mul_apply, LinearMap.smul_apply, h, smul_smul, one_smul,
        Finsupp.smul_single, smul_eq_mul, mul_one, Module.End.one_apply]
      rcases m with _ | m
      · simp
      · congr 1; rw [Nat.add_sub_cancel, pow_succ']
        linear_combination -(qintOf q qi (m + 1) * qi ^ m) * hq
    dx := ext' fun m => by
      rw [LinearMap.add_apply, LinearMap.smul_apply]
      simp only [Module.End.mul_apply, h, one_smul, Finsupp.smul_single, smul_eq_mul, mul_one,
        Nat.add_sub_cancel]
      rcases m with _ | m
      · simp
      · rw [Nat.add_sub_cancel, ← Finsupp.single_add, hs]
    dx' := ext' fun m => by
      rw [LinearMap.add_apply, LinearMap.smul_apply]
      simp only [Module.End.mul_apply, h, one_smul, Finsupp.smul_single, smul_eq_mul, mul_one,
        Nat.add_sub_cancel]
      rcases m with _ | m
      · simp
      · rw [Nat.add_sub_cancel, ← Finsupp.single_add, qintOf_succ]; congr 1; ring }

end Osc

end QOU.Mass.QuantumSl2.Alg
