import QOU.Core.MassInRing
import HeckeTemperleyLieb.QPartitionCombinatorics

/-!
# The proton tower residual is not a sum of inverse quantum dimensions

`QOU.Core.MassInRing.massProton_eq_affine` reads `m_p/m_e = A(q)·v − 12`. The residual against
the tower term `A(q)·v` is the constant `−12`. A sum of terms `1/dim_q λ` over any finite set of
partitions is nonnegative for `q > 1`, so it is at least `12` away from the residual.

The constant `12` is part of the hypothesis (the mass identity); nothing here derives it.
No measured value is used.
-/

namespace QOU.MassTheory.ProtonResidualPartitionSum

open QOU.Core.MassInRing QOU.MathlibExt.QPartitionCombinatorics

/-- The proton tower residual in units of `m_e`: the mass minus its tower term `A(q)·v`. -/
noncomputable def towerResidual {F : Type*} [CommRing F] (q v : F) : F :=
  massProton q v - protonSlope q * v

/-- Over every commutative ring the residual is the constant `−12`. -/
theorem towerResidual_eq {F : Type*} [CommRing F] (q v : F) : towerResidual q v = -12 := by
  rw [towerResidual, massProton_eq_affine]; ring

theorem foldl_mul_nonneg {ι : Type*} (f : ι → ℝ) (hf : ∀ i, 0 ≤ f i) (l : List ι) :
    ∀ a : ℝ, 0 ≤ a → 0 ≤ l.foldl (fun x i => x * f i) a := by
  induction l with
  | nil => intro a ha; simpa using ha
  | cons i l ih => intro a ha; exact ih _ (mul_nonneg ha (hf i))

theorem qBracket_nonneg {q : ℝ} (hq : 1 < q) (n : ℕ) : 0 ≤ qBracket q n := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [qBracket]
  · exact (qBracket_pos hq hn).le

/-- For `q > 1` the quantum dimension of a partition is nonnegative. -/
theorem qDim_nonneg {q : ℝ} (hq : 1 < q) (lam : Partition) : 0 ≤ qDim q lam := by
  rw [qDim_eq_div]
  refine div_nonneg (qFactorial_pos hq _).le ?_
  exact foldl_mul_nonneg _ (fun i => foldl_mul_nonneg _ (fun j => qBracket_nonneg hq _) _ 1
    zero_le_one) _ 1 zero_le_one

/-- **The residual is not an inverse-dimension sum.** For every `q > 1`, every volume `v`,
every electron mass `m > 0` and every finite set `S` of partitions, `m·Σ 1/dim_q λ` exceeds the
residual `m·towerResidual q v` by at least `12 m`. -/
theorem residual_add_le_partitionSum {q : ℝ} (hq : 1 < q) (v : ℝ) {m : ℝ} (hm : 0 < m)
    (S : Finset Partition) :
    m * towerResidual q v + 12 * m ≤ m * ∑ lam ∈ S, 1 / qDim q lam := by
  have h : 0 ≤ ∑ lam ∈ S, 1 / qDim q lam :=
    Finset.sum_nonneg fun lam _ => div_nonneg zero_le_one (qDim_nonneg hq lam)
  rw [towerResidual_eq]
  nlinarith [mul_nonneg hm.le h]

theorem residual_ne_partitionSum {q : ℝ} (hq : 1 < q) (v : ℝ) {m : ℝ} (hm : 0 < m)
    (S : Finset Partition) :
    m * towerResidual q v ≠ m * ∑ lam ∈ S, 1 / qDim q lam := by
  have h := residual_add_le_partitionSum hq v hm S
  intro e
  linarith

/-- The case `n = 3`, in the closed form `2 + 1/[2]_q`. -/
theorem residual_ne_three {q : ℝ} (hq : 1 < q) (v : ℝ) {m : ℝ} (hm : 0 < m) :
    m * towerResidual q v ≠ m * (2 + 1 / qBracket q 2) := by
  have h : 0 ≤ 1 / qBracket q 2 := div_nonneg zero_le_one (qBracket_nonneg hq 2)
  rw [towerResidual_eq]
  intro e
  nlinarith [mul_nonneg hm.le h]

end QOU.MassTheory.ProtonResidualPartitionSum
