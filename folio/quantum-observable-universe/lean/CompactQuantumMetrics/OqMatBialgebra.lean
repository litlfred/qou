import CompactQuantumMetrics.OqMatDefs
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.RingTheory.TensorProduct.Maps

/-!
# `O_q(M_n)` is a bialgebra, for every `n`

The FRT relations of a square array `y` say that `y ⊗ y` commutes with the Hecke braiding of
`R^n ⊗ R^n`. Written in coordinates this is one identity for all four indices (`isFRT_iff`), without
a case distinction on their order. From this form it is clear that the product of two arrays with
the FRT relations, whose entries commute with each other, has the FRT relations (`IsFRT.mul`). This
gives the coproduct `Δ(x_ij) = Σ_k x_ik ⊗ x_kj` for every `n`, over every commutative ring with a
unit `q`, and with the counit `ε(x_ij) = δ_ij` a bialgebra (`instBialgebra`).
-/

namespace QOU.AlgebraicSubstrate.OqMat

open scoped TensorProduct

variable {R : Type*} [CommRing R] {q : Rˣ} {n : ℕ}

section Braid

variable {B : Type*} [Ring B] [Algebra R B]

/-- The diagonal coefficient of the (inverse) Hecke braiding on `e_i ⊗ e_k`. -/
def braidDiag (q : Rˣ) (i k : Fin n) : R :=
  if i = k then ((q⁻¹ : Rˣ) : R) else if k < i then ((q⁻¹ : Rˣ) : R) - q else 0

/-- The off-diagonal coefficient of the Hecke braiding on `e_i ⊗ e_k`. -/
def braidSwap (R : Type*) [CommRing R] (i k : Fin n) : R := if i = k then 0 else 1

theorem braidSwap_comm (i k : Fin n) : braidSwap R i k = braidSwap R k i := by
  simp [braidSwap, eq_comm]

/-- The FRT relations are the single statement that the braiding commutes with `y ⊗ y`. -/
theorem isFRT_iff (y : Fin n → Fin n → B) : IsFRT (R := R) (q := q) y ↔ ∀ i k j l,
    braidDiag q i k • (y i j * y k l) + braidSwap R i k • (y k j * y i l) =
      braidDiag q j l • (y i j * y k l) + braidSwap R j l • (y i l * y k j) := by
  have hq : ((q⁻¹ : Rˣ) : R) * q = 1 := q.inv_mul
  constructor
  · intro hy i k j l
    rcases lt_trichotomy i k with hik | rfl | hik <;> rcases lt_trichotomy j l with hjl | rfl | hjl
    · simp [braidDiag, braidSwap, hik.ne, hjl.ne, hik.not_gt, hjl.not_gt, hy.anti hik hjl]
    · simp [braidDiag, braidSwap, hik.ne, hik.not_gt, hy.col hik, smul_smul]
    · simp only [braidDiag, braidSwap, hik.ne, hjl.ne', hik.not_gt, hjl, hy.diag hik hjl, if_true,
        if_false]
      module
    · simp [braidDiag, braidSwap, hjl.ne, hjl.not_gt, hy.row hjl, smul_smul]
    · simp [braidDiag, braidSwap]
    · simp only [braidDiag, braidSwap, hjl.ne', hjl, hy.row hjl, if_true, if_false]
      module
    · simp only [braidDiag, braidSwap, hik.ne', hjl.ne, hik, hjl.not_gt, hy.diag hik hjl, if_true,
        if_false, hy.anti hik hjl]
      module
    · simp only [braidDiag, braidSwap, hik.ne', hik, hy.col hik, if_true, if_false]
      module
    · simp only [braidDiag, braidSwap, hik.ne', hjl.ne', hik, hjl, hy.anti hik hjl, if_true,
        if_false]
  · intro h
    refine ⟨fun {i j l} hjl => ?_, fun {i k j} hik => ?_, fun {i k j l} hik hjl => ?_,
      fun {i k j l} hik hjl => ?_⟩
    · have := h i i j l
      simp only [braidDiag, braidSwap, hjl.ne, hjl.not_gt, if_true, if_false, zero_smul, add_zero,
        zero_add, one_smul] at this
      rw [← this, smul_smul, mul_comm, hq, one_smul]
    · have := h i k j j
      simp only [braidDiag, braidSwap, hik.ne, hik.not_gt, if_true, if_false, zero_smul, add_zero,
        zero_add, one_smul] at this
      rw [this, smul_smul, mul_comm, hq, one_smul]
    · have := h i k l j
      simp only [braidDiag, braidSwap, hik.ne, hjl.ne, hik.not_gt, hjl.not_gt, if_false, zero_smul,
        zero_add, one_smul] at this
      exact this.symm
    · have := h i k l j
      simp only [braidDiag, braidSwap, hik.ne, hjl.ne', hik.not_gt, hjl, if_true, if_false,
        zero_smul, zero_add, one_smul] at this
      rw [this]
      module

/-- The product of two arrays with the FRT relations, whose entries commute with each other. -/
theorem IsFRT.mul {y z : Fin n → Fin n → B} (hy : IsFRT (R := R) (q := q) y)
    (hz : IsFRT (R := R) (q := q) z) (hyz : ∀ i j k l, Commute (y i j) (z k l)) :
    IsFRT (R := R) (q := q) fun i j => ∑ a, y i a * z a j := by
  rw [isFRT_iff] at hy hz ⊢
  intro i k j l
  have e : ∀ i k j l, (∑ a, y i a * z a j) * (∑ b, y k b * z b l) =
      ∑ a, ∑ b, (y i a * y k b) * (z a j * z b l) := fun i k j l => by
    rw [Finset.sum_mul_sum]
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
    rw [mul_assoc, ← mul_assoc (z a j), ← (hyz k b a j).eq, mul_assoc, mul_assoc]
  have h1 : ∀ a b, (braidDiag q i k • (y i a * y k b) + braidSwap R i k • (y k a * y i b)) *
      (z a j * z b l) = (braidDiag q a b • (y i a * y k b) + braidSwap R a b • (y i b * y k a)) *
        (z a j * z b l) := fun a b => by rw [hy]
  calc _ = ∑ a, ∑ b, (braidDiag q i k • (y i a * y k b) + braidSwap R i k • (y k a * y i b)) *
        (z a j * z b l) := by
        simp only [e, Finset.smul_sum, ← Finset.sum_add_distrib, add_mul, smul_mul_assoc]
    _ = ∑ a, ∑ b, (y i a * y k b) * (braidDiag q a b • (z a j * z b l)) +
        ∑ a, ∑ b, braidSwap R a b • ((y i b * y k a) * (z a j * z b l)) := by
        simp only [h1, add_mul, Finset.sum_add_distrib, smul_mul_assoc, mul_smul_comm]
    _ = ∑ a, ∑ b, (y i a * y k b) * (braidDiag q a b • (z a j * z b l)) +
        ∑ a, ∑ b, braidSwap R a b • ((y i a * y k b) * (z b j * z a l)) := by
        congr 1
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by
          rw [braidSwap_comm]
    _ = ∑ a, ∑ b, (y i a * y k b) *
        (braidDiag q j l • (z a j * z b l) + braidSwap R j l • (z a l * z b j)) := by
        rw [← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun a _ => ?_
        rw [← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun b _ => ?_
        rw [← hz a b j l, mul_add, mul_smul_comm (braidSwap R a b)]
    _ = _ := by
        simp only [e, Finset.smul_sum, ← Finset.sum_add_distrib, mul_add, mul_smul_comm]

/-- The identity array has the FRT relations. -/
theorem isFRT_one : IsFRT (R := R) (q := q) fun i j : Fin n => if i = j then (1 : B) else 0 := by
  rw [isFRT_iff]
  intro i k j l
  by_cases h1 : i = j <;> by_cases h2 : k = l <;> by_cases h3 : k = j <;> by_cases h4 : i = l <;>
    simp_all [braidSwap, eq_comm]

/-- An algebra map carries the FRT relations. -/
theorem IsFRT.map {C : Type*} [Ring C] [Algebra R C] {y : Fin n → Fin n → B}
    (hy : IsFRT (R := R) (q := q) y) (f : B →ₐ[R] C) :
    IsFRT (R := R) (q := q) fun i j => f (y i j) := by
  rw [isFRT_iff] at hy ⊢
  intro i k j l
  simpa only [map_add, map_smul, map_mul] using congrArg f (hy i k j l)

end Braid

variable (R q n) in
theorem isFRT_x : IsFRT (R := R) (q := q) (x R q n) := ⟨x_row, x_col, x_anti, x_diag⟩

@[ext] theorem algHom_ext {B : Type*} [Semiring B] [Algebra R B] {f g : OqMat R q n →ₐ[R] B}
    (h : ∀ i j, f (x R q n i j) = g (x R q n i j)) : f = g := by
  refine RingQuot.ringQuot_ext' R f g (FreeAlgebra.hom_ext (funext fun p => ?_))
  exact h p.1 p.2

variable (R q n) in
/-- The coproduct matrix `Σ_k x_ik ⊗ x_kj`. -/
noncomputable def comulArray (i j : Fin n) : OqMat R q n ⊗[R] OqMat R q n :=
  ∑ k, x R q n i k ⊗ₜ x R q n k j

theorem isFRT_comulArray : IsFRT (R := R) (q := q) (comulArray R q n) := by
  have h := ((isFRT_x R q n).map (C := OqMat R q n ⊗[R] OqMat R q n)
    Algebra.TensorProduct.includeLeft).mul ((isFRT_x R q n).map (C := OqMat R q n ⊗[R] OqMat R q n)
      Algebra.TensorProduct.includeRight)
    fun i j k l => by
      simp [Commute, SemiconjBy]
  convert h using 2 with i j
  funext j
  simp only [comulArray, Algebra.TensorProduct.includeLeft_apply,
    Algebra.TensorProduct.includeRight_apply, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]

variable (R q n) in
/-- The coproduct of `O_q(M_n)`. -/
noncomputable def comulHom : OqMat R q n →ₐ[R] OqMat R q n ⊗[R] OqMat R q n :=
  lift _ isFRT_comulArray

variable (R q n) in
/-- The counit of `O_q(M_n)`. -/
noncomputable def counitHom : OqMat R q n →ₐ[R] R := lift _ isFRT_one

@[simp] theorem comulHom_x (i j : Fin n) :
    comulHom R q n (x R q n i j) = ∑ k, x R q n i k ⊗ₜ x R q n k j := lift_x _ _ i j

@[simp] theorem counitHom_x (i j : Fin n) :
    counitHom R q n (x R q n i j) = if i = j then 1 else 0 := lift_x _ _ i j

/-- `O_q(M_n)` is a bialgebra, for every `n`, over every commutative ring with a unit `q`. -/
noncomputable instance instBialgebra : Bialgebra R (OqMat R q n) :=
  Bialgebra.ofAlgHom (comulHom R q n) (counitHom R q n)
    (by
      refine algHom_ext fun i j => ?_
      simp only [AlgHom.comp_apply, comulHom_x, map_sum, Algebra.TensorProduct.map_tmul,
        TensorProduct.sum_tmul, TensorProduct.tmul_sum, AlgHom.coe_id, id_eq, AlgEquiv.coe_algHom,
        Algebra.TensorProduct.assoc_tmul]
      exact Finset.sum_comm)
    (by
      refine algHom_ext fun i j => ?_
      simp [TensorProduct.ite_tmul])
    (by
      refine algHom_ext fun i j => ?_
      simp [TensorProduct.tmul_ite])

theorem comul_x (i j : Fin n) :
    Coalgebra.comul (R := R) (x R q n i j) = ∑ k, x R q n i k ⊗ₜ[R] x R q n k j := comulHom_x i j

theorem counit_x (i j : Fin n) :
    Coalgebra.counit (R := R) (x R q n i j) = if i = j then 1 else 0 := counitHom_x i j

end QOU.AlgebraicSubstrate.OqMat
