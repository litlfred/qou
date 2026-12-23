import CompactQuantumMetrics.OqSL

/-!
# The square of the antipode of `O_q(SL_n)`

`S² (x i j) = q ^ (2 (i - j)) x i j`, for every `n`, every commutative ring and every unit `q`.
The transposed array satisfies the FRT relations too, and its cofactors are the transposed cofactors
with the weight `q ^ (2 (i - j))`. So `x` with these weights inverts the array of cofactors in the
opposite order of the factors. The square of the antipode does the same, and an inverse is unique.
-/

namespace QOU.AlgebraicSubstrate.OqMat

open scoped TensorProduct
open QExterior MulOpposite

variable {R : Type*} [CommRing R] {q : Rˣ} {n : ℕ}

variable (q) in
/-- The weight `q ^ (2 (i - j))`. -/
def sqWeight (i j : Fin n) : Rˣ := q ^ (2 * ((i : ℤ) - j))

/-- Swapping the two signs in `signUnit q i * (signUnit q j)⁻¹` costs the weight
`q ^ (2 (i - j))`. -/
theorem signUnit_mul_inv (i j : Fin n) : signUnit q i * (signUnit q j)⁻¹ =
    sqWeight q i j * (signUnit q j * (signUnit q i)⁻¹) := by
  have h : ∀ a b : Fin n, signUnit q a * (signUnit q b)⁻¹ = (-q) ^ ((a : ℤ) - b) := fun a b => by
    rw [signUnit, signUnit, zpow_sub, zpow_natCast, zpow_natCast]
  rw [h, h, sqWeight, zpow_mul,
    show (q ^ (2 : ℤ) : Rˣ) = (-q) ^ (2 : ℤ) from (even_two.neg_zpow q).symm, ← zpow_mul,
    ← zpow_add]
  congr 1
  ring

/-- The cofactors of the transposed array. -/
theorem cofactor_transpose {B : Type*} [Ring B] [Algebra R B] {y : Fin n → Fin n → B}
    (hy : IsFRT (R := R) (q := q) y) (i j : Fin n) :
    cofactor q (fun a b => y b a) i j = (sqWeight q i j : R) • cofactor q y j i := by
  rw [cofactor, cofactor, minor_transpose hy, smul_smul, ← Units.val_mul, signUnit_mul_inv]

/-- The weighted generators are inverse to the cofactors in the opposite order. -/
theorem sum_cofactor_mul_sqWeight (l k : Fin n) :
    ∑ a, cofactor q (slx R q n) a l * ((sqWeight q k a : R) • slx R q n k a) =
      if l = k then 1 else 0 := by
  have h := cofactor_mul (isFRT_slx (R := R) (q := q) (n := n)).transpose l k
  rw [minor_transpose isFRT_slx, det_slx] at h
  have hw : ∀ a, (sqWeight q k a : R) = (sqWeight q k l : R) * sqWeight q l a := fun a => by
    rw [← Units.val_mul, sqWeight, sqWeight, sqWeight, ← zpow_add]
    congr 2
    ring
  calc _ = (sqWeight q k l : R) •
        ∑ a, cofactor q (fun a b => slx R q n b a) l a * slx R q n k a := by
        rw [Finset.smul_sum]
        refine Finset.sum_congr rfl fun a _ => ?_
        rw [cofactor_transpose isFRT_slx, smul_mul_assoc, mul_smul_comm, hw, mul_smul]
    _ = _ := by
        rw [h]
        split_ifs with hlk
        · rw [hlk, sqWeight, sub_self, mul_zero, zpow_zero, Units.val_one, one_smul]
        · rw [smul_zero]

/-- **The square of the antipode** on the generators of `O_q(SL_n)`. -/
theorem antipode_antipode_slx (i j : Fin n) :
    HopfAlgebra.antipode R (HopfAlgebra.antipode R (slx R q n i j)) =
      (sqWeight q i j : R) • slx R q n i j := by
  set S : OqSL R q n → OqSL R q n := fun a => unop (slAntipode R q n a) with hS
  have hSa : ∀ a, HopfAlgebra.antipode R a = S a := fun a => rfl
  have hmul : ∀ a b, S (a * b) = S b * S a := fun a b => by simp [hS]
  have hsum : ∀ f : Fin n → OqSL R q n, S (∑ l, f l) = ∑ l, S (f l) := fun f => by simp [hS]
  have hx : ∀ a b, S (slx R q n a b) = cofactor q (slx R q n) a b := fun a b => antipode_slx a b
  -- the square of the antipode is a right inverse of the cofactors in the opposite order
  have h1 : ∀ a b, ∑ l, S (S (slx R q n l b)) * cofactor q (slx R q n) a l =
      if a = b then 1 else 0 := fun a b => by
    have h := congrArg S (slx_mul_cofactor (R := R) (q := q) a b)
    rw [hsum] at h
    simp only [hmul, hx] at h
    simp only [hx]
    rw [h]
    split_ifs <;> simp [hS]
  -- the inverse is unique
  calc S (S (slx R q n i j))
      = ∑ l, S (S (slx R q n l j)) * ∑ a, cofactor q (slx R q n) a l *
          ((sqWeight q i a : R) • slx R q n i a) := by
        simp only [sum_cofactor_mul_sqWeight, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq',
          Finset.mem_univ, if_true]
    _ = ∑ a, (∑ l, S (S (slx R q n l j)) * cofactor q (slx R q n) a l) *
          ((sqWeight q i a : R) • slx R q n i a) := by
        simp only [Finset.mul_sum, Finset.sum_mul, mul_assoc]
        exact Finset.sum_comm
    _ = _ := by
        simp only [h1, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true]

end QOU.AlgebraicSubstrate.OqMat
