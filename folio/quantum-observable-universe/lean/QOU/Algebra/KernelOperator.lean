import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Matrix.ToLin

/-!
# Operators on coordinate spaces from their kernels

For finite index types, an `R`-linear map `(n → R) → (m → R)` is the same thing as a kernel
`M : m → n → R`. This file gives the two directions as plain functions, so that explicit
operators (seminormal generators, intertwiners, Temperley–Lieb generators) can be written,
multiplied and traced as elements of `Module.End R (n → R)` over any commutative ring:

* `kop M` is the operator `v ↦ (a ↦ Σ_b M a b · v b)` (`kop_apply`);
* `ent X i j = X eⱼ i` reads an entry back (`ent_kop`), and an operator is determined by its
  entries (`ext_ent`);
* entries of sums, scalar multiples, the identity and composites (`ent_add`, `ent_sub`,
  `ent_smul`, `ent_one`, `ent_comp`, `ent_mul`), and composites of kernels (`kop_comp`);
* the trace is the sum of the diagonal entries (`trace_eq_sum`);
* `kop` agrees with Mathlib's algebra equivalence `LinearMap.toMatrixAlgEquiv'.symm`
  (`kop_eq_symm`), so relations proved for a kernel transfer to its operator.
-/

namespace QOU.KernelOperator

variable {R : Type*} [CommRing R]

section Kernel
variable {m n p : Type*} [Fintype n] [Fintype p]

/-- The operator with kernel `M`: `(kop M v) a = Σ_b M a b · v b`. -/
def kop (M : m → n → R) : (n → R) →ₗ[R] (m → R) :=
  LinearMap.pi fun a => ∑ b, M a b • LinearMap.proj b

theorem kop_apply (M : m → n → R) (v : n → R) (a : m) : kop M v a = ∑ b, M a b * v b := by
  simp [kop, LinearMap.sum_apply]

/-- Composition of kernels. -/
def kmul (M : m → n → R) (N : n → p → R) : m → p → R := fun a c => ∑ b, M a b * N b c

theorem kop_comp (M : m → n → R) (N : n → p → R) : kop M ∘ₗ kop N = kop (kmul M N) := by
  refine LinearMap.ext fun v => funext fun a => ?_
  simp only [LinearMap.comp_apply, kop_apply, kmul, Finset.mul_sum, Finset.sum_mul, mul_assoc]
  exact Finset.sum_comm

variable [DecidableEq n]

/-- The `(i, j)` entry of an operator on coordinate spaces: the `i`-th coordinate of `X eⱼ`. -/
def ent (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) : R := X (Pi.single j 1) i

theorem ent_kop (M : m → n → R) (i : m) (j : n) : ent (kop M) i j = M i j := by
  simp [ent, kop_apply, Pi.single_apply]

omit [Fintype n] in
theorem single_eq_smul (k : n) (c : R) : (Pi.single k c : n → R) = c • (Pi.single k (1 : R) : n → R) := by
  ext j; by_cases h : j = k <;> simp [Pi.single_apply, h]

/-- Every operator is the operator of its entries. -/
theorem apply_eq_sum (X : (n → R) →ₗ[R] (m → R)) (v : n → R) (i : m) :
    X v i = ∑ k, ent X i k * v k := by
  conv_lhs => rw [← Finset.univ_sum_single v]
  simp only [map_sum, Finset.sum_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [single_eq_smul, LinearMap.map_smul, Pi.smul_apply, smul_eq_mul, mul_comm, ent]

theorem eq_kop_ent (X : (n → R) →ₗ[R] (m → R)) : X = kop (ent X) :=
  LinearMap.ext fun v => funext fun i => by rw [apply_eq_sum, kop_apply]

/-- Two operators with the same entries are equal. -/
theorem ext_ent {X Y : (n → R) →ₗ[R] (m → R)} (h : ∀ i j, ent X i j = ent Y i j) : X = Y :=
  LinearMap.ext fun v => funext fun i => by simp only [apply_eq_sum, h]

theorem ent_comp [DecidableEq p] (X : (n → R) →ₗ[R] (m → R)) (Y : (p → R) →ₗ[R] (n → R))
    (i : m) (j : p) : ent (X ∘ₗ Y) i j = ∑ k, ent X i k * ent Y k j := by
  rw [ent, LinearMap.comp_apply, apply_eq_sum]; rfl

omit [Fintype n] in
theorem ent_add (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X + Y) i j = ent X i j + ent Y i j := rfl

omit [Fintype n] in
theorem ent_sub (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X - Y) i j = ent X i j - ent Y i j := rfl

omit [Fintype n] in
theorem ent_smul (c : R) (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (c • X) i j = c * ent X i j := rfl

omit [Fintype n] in
theorem ent_zero (i : m) (j : n) : ent (0 : (n → R) →ₗ[R] (m → R)) i j = 0 := rfl

omit [Fintype n] in
theorem ent_one (i j : n) : ent (1 : Module.End R (n → R)) i j = if i = j then 1 else 0 := by
  simp [ent, Pi.single_apply]

theorem ent_mul (X Y : Module.End R (n → R)) (i j : n) :
    ent (X * Y) i j = ∑ k, ent X i k * ent Y k j :=
  ent_comp X Y i j

/-- The trace is the sum of the diagonal entries. -/
theorem trace_eq_sum (X : Module.End R (n → R)) : LinearMap.trace R _ X = ∑ i, ent X i i := by
  rw [LinearMap.trace_eq_matrix_trace R (Pi.basisFun R n), LinearMap.toMatrix_eq_toMatrix']
  change ∑ i, LinearMap.toMatrix' X i i = _
  refine Finset.sum_congr rfl fun i _ => ?_
  have hs : (fun j' => if j' = i then (1 : R) else 0) = Pi.single i 1 := by
    funext j; simp [Pi.single_apply]
  rw [LinearMap.toMatrix'_apply, ent, hs]

/-- `kop` is Mathlib's algebra equivalence from kernels to operators. -/
theorem kop_eq_symm (M : n → n → R) : kop M = LinearMap.toMatrixAlgEquiv'.symm M :=
  ext_ent fun i j => by
    rw [ent_kop]
    conv_lhs => rw [← LinearMap.toMatrixAlgEquiv'.apply_symm_apply M]
    have hs : (fun k => if k = j then (1 : R) else 0) = Pi.single j 1 := by
      funext k; simp [Pi.single_apply]
    rw [LinearMap.toMatrixAlgEquiv'_apply, ent, hs]

end Kernel

end QOU.KernelOperator
