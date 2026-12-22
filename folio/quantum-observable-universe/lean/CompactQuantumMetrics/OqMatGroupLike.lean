import CompactQuantumMetrics.OqMatCopHom

/-!
# The quantum determinant of `O_q(M₃)` is group-like

`Delta3_qdet3`: `Δ(qdet3) = qdet3 ⊗ qdet3` (bean `qou-7l5v`, step 7).

For a triple of rows `(i, j, k)` let `minor3 i j k = Σ_σ (-q)^ℓ(σ) x_{iσ0} x_{jσ1} x_{kσ2}`, so that
`minor3 0 1 2 = qdet3`. Expanding the coproduct gives

  `Δ(qdet3) = Σ_{i,j,k} x_{0i} x_{1j} x_{2k} ⊗ minor3 i j k`.

The FRT relations say that `minor3` is `q`-alternating in its rows: it vanishes when two adjacent
rows agree, and exchanging two adjacent rows that are in increasing order multiplies it by `-q`
(`minor3_self_left`, `minor3_swap_left` and their right-hand versions). So only the six permutations
of `(0, 1, 2)` survive, with coefficient `(-q)^ℓ`, and the first tensor factors add up to `qdet3`.
Both alternation rules reduce to the `2 × 2` minors `minor2`.

-- Ref: [klimyk-schmudgen1997] A. Klimyk, K. Schmüdgen, Quantum Groups and Their Representations,
--   §9.2 (quantum determinants and minors).
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqMat

variable {R : Type*} [CommRing R] {q : Rˣ}

section Minors

variable {n : ℕ}

/-- The `2 × 2` quantum minor of rows `i, j` and columns `a, b`. -/
noncomputable def minor2 (R : Type*) [CommRing R] (q : Rˣ) {n : ℕ} (i j a b : Fin n) :
    OqMat R q n :=
  x R q n i a * x R q n j b - (q : R) • (x R q n i b * x R q n j a)

theorem minor2_self (i : Fin n) {a b : Fin n} (h : a < b) : minor2 R q i i a b = 0 := by
  rw [minor2, x_row h, sub_self]

theorem minor2_swap {i j a b : Fin n} (hij : i < j) (h : a < b) :
    minor2 R q j i a b = (-(q : R)) • minor2 R q i j a b := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  rw [minor2, minor2, ← x_anti (R := R) (q := q) hij h, x_diag (R := R) (q := q) hij h]
  match_scalars <;> first | ring1 | linear_combination hq | linear_combination -hq

end Minors

/-- The `q`-alternating sum of rows `i, j, k` over the columns `0, 1, 2`. -/
noncomputable def minor3 (R : Type*) [CommRing R] (q : Rˣ) (i j k : Fin 3) : OqMat R q 3 :=
  x R q 3 i 0 * x R q 3 j 1 * x R q 3 k 2
    - (q : R) • (x R q 3 i 0 * x R q 3 j 2 * x R q 3 k 1)
    - (q : R) • (x R q 3 i 1 * x R q 3 j 0 * x R q 3 k 2)
    + ((q : R) ^ 2) • (x R q 3 i 1 * x R q 3 j 2 * x R q 3 k 0)
    + ((q : R) ^ 2) • (x R q 3 i 2 * x R q 3 j 0 * x R q 3 k 1)
    - ((q : R) ^ 3) • (x R q 3 i 2 * x R q 3 j 1 * x R q 3 k 0)

theorem minor3_eq_qdet3 : minor3 R q 0 1 2 = qdet3 q := rfl

theorem minor3_left (i j k : Fin 3) :
    minor3 R q i j k = minor2 R q i j 0 1 * x R q 3 k 2 - (q : R) • (minor2 R q i j 0 2 * x R q 3 k 1)
      + ((q : R) ^ 2) • (minor2 R q i j 1 2 * x R q 3 k 0) := by
  simp only [minor3, minor2, sub_mul, smul_mul_assoc, smul_sub, smul_smul]
  module

theorem minor3_right (i j k : Fin 3) :
    minor3 R q i j k = x R q 3 i 0 * minor2 R q j k 1 2 - (q : R) • (x R q 3 i 1 * minor2 R q j k 0 2)
      + ((q : R) ^ 2) • (x R q 3 i 2 * minor2 R q j k 0 1) := by
  simp only [minor3, minor2, mul_sub, mul_smul_comm, smul_sub, smul_smul, mul_assoc]
  module

theorem minor3_self_left (i k : Fin 3) : minor3 R q i i k = 0 := by
  rw [minor3_left, minor2_self i (by decide), minor2_self i (by decide), minor2_self i (by decide)]
  simp

theorem minor3_self_right (i j : Fin 3) : minor3 R q i j j = 0 := by
  rw [minor3_right, minor2_self j (by decide), minor2_self j (by decide), minor2_self j (by decide)]
  simp

theorem minor3_swap_left {i j : Fin 3} (h : i < j) (k : Fin 3) :
    minor3 R q j i k = (-(q : R)) • minor3 R q i j k := by
  have e01 := minor2_swap (R := R) (q := q) h (show (0 : Fin 3) < 1 by decide)
  have e02 := minor2_swap (R := R) (q := q) h (show (0 : Fin 3) < 2 by decide)
  have e12 := minor2_swap (R := R) (q := q) h (show (1 : Fin 3) < 2 by decide)
  rw [minor3_left j i, minor3_left i j, e01, e02, e12, smul_mul_assoc, smul_mul_assoc,
    smul_mul_assoc]
  module

theorem minor3_swap_right (i : Fin 3) {j k : Fin 3} (h : j < k) :
    minor3 R q i k j = (-(q : R)) • minor3 R q i j k := by
  have e01 := minor2_swap (R := R) (q := q) h (show (0 : Fin 3) < 1 by decide)
  have e02 := minor2_swap (R := R) (q := q) h (show (0 : Fin 3) < 2 by decide)
  have e12 := minor2_swap (R := R) (q := q) h (show (1 : Fin 3) < 2 by decide)
  rw [minor3_right i k j, minor3_right i j k, e01, e02, e12, mul_smul_comm, mul_smul_comm, mul_smul_comm]
  module

open TensorProduct in
/-- The coproduct of the quantum determinant, expanded along the middle index. -/
theorem Delta3_qdet3_expand :
    Delta3 (R := R) (q := q) (qdet3 q) =
      ∑ i, ∑ j, ∑ k, (x R q 3 0 i * x R q 3 1 j * x R q 3 2 k) ⊗ₜ[R] minor3 R q i j k := by
  have key : ∀ a b c : Fin 3, Delta3 (R := R) (q := q) (x R q 3 0 a * x R q 3 1 b * x R q 3 2 c) =
      ∑ i, ∑ j, ∑ k, (x R q 3 0 i * x R q 3 1 j * x R q 3 2 k) ⊗ₜ[R]
        (x R q 3 i a * x R q 3 j b * x R q 3 k c) := fun a b c => by
    simp only [map_mul, Delta3_x, Fin.sum_univ_three, add_mul, mul_add,
      Algebra.TensorProduct.tmul_mul_tmul]
    abel
  simp only [qdet3, map_sub, map_add, map_smul, key, minor3, TensorProduct.tmul_sub,
    TensorProduct.tmul_add, TensorProduct.tmul_smul, Fin.sum_univ_three, smul_add]
  abel

open TensorProduct in
/-- **The quantum determinant is group-like**: `Δ(qdet3) = qdet3 ⊗ qdet3`. -/
theorem Delta3_qdet3 :
    Delta3 (R := R) (q := q) (qdet3 q) = qdet3 q ⊗ₜ[R] qdet3 q := by
  have h01 : (0 : Fin 3) < 1 := by decide
  have h02 : (0 : Fin 3) < 2 := by decide
  have h12 : (1 : Fin 3) < 2 := by decide
  have e010 : minor3 R q 0 1 0 = 0 := by rw [minor3_swap_right 0 h01, minor3_self_left]; simp
  have e020 : minor3 R q 0 2 0 = 0 := by rw [minor3_swap_right 0 h02, minor3_self_left]; simp
  have e101 : minor3 R q 1 0 1 = 0 := by rw [minor3_swap_left h01, minor3_self_right]; simp
  have e121 : minor3 R q 1 2 1 = 0 := by rw [minor3_swap_right 1 h12, minor3_self_left]; simp
  have e202 : minor3 R q 2 0 2 = 0 := by rw [minor3_swap_left h02, minor3_self_right]; simp
  have e212 : minor3 R q 2 1 2 = 0 := by rw [minor3_swap_left h12, minor3_self_right]; simp
  have p021 : minor3 R q 0 2 1 = (-(q : R)) • qdet3 q := minor3_swap_right 0 h12
  have p102 : minor3 R q 1 0 2 = (-(q : R)) • qdet3 q := minor3_swap_left h01 2
  have p120 : minor3 R q 1 2 0 = (q : R) ^ 2 • qdet3 q := by
    rw [minor3_swap_right 1 h02, p102]; module
  have p201 : minor3 R q 2 0 1 = (q : R) ^ 2 • qdet3 q := by
    rw [minor3_swap_left h02, p021]; module
  have p210 : minor3 R q 2 1 0 = (-(q : R) ^ 3) • qdet3 q := by
    rw [minor3_swap_left h12, p120]; module
  rw [Delta3_qdet3_expand]
  simp only [Fin.sum_univ_three, minor3_self_left, minor3_self_right, e010, e020, e101, e121, e202,
    e212, p021, p102, p120, p201, p210, minor3_eq_qdet3, TensorProduct.tmul_zero, add_zero, zero_add,
    TensorProduct.tmul_smul]
  have e : ∀ D : OqMat R q 3, qdet3 q ⊗ₜ[R] D =
      (x R q 3 0 0 * x R q 3 1 1 * x R q 3 2 2) ⊗ₜ[R] D
        - (q : R) • (x R q 3 0 0 * x R q 3 1 2 * x R q 3 2 1) ⊗ₜ[R] D
        - (q : R) • (x R q 3 0 1 * x R q 3 1 0 * x R q 3 2 2) ⊗ₜ[R] D
        + ((q : R) ^ 2) • (x R q 3 0 1 * x R q 3 1 2 * x R q 3 2 0) ⊗ₜ[R] D
        + ((q : R) ^ 2) • (x R q 3 0 2 * x R q 3 1 0 * x R q 3 2 1) ⊗ₜ[R] D
        - ((q : R) ^ 3) • (x R q 3 0 2 * x R q 3 1 1 * x R q 3 2 0) ⊗ₜ[R] D := fun D => by
    simp only [qdet3, TensorProduct.sub_tmul, TensorProduct.add_tmul, TensorProduct.smul_tmul']
  rw [e]
  module

end QOU.AlgebraicSubstrate.OqMat

