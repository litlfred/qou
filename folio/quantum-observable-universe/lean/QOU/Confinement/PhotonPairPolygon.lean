/-
# The photon-pair vertex as a q-deformed triangle: cubic relation, transfer matrix, q-normal

Owner (litlfred), 2026-11-29: *"can we use polygonal techniques generalizing Furey for three
particle? work on tetrahedra? high dim?"*, then *"also transfer matrix. formalize definitions"*.
Thread "Try polytope methods for three particles".

Photon throughout: `γ(φ) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹` (ruled; `QOU/Photon.lean`). The chiral
vertex is `V = σ₀σ₁⁻¹`. The Borromean core is `V³`.

## What is proved here (all sorry-free, standard axioms)

1. **Generic ring.** If an element `X` of any ring satisfies the *photon-pair cubic*
   `X³ = 1 + x·X − x·X²` (with `x` central), then every power is a combination of `1, X, X²`
   with coefficients `photonPairCoeff x k ∈ ℤ[x]` given by the *transfer matrix*
   `photonTransfer x` (`pow_eq_coeff`). Three commuting such elements expand the same way
   (`pow_mul_pow_mul_pow_expand`): this is the 27-word expansion of a three-particle word.
2. **The 2-dim block of `H₃(q)`.** An explicit pair of matrices over any field with `q ≠ 0`
   satisfying the Hecke quadratic relation and the braid relation (`s0_quad`, `s1_quad`,
   `braid`). For `V = s0·s1⁻¹`, `h = q − q⁻¹`: `tr V = −(1+h²)`, `det V = 1`,
   `V² + (1+h²)V + 1 = 0` and hence the cubic with `x = h²` (`V_cubic`).
3. **q-normal.** `qNormal V = V − V⁻¹`. On the 2-dim block it equals `2V + (1+h²)` and squares
   to `−(1−h²)(3+h²)` (`qNormal_sq`). For any symmetric bilinear form preserved by an invertible
   map, `B(v, (V − V⁻¹)v) = 0` (`qNormal_orthogonal`): the q-normal is perpendicular in the
   metric `V` preserves, for every `q`.

The base ring is generic (§7c): a `Ring`/`CommRing` for the algebra, a `Field` for the matrix
block. No real numbers, no measured values.
-/
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import QOU.Core.QStep

namespace QOU.Confinement.PhotonPairPolygon

/-! ## 1. The cubic, the transfer matrix and the expansion of powers -/

/-- The *photon-pair coefficient triple* `(A_k, B_k, C_k)` with `X^k = A_k + B_k X + C_k X²`,
defined by the transfer recurrence `(A, B, C) ↦ (C, A + x·C, B − x·C)` from `(1, 0, 0)`. -/
def photonPairCoeff {R : Type*} [CommRing R] (x : R) : ℕ → R × R × R
  | 0 => (1, 0, 0)
  | k + 1 =>
    let t := photonPairCoeff x k
    (t.2.2, t.1 + x * t.2.2, t.2.1 - x * t.2.2)

/-- The *transfer matrix* of one step `k ↦ k+1`: multiplication by `X` in the basis `1, X, X²`
of `R[X]/(X³ − 1 − xX + xX²)`, acting on coefficient columns `(A, B, C)`. -/
def photonTransfer {R : Type*} [CommRing R] (x : R) : Matrix (Fin 3) (Fin 3) R :=
  !![0, 0, 1; 1, 0, x; 0, 1, -x]

/-- The coefficient column after `k` steps is the `k`-th power of the transfer matrix applied to
`(1, 0, 0)`. -/
theorem coeff_eq_transfer_pow {R : Type*} [CommRing R] (x : R) (k : ℕ) :
    ![(photonPairCoeff x k).1, (photonPairCoeff x k).2.1, (photonPairCoeff x k).2.2] =
      (photonTransfer x ^ k).mulVec ![1, 0, 0] := by
  induction k with
  | zero => simp [photonPairCoeff]
  | succ k ih =>
    rw [pow_succ', ← Matrix.mulVec_mulVec, ← ih]
    ext i
    fin_cases i <;>
      simp [photonPairCoeff, photonTransfer, Matrix.mulVec, dotProduct, Fin.sum_univ_three] <;>
      ring

/-- The coefficients sum to one: at `X = 1` every power is `1`. -/
theorem coeff_sum {R : Type*} [CommRing R] (x : R) (k : ℕ) :
    (photonPairCoeff x k).1 + (photonPairCoeff x k).2.1 + (photonPairCoeff x k).2.2 = 1 := by
  induction k with
  | zero => simp [photonPairCoeff]
  | succ k ih => simp only [photonPairCoeff]; linear_combination ih

/-- The characteristic polynomial of the transfer matrix factors as `(t − 1)(t² + (1+x)t + 1)`:
eigenvalue `1` (the singlet line) and the rotation pair. -/
theorem transfer_charpoly {R : Type*} [CommRing R] (x : R) :
    (photonTransfer x).charpoly =
      (Polynomial.X - 1) * (Polynomial.X ^ 2 + Polynomial.C (1 + x) * Polynomial.X + 1) := by
  rw [Matrix.charpoly, Matrix.det_fin_three]
  simp [photonTransfer, Matrix.of_apply]
  ring

/-- **Expansion of powers.** If `X³ = 1 + x·X − x·X²` with `x` central, then
`X^k = A_k + B_k·X + C_k·X²`. -/
theorem pow_eq_coeff {S : Type*} [Ring S] {R : Type*} [CommRing R] [Algebra R S] (x : R)
    (X : S) (hX : X ^ 3 = 1 + algebraMap R S x * X - algebraMap R S x * X ^ 2) (k : ℕ) :
    X ^ k = algebraMap R S (photonPairCoeff x k).1 +
      algebraMap R S (photonPairCoeff x k).2.1 * X +
      algebraMap R S (photonPairCoeff x k).2.2 * X ^ 2 := by
  induction k with
  | zero => simp [photonPairCoeff]
  | succ k ih =>
    have hX' : X ^ 3 = (1 : S) + x • X - x • X ^ 2 := by
      rw [hX, Algebra.smul_def, Algebra.smul_def]
    have h3 : X ^ 2 * X = X ^ 3 := (pow_succ X 2).symm
    rw [pow_succ, ih]
    show _ = algebraMap R S (photonPairCoeff x k).2.2 +
      algebraMap R S ((photonPairCoeff x k).1 + x * (photonPairCoeff x k).2.2) * X +
      algebraMap R S ((photonPairCoeff x k).2.1 - x * (photonPairCoeff x k).2.2) * X ^ 2
    generalize photonPairCoeff x k = t
    obtain ⟨a, b, c⟩ := t
    have h2 : X * X = X ^ 2 := (sq X).symm
    simp only [Algebra.algebraMap_eq_smul_one]
    simp only [add_mul, smul_mul_assoc, one_mul, h2, h3, hX']
    module

/-- **Three commuting particles.** If `X, Y, Z` pairwise commute and each satisfies the cubic,
then `X^a Y^b Z^c W` is the sum over `i, j, l ∈ {0,1,2}` of `A^{(i)}_a A^{(j)}_b A^{(l)}_c` times
the basis word `X^i Y^j Z^l W`: the 27-word expansion of a three-particle state with a fixed bond
word `W`. Here `coeffAt x k i` is the `i`-th entry of the triple. -/
def coeffAt {R : Type*} [CommRing R] (x : R) (k : ℕ) : Fin 3 → R :=
  ![(photonPairCoeff x k).1, (photonPairCoeff x k).2.1, (photonPairCoeff x k).2.2]

theorem pow_eq_sum {S : Type*} [Ring S] {R : Type*} [CommRing R] [Algebra R S] (x : R)
    (X : S) (hX : X ^ 3 = 1 + algebraMap R S x * X - algebraMap R S x * X ^ 2) (k : ℕ) :
    X ^ k = ∑ i : Fin 3, algebraMap R S (coeffAt x k i) * X ^ (i : ℕ) := by
  rw [pow_eq_coeff x X hX k, Fin.sum_univ_three]
  simp [coeffAt, add_assoc]

theorem pow_mul_pow_mul_pow_expand {S : Type*} [Ring S] {R : Type*} [CommRing R] [Algebra R S]
    (x : R) (X Y Z W : S)
    (hX : X ^ 3 = 1 + algebraMap R S x * X - algebraMap R S x * X ^ 2)
    (hY : Y ^ 3 = 1 + algebraMap R S x * Y - algebraMap R S x * Y ^ 2)
    (hZ : Z ^ 3 = 1 + algebraMap R S x * Z - algebraMap R S x * Z ^ 2)
    (a b c : ℕ) :
    X ^ a * Y ^ b * Z ^ c * W =
      ∑ i : Fin 3, ∑ j : Fin 3, ∑ l : Fin 3,
        algebraMap R S (coeffAt x a i * coeffAt x b j * coeffAt x c l) *
          (X ^ (i : ℕ) * Y ^ (j : ℕ) * Z ^ (l : ℕ) * W) := by
  rw [pow_eq_sum x X hX a, Finset.sum_mul, Finset.sum_mul, Finset.sum_mul]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [pow_eq_sum x Y hY b, Finset.mul_sum, Finset.sum_mul, Finset.sum_mul]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [pow_eq_sum x Z hZ c, Finset.mul_sum, Finset.sum_mul]
  refine Finset.sum_congr rfl fun l _ => ?_
  simp only [map_mul, ← Algebra.smul_def, smul_mul_assoc, mul_smul_comm, smul_smul, mul_assoc]
  congr 1
  ring

/-! ## 2. The two-dimensional block of `H₃(q)` -/

section Block

variable {K : Type*} [CommRing K] (q : K)

local notation "inv" => Ring.inverse

/-- `σ₀` on the 2-dim block (eigenvalues `q`, `−q⁻¹`). -/
noncomputable def s0 : Matrix (Fin 2) (Fin 2) K := !![q, 1; 0, -inv q]

/-- `σ₁` on the 2-dim block. -/
noncomputable def s1 : Matrix (Fin 2) (Fin 2) K := !![-inv q, 0; 1, q]

/-- `h = q − q⁻¹`. -/
noncomputable def hq : K := QOU.Core.QStep.stepTwo q (inv q)
/-- `σ₁⁻¹ = σ₁ − h` (from the quadratic relation). -/
noncomputable def s1inv : Matrix (Fin 2) (Fin 2) K := s1 q - hq q • 1

/-- The chiral photon vertex `V = σ₀σ₁⁻¹` on the 2-dim block. -/
noncomputable def V : Matrix (Fin 2) (Fin 2) K := s0 q * s1inv q

variable {q}

theorem s0_quad (hq0 : IsUnit q) : s0 q * s0 q = hq q • s0 q + 1 := by
  rw [s0, Matrix.mul_fin_two]
  have e := Ring.mul_inverse_cancel _ hq0
  ext i j; fin_cases i <;> fin_cases j <;> simp [hq]
  all_goals try simp only [QOU.Core.QStep.stepTwo]
  · linear_combination (1) * e
  · ring
  · linear_combination (1) * e

theorem s1_quad (hq0 : IsUnit q) : s1 q * s1 q = hq q • s1 q + 1 := by
  rw [s1, Matrix.mul_fin_two]
  have e := Ring.mul_inverse_cancel _ hq0
  ext i j; fin_cases i <;> fin_cases j <;> simp [hq]
  all_goals try simp only [QOU.Core.QStep.stepTwo]
  · linear_combination (1) * e
  · ring
  · linear_combination (1) * e

theorem braid (hq0 : IsUnit q) : s0 q * s1 q * s0 q = s1 q * s0 q * s1 q := by
  rw [s0, s1, Matrix.mul_fin_two, Matrix.mul_fin_two, Matrix.mul_fin_two, Matrix.mul_fin_two]
  have e := Ring.mul_inverse_cancel _ hq0
  ext i j; fin_cases i <;> fin_cases j <;> simp
  all_goals try simp only [QOU.Core.QStep.stepTwo]
  · linear_combination (-q - Ring.inverse q) * e
  · linear_combination (-1) * e
  · linear_combination (1) * e
  · linear_combination (q + Ring.inverse q) * e

/-- `σ₁⁻¹ = σ₁ − h` in explicit entries. -/
theorem s1inv_eq : s1inv q = !![-q, 0; 1, inv q] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [s1inv, s1, hq] <;> ring

theorem s1_mul_s1inv (hq0 : IsUnit q) : s1 q * s1inv q = 1 := by
  rw [s1, s1inv_eq, Matrix.mul_fin_two, Matrix.one_fin_two]
  have e := Ring.mul_inverse_cancel _ hq0
  ext i j; fin_cases i <;> fin_cases j <;> simp
  all_goals try simp only [QOU.Core.QStep.stepTwo]
  · linear_combination (1) * e
  · linear_combination (1) * e

/-- The vertex in explicit entries. -/
theorem V_eq : V q = !![1 - q ^ 2, inv q; -inv q, -inv q ^ 2] := by
  rw [V, s0, s1inv_eq, Matrix.mul_fin_two]
  ext i j; fin_cases i <;> fin_cases j <;> simp <;> ring

theorem V_trace (hq0 : IsUnit q) : (V q).trace = -(1 + hq q ^ 2) := by
  rw [V_eq, Matrix.trace_fin_two_of, hq]
  have e := Ring.mul_inverse_cancel _ hq0
  all_goals try simp only [QOU.Core.QStep.stepTwo]
  · linear_combination (-2) * e

theorem V_det (hq0 : IsUnit q) : (V q).det = 1 := by
  rw [V_eq, Matrix.det_fin_two_of]
  have e := Ring.mul_inverse_cancel _ hq0
  all_goals try simp only [QOU.Core.QStep.stepTwo]
  · linear_combination (q*Ring.inverse q + 1) * e

/-- **Quadratic relation of the vertex on the block**: `V² + (1+h²)V + 1 = 0`. -/
theorem V_quadratic (hq0 : IsUnit q) : V q * V q + (1 + hq q ^ 2) • V q + 1 = 0 := by
  rw [V_eq, Matrix.mul_fin_two, Matrix.one_fin_two, hq]
  have e := Ring.mul_inverse_cancel _ hq0
  ext i j; fin_cases i <;> fin_cases j <;> simp
  all_goals try simp only [QOU.Core.QStep.stepTwo]
  · linear_combination (2*q^2 - q*Ring.inverse q - 3) * e
  · linear_combination (-2*Ring.inverse q) * e
  · linear_combination (2*Ring.inverse q) * e
  · linear_combination (-q*Ring.inverse q + 2*Ring.inverse q^2 - 1) * e

/-- `V² = −(1+h²)V − 1`, the quadratic relation solved for `V²`. -/
theorem V_mul_V (hq0 : IsUnit q) : V q * V q = -((1 + hq q ^ 2) • V q) - 1 := by
  rw [← sub_eq_zero, ← V_quadratic hq0]; abel

/-- **The photon-pair cubic** on the block, with `x = h²`. -/
theorem V_cubic (hq0 : IsUnit q) :
    V q ^ 3 = 1 + hq q ^ 2 • V q - hq q ^ 2 • V q ^ 2 := by
  have e3 : V q ^ 3 = V q * V q * V q := by rw [pow_succ, pow_two]
  rw [e3, V_mul_V hq0, sub_mul, neg_mul, smul_mul_assoc, one_mul, V_mul_V hq0, pow_two (V q),
    V_mul_V hq0]
  module

/-- The trace recurrence `tr V^{k+2} = tr V · tr V^{k+1} − tr V^k` (Cayley–Hamilton, `det V = 1`);
with `tr V⁰ = 2` this gives `χ_(2,1)(V^k) = 2·T_k(−(1+h²)/2)`. -/
theorem V_trace_rec (hq0 : IsUnit q) (k : ℕ) :
    (V q ^ (k + 2)).trace = -(1 + hq q ^ 2) * (V q ^ (k + 1)).trace - (V q ^ k).trace := by
  have e : V q ^ (k + 2) = -((1 + hq q ^ 2) • V q ^ (k + 1)) - V q ^ k := by
    rw [pow_succ (V q) (k + 1), pow_succ (V q) k, mul_assoc, V_mul_V hq0, mul_sub, mul_neg,
      mul_smul_comm, mul_one]
  rw [e, Matrix.trace_sub, Matrix.trace_neg, Matrix.trace_smul, smul_eq_mul]
  ring

/-! ## 3. The q-normal -/

/-- The *q-normal* of an invertible map: `N(V) = V − V⁻¹`. -/
noncomputable def qNormal {n : Type*} [Fintype n] [DecidableEq n]
    (M : Matrix n n K) : Matrix n n K := M - M⁻¹

/-- On the block, `V⁻¹ = −V − (1+h²)`, so the q-normal is `2V + (1+h²)`. -/
theorem qNormal_block (hq0 : IsUnit q) : qNormal (V q) = 2 • V q + (1 + hq q ^ 2) • 1 := by
  have hinv : (V q)⁻¹ = -(V q) - (1 + hq q ^ 2) • 1 := by
    rw [Matrix.inv_eq_right_inv]
    rw [mul_sub, mul_neg, mul_smul_comm, mul_one, V_mul_V hq0]
    abel
  rw [qNormal, hinv]; module

/-- **The q-normal squares to a negative scalar**: `N² = −(1 − h²)(3 + h²)`. At `q = 1` it is
`−3`, the 120° triangle; the unit q-normal `N/√((1−h²)(3+h²))` is a quarter turn. -/
theorem qNormal_sq (hq0 : IsUnit q) :
    qNormal (V q) * qNormal (V q) = (-(1 - hq q ^ 2) * (3 + hq q ^ 2)) • (1 : Matrix _ _ K) := by
  rw [qNormal_block hq0]
  have h2 := V_quadratic hq0
  have : V q * V q = -((1 + hq q ^ 2) • V q) - 1 := by
    rw [← sub_eq_zero, ← h2]; abel
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, this]
  module

end Block

/-- **The q-normal is perpendicular in any preserved symmetric metric.** If `B` is a symmetric
bilinear form and `T` an invertible linear map with `B (T u) (T v) = B u v`, then
`B v ((T − T⁻¹) v) = 0` for every `v`. -/
theorem qNormal_orthogonal {K M : Type*} [CommRing K] [AddCommGroup M] [Module K M]
    (B : LinearMap.BilinForm K M) (hB : B.IsSymm) (T : M ≃ₗ[K] M)
    (hT : ∀ u v, B (T u) (T v) = B u v) (v : M) :
    B v (T v - T.symm v) = 0 := by
  have h1 : B v (T.symm v) = B (T v) v := by
    have := hT v (T.symm v)
    rw [LinearEquiv.apply_symm_apply] at this
    exact this.symm
  have h2 : B (T v) v = B v (T v) := by
    simpa using hB.eq (T v) v
  rw [map_sub, h1, h2, sub_self]

/-- **`prop:q-normal-perpendicular`, both parts.** On the two-dimensional block of `H₃(q)`,
`N(V)² = −(1 − h²)(3 + h²)` for `V = σ₀σ₁⁻¹`; and for any symmetric bilinear form `B`
preserved by an invertible linear map `T`, `B v (N(T) v) = 0` for every `v`. -/
theorem q_normal_perpendicular {K : Type*} [CommRing K] (q : K) (hq0 : IsUnit q) :
    qNormal (V q) * qNormal (V q) = (-(1 - hq q ^ 2) * (3 + hq q ^ 2)) • (1 : Matrix _ _ K) ∧
    ∀ {M : Type*} [AddCommGroup M] [Module K M] (B : LinearMap.BilinForm K M), B.IsSymm →
      ∀ T : M ≃ₗ[K] M, (∀ u v, B (T u) (T v) = B u v) → ∀ v : M, B v (T v - T.symm v) = 0 :=
  ⟨qNormal_sq hq0, fun B hB T hT v => qNormal_orthogonal B hB T hT v⟩

end QOU.Confinement.PhotonPairPolygon
