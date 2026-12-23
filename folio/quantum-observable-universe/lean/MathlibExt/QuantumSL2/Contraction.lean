import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Module.BigOperators
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

/-!
# Contractions of endomorphisms of `V ⊗ V` over a quotient of quantum `SL₂`

`H` is an algebra over a commutative ring `R` with four elements `a, b, c, d` that satisfy the relations of quantum
`SL₂` (`Rel`). They are the entries of a matrix `T`, the coaction on `V = R²`. A matrix `f` over `R` is an endomorphism
of `V` when it commutes with `T` (`IsEnd`), and a matrix `Φ` on `R² ⊗ R²` is an endomorphism of `V ⊗ V` when it commutes
with `T₁ T₂`, whose entries are `T i k * T j l` (`IsEnd₂`).

An endomorphism of `V ⊗ V` can be contracted in four ways to one of `V`: with the volume form below
(`IsEnd₂.below`), with the coform above (`IsEnd₂.above`), and by the partial traces over the second and over the first
factor (`IsEnd₂.traceRight`, `IsEnd₂.traceLeft`).
-/

set_option autoImplicit false

open Matrix

namespace MathlibExt.QuantumSL2

variable {R H : Type*} [CommRing R] [Ring H] [Algebra R H]

/-- The relations of quantum `SL₂` with parameter `q`, for four elements of an algebra. -/
structure Rel (q : Rˣ) (a b c d : H) : Prop where
  ab : a * b = (q : R) • (b * a)
  ac : a * c = (q : R) • (c * a)
  bd : b * d = (q : R) • (d * b)
  cd : c * d = (q : R) • (d * c)
  bc : b * c = c * b
  ad : a * d = 1 + (q : R) • (b * c)
  da : d * a = 1 + ((q⁻¹ : Rˣ) : R) • (b * c)

/-- `f` commutes with the matrix `T` of the coaction on `V`. -/
def IsEnd (T : Matrix (Fin 2) (Fin 2) H) (f : Matrix (Fin 2) (Fin 2) R) : Prop :=
  T * f.map (algebraMap R H) = f.map (algebraMap R H) * T

/-- The matrix with entries `T i k * T j l`, the coaction on `V ⊗ V`. -/
def square (T : Matrix (Fin 2) (Fin 2) H) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) H :=
  fun x y => T x.1 y.1 * T x.2 y.2

/-- `Φ` commutes with the matrix of the coaction on `V ⊗ V`. -/
def IsEnd₂ (T : Matrix (Fin 2) (Fin 2) H) (Φ : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R) : Prop :=
  square T * Φ.map (algebraMap R H) = Φ.map (algebraMap R H) * square T

variable {T S : Matrix (Fin 2) (Fin 2) H} {f : Matrix (Fin 2) (Fin 2) R}
  {Φ : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R}

theorem isEnd_iff : IsEnd T f ↔ ∀ i j, ∑ m, f m j • T i m = ∑ m, f i m • T m j := by
  refine Matrix.ext_iff.symm.trans (forall₂_congr fun i j => ?_)
  simp only [mul_apply, map_apply, Algebra.smul_def, ← Algebra.commutes]

theorem isEnd₂_iff : IsEnd₂ T Φ ↔ ∀ i j k l, ∑ m, ∑ n, Φ (m, n) (k, l) • (T i m * T j n) =
    ∑ m, ∑ n, Φ (i, j) (m, n) • (T m k * T n l) := by
  refine Matrix.ext_iff.symm.trans ⟨fun h i j k l => ?_, fun h x y => ?_⟩
  · have := h (i, j) (k, l)
    simpa only [mul_apply, map_apply, Algebra.smul_def, ← Algebra.commutes, Fintype.sum_prod_type, square] using this
  · have := h x.1 x.2 y.1 y.2
    simpa only [mul_apply, map_apply, Algebra.smul_def, ← Algebra.commutes, Fintype.sum_prod_type, square] using this

/-- The partial trace over the second factor, with weights `g`, is an endomorphism of `V`. -/
theorem IsEnd₂.traceRight_of (h : IsEnd₂ T Φ) (g : Fin 2 → R) (hTS : ∀ n p, ∑ k, T n k * S k p = if n = p then 1 else 0)
    (hg : ∀ k n, ∑ l, g l • (T l n * S k l) = if k = n then algebraMap R H (g n) else 0) :
    IsEnd T (fun i j => ∑ l, g l * Φ (i, l) (j, l)) := by
  rw [isEnd₂_iff] at h
  refine isEnd_iff.2 fun i j => ?_
  have key : ∀ l, ∑ m, Φ (i, l) (m, l) • T m j =
      ∑ k, (∑ m, ∑ n, Φ (m, n) (j, k) • (T i m * T l n)) * S k l := fun l => by
    simp only [h, Finset.sum_mul, smul_mul_assoc, mul_assoc]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [Finset.sum_comm]
    simp only [← Finset.smul_sum, ← Finset.mul_sum, hTS, mul_ite, mul_one, mul_zero, smul_ite, smul_zero,
      Finset.sum_ite_eq', Finset.mem_univ, if_true]
  have h1 : ∀ m n k, ∑ l, g l • (Φ (m, n) (j, k) • (T i m * T l n) * S k l) =
      Φ (m, n) (j, k) • (T i m * if k = n then algebraMap R H (g n) else 0) := fun m n k => by
    rw [← hg, Finset.mul_sum, Finset.smul_sum]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [smul_mul_assoc, mul_assoc, mul_smul_comm, smul_comm]
  symm
  calc ∑ m, (∑ l, g l * Φ (i, l) (m, l)) • T m j = ∑ l, g l • ∑ m, Φ (i, l) (m, l) • T m j := by
        simp only [Finset.sum_smul, Finset.smul_sum, MulAction.mul_smul]; exact Finset.sum_comm
    _ = ∑ m, ∑ n, ∑ k, ∑ l, g l • (Φ (m, n) (j, k) • (T i m * T l n) * S k l) := by
        simp only [key, Fin.sum_univ_two, add_mul, smul_add]; abel
    _ = _ := by
        refine Finset.sum_congr rfl fun m _ => ?_
        rw [Finset.sum_smul]
        refine Finset.sum_congr rfl fun n _ => ?_
        simp only [h1, mul_ite, mul_zero, smul_ite, smul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true]
        rw [← Algebra.commutes, ← Algebra.smul_def, smul_smul, mul_comm]

/-- The partial trace over the first factor, with weights `g`, is an endomorphism of `V`. -/
theorem IsEnd₂.traceLeft_of (h : IsEnd₂ T Φ) (g : Fin 2 → R) (hST : ∀ n p, ∑ k, S n k * T k p = if n = p then 1 else 0)
    (hg : ∀ k n, ∑ l, g l • (S l n * T k l) = if k = n then algebraMap R H (g n) else 0) :
    IsEnd T (fun i j => ∑ l, g l * Φ (l, i) (l, j)) := by
  rw [isEnd₂_iff] at h
  refine isEnd_iff.2 fun i j => ?_
  have key : ∀ l, ∑ n, Φ (l, n) (l, j) • T i n =
      ∑ k, S l k * (∑ m, ∑ n, Φ (k, i) (m, n) • (T m l * T n j)) := fun l => by
    have e : ∀ m n, ∑ k, S l k * (Φ (m, n) (l, j) • (T k m * T i n)) = if l = m then Φ (m, n) (l, j) • T i n else 0 :=
      fun m n => by
        simp only [mul_smul_comm, ← mul_assoc]
        rw [← Finset.smul_sum, ← Finset.sum_mul, hST, ite_mul, one_mul, zero_mul, smul_ite, smul_zero]
    simp only [← h]
    calc ∑ n, Φ (l, n) (l, j) • T i n = ∑ m, ∑ n, ∑ k, S l k * (Φ (m, n) (l, j) • (T k m * T i n)) := by
          simp only [e]
          rw [Finset.sum_comm]
          simp only [Finset.sum_ite_eq, Finset.mem_univ, if_true]
      _ = _ := by simp only [Fin.sum_univ_two, mul_add]; abel
  have h1 : ∀ k m n, ∑ l, g l • (S l k * (Φ (k, i) (m, n) • (T m l * T n j))) =
      Φ (k, i) (m, n) • ((if m = k then algebraMap R H (g k) else 0) * T n j) := fun k m n => by
    rw [← hg, Finset.sum_mul, Finset.smul_sum]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [mul_smul_comm, ← mul_assoc, smul_mul_assoc, smul_comm]
  calc ∑ m, (∑ l, g l * Φ (l, m) (l, j)) • T i m = ∑ l, g l • ∑ n, Φ (l, n) (l, j) • T i n := by
        simp only [Finset.sum_smul, Finset.smul_sum, MulAction.mul_smul]; exact Finset.sum_comm
    _ = ∑ n, ∑ k, ∑ m, ∑ l, g l • (S l k * (Φ (k, i) (m, n) • (T m l * T n j))) := by
        simp only [key, Fin.sum_univ_two, mul_add, smul_add]; abel
    _ = _ := by
        refine Finset.sum_congr rfl fun n _ => ?_
        rw [Finset.sum_smul]
        refine Finset.sum_congr rfl fun k _ => ?_
        simp only [h1, ite_mul, zero_mul, smul_ite, smul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true]
        rw [← Algebra.smul_def, smul_smul, mul_comm]

section Quantum

variable {q : Rˣ} {a b c d : H}

/-- The matrix with rows `(a, b)` and `(c, d)`. -/
def mat (a b c d : H) : Matrix (Fin 2) (Fin 2) H := !![a, b; c, d]

/-- The antipode of the matrix: rows `(d, - q⁻¹ b)` and `(- q c, a)`. -/
def inv (q : Rˣ) (a b c d : H) : Matrix (Fin 2) (Fin 2) H := !![d, -(((q⁻¹ : Rˣ) : R) • b); -((q : R) • c), a]

theorem Rel.mat_inv (h : Rel q a b c d) (n p : Fin 2) :
    ∑ k, mat a b c d n k * inv q a b c d k p = if n = p then 1 else 0 := by
  fin_cases n <;> fin_cases p <;>
    simp [mat, inv, h.ab, h.ad, h.da, h.cd, h.bc, smul_smul]

theorem Rel.inv_mat (h : Rel q a b c d) (n p : Fin 2) :
    ∑ k, inv q a b c d n k * mat a b c d k p = if n = p then 1 else 0 := by
  fin_cases n <;> fin_cases p <;>
    simp [mat, inv, h.ac, h.ad, h.da, h.bd, h.bc, smul_smul]

/-- The partial trace over the second factor, with the weights `1, q²`. -/
theorem IsEnd₂.traceRight (h : Rel q a b c d) (hΦ : IsEnd₂ (mat a b c d) Φ) :
    IsEnd (mat a b c d) (fun i j => ∑ l, ![1, (q : R) ^ 2] l * Φ (i, l) (j, l)) := by
  refine hΦ.traceRight_of _ h.mat_inv fun k n => ?_
  fin_cases k <;> fin_cases n <;>
    simp [mat, inv, h.ac, h.ad, h.da, h.bd, h.bc, smul_smul, pow_two, Algebra.algebraMap_eq_smul_one]

/-- The partial trace over the first factor, with the weights `q², 1`. -/
theorem IsEnd₂.traceLeft (h : Rel q a b c d) (hΦ : IsEnd₂ (mat a b c d) Φ) :
    IsEnd (mat a b c d) (fun i j => ∑ l, ![(q : R) ^ 2, 1] l * Φ (l, i) (l, j)) := by
  refine hΦ.traceLeft_of _ h.inv_mat fun k n => ?_
  fin_cases k <;> fin_cases n <;>
    simp [mat, inv, h.ab, h.ad, h.da, h.bc, h.cd, smul_smul, pow_two, Algebra.algebraMap_eq_smul_one]

/-- The matrix `T` commutes with `f` if its entries satisfy three relations. -/
theorem isEnd_of_entries {f : Matrix (Fin 2) (Fin 2) R} (h1 : f 1 0 • b = f 0 1 • c)
    (h2 : f 0 1 • (a - d) = (f 0 0 - f 1 1) • b) (h3 : f 1 0 • (a - d) = (f 0 0 - f 1 1) • c) :
    IsEnd (mat a b c d) f := by
  refine isEnd_iff.2 fun i j => ?_
  simp only [smul_sub, sub_smul] at h2 h3
  fin_cases i <;> fin_cases j <;> simp only [mat, Fin.sum_univ_two, of_apply, cons_val', cons_val_zero, cons_val_one,
    cons_val_fin_one, Fin.zero_eta, Fin.mk_one, Fin.isValue]
  · rw [h1]
  · rw [sub_eq_sub_iff_add_eq_add] at h2; rw [h2, add_comm]
  · rw [sub_eq_sub_iff_add_eq_add] at h3; rw [add_comm (f 1 0 • a), ← h3, add_comm]
  · rw [h1]

/-- The contraction with the volume form below, `ε Φ` for `ε = e₀ ⊗ e₁ - q e₁ ⊗ e₀`, seen as an endomorphism of `V`. -/
theorem IsEnd₂.below (h : Rel q a b c d) (hΦ : IsEnd₂ (mat a b c d) Φ) {v : Fin 2 → Fin 2 → R}
    (hv : ∀ k l, v k l = Φ (0, 1) (k, l) - q * Φ (1, 0) (k, l)) :
    IsEnd (mat a b c d) !![-v 1 0, -(q * v 1 1); v 0 0, q * v 0 1] := by
  rw [isEnd₂_iff] at hΦ
  have hq : ((q⁻¹ : Rˣ) : R) * q = 1 := q.inv_mul
  have e1 : ∀ k l, v k l • (1 : H) = ∑ m, ∑ n, v m n • (mat a b c d m k * mat a b c d n l) := fun k l => by
    have h01 := hΦ 0 1 k l
    have h10 := hΦ 1 0 k l
    have t1 : mat a b c d 0 0 = a := rfl
    have t2 : mat a b c d 0 1 = b := rfl
    have t3 : mat a b c d 1 0 = c := rfl
    have t4 : mat a b c d 1 1 = d := rfl
    simp only [Fin.sum_univ_two] at h01 h10 ⊢
    rw [t1, t2, t3, t4, h.ac, h.bd, h.ad] at h01
    rw [t1, t2, t3, t4, h.da, ← h.bc] at h10
    simp only [hv]
    linear_combination (norm := module) h01 - (q : R) • h10 + (Φ (1, 0) (k, l)) • (hq • (b * c))
  have e2 : ∀ k p, ∑ l, v k l • inv q a b c d l p = ∑ m, v m p • mat a b c d m k := fun k p => by
    calc ∑ l, v k l • inv q a b c d l p = ∑ l, (v k l • (1 : H)) * inv q a b c d l p := by
          simp only [smul_mul_assoc, one_mul]
      _ = ∑ m, ∑ n, v m n • (mat a b c d m k * ∑ l, mat a b c d n l * inv q a b c d l p) := by
          simp only [e1, Fin.sum_univ_two, add_mul, mul_add, smul_add, smul_mul_assoc, mul_assoc]; abel
      _ = _ := by
          simp only [h.mat_inv, mul_ite, mul_one, mul_zero, smul_ite, smul_zero, Finset.sum_ite_eq', Finset.mem_univ,
            if_true]
  have s00 := e2 0 0
  have s01 := e2 0 1
  have s10 := e2 1 0
  have s11 := e2 1 1
  simp only [Fin.sum_univ_two, mat, inv, of_apply, cons_val', cons_val_zero, cons_val_one, cons_val_fin_one,
    smul_neg] at s00 s01 s10 s11
  refine isEnd_of_entries ?_ ?_ ?_ <;>
    simp only [of_apply, cons_val', cons_val_zero, cons_val_one, cons_val_fin_one]
  · linear_combination (norm := module) -(q : R) • s01 - v 0 0 • (hq • b)
  · linear_combination (norm := module) -(q : R) • s11 - v 1 0 • (hq • b)
  · linear_combination (norm := module) -s00

/-- The contraction with the coform above, `Φ η` for `η = e₀ ⊗ e₁ - q e₁ ⊗ e₀`, seen as an endomorphism of `V`. -/
theorem IsEnd₂.above (h : Rel q a b c d) (hΦ : IsEnd₂ (mat a b c d) Φ) {v : Fin 2 → Fin 2 → R}
    (hv : ∀ k l, v k l = Φ (k, l) (0, 1) - q * Φ (k, l) (1, 0)) :
    IsEnd (mat a b c d) !![v 1 0, -(q * v 0 0); v 1 1, -(q * v 0 1)] := by
  rw [isEnd₂_iff] at hΦ
  have hq : ((q⁻¹ : Rˣ) : R) * q = 1 := q.inv_mul
  have e1 : ∀ i j, v i j • (1 : H) = ∑ m, ∑ n, v m n • (mat a b c d i m * mat a b c d j n) := fun i j => by
    have h01 := hΦ i j 0 1
    have h10 := hΦ i j 1 0
    have t1 : mat a b c d 0 0 = a := rfl
    have t2 : mat a b c d 0 1 = b := rfl
    have t3 : mat a b c d 1 0 = c := rfl
    have t4 : mat a b c d 1 1 = d := rfl
    simp only [Fin.sum_univ_two] at h01 h10 ⊢
    symm at h01 h10
    rw [t1, t2, t3, t4, h.ab, h.cd, h.ad, ← h.bc] at h01
    rw [t1, t2, t3, t4, h.da] at h10
    simp only [hv]
    linear_combination (norm := module) h01 - (q : R) • h10 + (Φ (i, j) (1, 0)) • (hq • (b * c))
  have e2 : ∀ p j, ∑ i, v i j • inv q a b c d p i = ∑ n, v p n • mat a b c d j n := fun p j => by
    calc ∑ i, v i j • inv q a b c d p i = ∑ i, inv q a b c d p i * (v i j • (1 : H)) := by
          simp only [mul_smul_comm, mul_one]
      _ = ∑ n, ∑ m, v m n • ((∑ i, inv q a b c d p i * mat a b c d i m) * mat a b c d j n) := by
          simp only [e1, Fin.sum_univ_two, add_mul, mul_add, smul_add, mul_smul_comm, mul_assoc]; abel
      _ = _ := by
          simp only [h.inv_mat, ite_mul, one_mul, zero_mul, smul_ite, smul_zero, Finset.sum_ite_eq, Finset.mem_univ,
            if_true]
  have s00 := e2 0 0
  have s01 := e2 0 1
  have s10 := e2 1 0
  have s11 := e2 1 1
  simp only [Fin.sum_univ_two, mat, inv, of_apply, cons_val', cons_val_zero, cons_val_one, cons_val_fin_one,
    smul_neg] at s00 s01 s10 s11
  refine isEnd_of_entries ?_ ?_ ?_ <;>
    simp only [of_apply, cons_val', cons_val_zero, cons_val_one, cons_val_fin_one]
  · linear_combination (norm := module) -(q : R) • s01 - v 1 1 • (hq • b)
  · linear_combination (norm := module) (q : R) • s00 + v 1 0 • (hq • b)
  · linear_combination (norm := module) s11

end Quantum

end MathlibExt.QuantumSL2
