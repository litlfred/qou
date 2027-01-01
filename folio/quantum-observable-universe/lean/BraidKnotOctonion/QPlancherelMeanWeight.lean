import BraidKnotOctonion.QPlancherelProcess
import Mathlib.Algebra.DualNumber

/-!
# The mean of `b(λ)` under the q-Plancherel measure

Over every commutative ring in which the q-integers are units,

`∑_λ M_{n,q}(λ) b(λ) = ∑_λ M_{n,q}(λ) ∑_{□ ∈ λ} e(h(□))`, `e(h) {h}_q = ∑_{i < h} i qⁱ`.

The total mass of `M_{n,q}` is one for every `q`. Over the dual numbers this holds for
`q (1 + ε)`, and the coefficient of `ε` is the identity: `q^b` contributes `b`, and `{h}_q`
contributes `e(h)`.

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2.
-/

set_option autoImplicit false

open Finset QOU.SchurWeyl QOU.Mathlib DualNumber
open QOU.QBeta.WenzlWeight (nPart)

namespace QOU.QPlancherelProcess

variable {R : Type*} [CommRing R]

/-- `1 + x ε`. -/
def oneAdd (x : R) : R[ε] := 1 + TrivSqZeroExt.inr x

theorem oneAdd_mul (x y : R) : oneAdd x * oneAdd y = oneAdd (x + y) := by
  simp only [oneAdd, add_mul, mul_add, one_mul, mul_one, TrivSqZeroExt.inr_mul_inr, add_zero,
    TrivSqZeroExt.inr_add]
  abel

theorem oneAdd_zero : oneAdd (0 : R) = 1 := by simp [oneAdd]

theorem oneAdd_pow (x : R) (n : ℕ) : oneAdd x ^ n = oneAdd (n * x) := by
  induction n with
  | zero => simp [oneAdd_zero]
  | succ n ih => rw [pow_succ, ih, oneAdd_mul]; congr 1; push_cast; ring

theorem prod_oneAdd {ι : Type*} (s : Finset ι) (f : ι → R) :
    ∏ i ∈ s, oneAdd (f i) = oneAdd (∑ i ∈ s, f i) := by
  induction s using Finset.cons_induction with
  | empty => simp [oneAdd_zero]
  | cons a s ha ih => rw [prod_cons, ih, oneAdd_mul, sum_cons]

theorem isUnit_oneAdd (x : R) : IsUnit (oneAdd x) :=
  IsUnit.of_mul_eq_one (a := _) (oneAdd (-x)) (by rw [oneAdd_mul, add_neg_cancel, oneAdd_zero])

/-- `{h}_{q(1+ε)} = {h}_q (1 + e(h) ε)`. -/
theorem qnum_oneAdd (q : R) {h : ℕ} {e : R} (he : e * qnum q h = ∑ i ∈ range h, i * q ^ i) :
    qnum (TrivSqZeroExt.inl q * oneAdd 1) h = TrivSqZeroExt.inl (qnum q h) * oneAdd e := by
  have h1 : ∀ x y : R, (TrivSqZeroExt.inl x * oneAdd y : R[ε]) =
      TrivSqZeroExt.inl x + TrivSqZeroExt.inr (y * x) := fun x y => by
    rw [oneAdd, mul_add, mul_one, TrivSqZeroExt.inl_mul_inr, smul_eq_mul, mul_comm x y]
  have h2 : ∀ i : ℕ, (TrivSqZeroExt.inl q * oneAdd 1 : R[ε]) ^ i =
      TrivSqZeroExt.inl (q ^ i) + TrivSqZeroExt.inr (i * q ^ i) := fun i => by
    rw [mul_pow, oneAdd_pow, mul_one, TrivSqZeroExt.inl_pow, h1]
  rw [h1 (qnum q h), he, qnum, qnum, sum_congr rfl fun i _ => h2 i]
  rw [sum_add_distrib, TrivSqZeroExt.inl_sum, TrivSqZeroExt.inr_sum]

/-- **The mean of `b(λ)`**, from the total mass over the dual numbers. -/
-- Ref: [feray-meliot2012] Definition 1
theorem sum_qPlancherel_mul_nPart {q : R} (hq : ∀ k, 0 < k → IsUnit (qnum q k)) {e : ℕ → R}
    (he : ∀ h, 0 < h → e h * qnum q h = ∑ i ∈ range h, i * q ^ i) (n : ℕ) :
    ∑ μ : Level n, qPlancherel q μ.1 * (nPart μ.1 : R) =
      ∑ μ : Level n, qPlancherel q μ.1 * ∑ c ∈ μ.1.cells, e (hookLength μ.1 c) := by
  set Q : R[ε] := TrivSqZeroExt.inl q * oneAdd 1 with hQ
  have hinl : ∀ x : R, IsUnit x → IsUnit (TrivSqZeroExt.inl x : R[ε]) := fun x hx =>
    hx.map (TrivSqZeroExt.inlHom R R)
  have hQu : ∀ k, 0 < k → IsUnit (qnum Q k) := fun k hk => by
    rw [hQ, qnum_oneAdd q (he k hk)]
    exact (hinl _ (hq k hk)).mul (isUnit_oneAdd _)
  have hH : ∀ μ : YoungDiagram, hookProd Q μ =
      TrivSqZeroExt.inl (hookProd q μ) * oneAdd (∑ c ∈ μ.cells, e (hookLength μ c)) := fun μ => by
    rw [hookProd, prod_congr rfl fun c hc => qnum_oneAdd q (he _ (hookLength_pos hc)),
      prod_mul_distrib, prod_oneAdd, hookProd]
    exact congrArg (· * _) (map_prod (TrivSqZeroExt.inlHom R R) _ _).symm
  have hM : ∀ μ : YoungDiagram, qPlancherel Q μ = TrivSqZeroExt.inl (qPlancherel q μ) *
      oneAdd (nPart μ - ∑ c ∈ μ.cells, e (hookLength μ c)) := fun μ => by
    refine (isUnit_hookProd hQu μ).mul_left_cancel ?_
    have h1 : hookProd Q μ * qPlancherel Q μ = Q ^ nPart μ * numStandardYoungTableaux μ := by
      rw [qPlancherel_eq hQu, ← mul_assoc, mul_left_comm,
        Ring.mul_inverse_cancel _ (isUnit_hookProd hQu μ), mul_one]
    have h2 : hookProd q μ * qPlancherel q μ = q ^ nPart μ * numStandardYoungTableaux μ := by
      rw [qPlancherel_eq hq, ← mul_assoc, mul_left_comm,
        Ring.mul_inverse_cancel _ (isUnit_hookProd hq μ), mul_one]
    rw [h1, hH, mul_mul_mul_comm, oneAdd_mul, ← TrivSqZeroExt.inl_mul, h2, add_sub_cancel, hQ,
      mul_pow, oneAdd_pow, mul_one, TrivSqZeroExt.inl_mul, TrivSqZeroExt.inl_pow,
      TrivSqZeroExt.inl_natCast]
    ring
  have hs := (feray_meliot_proposition_2_1 hQu n).2.2
  simp only [hM, oneAdd, mul_add, mul_one, TrivSqZeroExt.inl_mul_inr] at hs
  have h3 := congrArg TrivSqZeroExt.snd hs
  simp only [TrivSqZeroExt.snd_sum, TrivSqZeroExt.snd_add, TrivSqZeroExt.snd_inl,
    TrivSqZeroExt.snd_inr, TrivSqZeroExt.snd_one, zero_add, smul_eq_mul, mul_sub,
    sum_sub_distrib] at h3
  exact sub_eq_zero.mp h3

end QOU.QPlancherelProcess
