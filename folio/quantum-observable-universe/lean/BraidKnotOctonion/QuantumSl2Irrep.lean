import BraidKnotOctonion.QuantumSl2Fundamental
import Mathlib.Tactic.Module
import Mathlib.Algebra.Ring.GeomSum

/-!
# The `(m+1)`-dimensional irreducible representation of `U_q(sl₂)`

`QuantumSl2Fundamental.lean` gives the representation-data structure `Rep q ι`, the
coproduct and the 2-dimensional fundamental. This file gives the general
`(m+1)`-dimensional representation `V_{m+1}` (highest weight `m`), the input to the
colored Jones polynomial `J_N` with `N = m+1`.

## Conventions

Base: a generic field `𝕜` (§7c), `q ≠ 0`, `q − q⁻¹ ≠ 0`. Basis `v_0, …, v_m` with
`v_0` the highest-weight vector (Kassel, *Quantum Groups*, Thm VI.3.5, `V_{1,m}`):

* `K v_p = q^{m−2p} v_p`,
* `E v_p = [m−p+1] v_{p−1}` (and `E v_0 = 0`),
* `F v_p = [p+1] v_{p+1}` (and `F v_m = 0`),

with `[k] = (q^k − q^{−k})/(q − q⁻¹)`. The relation `[E,F] = (K − K⁻¹)/(q − q⁻¹)` reduces
to the quantum-integer identity `[m−p][p+1] − [p][m−p+1] = [m−2p]`
(`qint_commutator`).

Matrix convention: column `j` is the image of `v_j`, so `E` has entries on the
superdiagonal (`E_{j−1,j}`) and `F` on the subdiagonal (`F_{j+1,j}`).

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VI §3
-/

namespace QOU.Mass.QuantumSl2

open Matrix

variable {𝕜 : Type*} [Field 𝕜]

/-- The quantum integer `[k] = (q^k − q^{−k})/(q − q⁻¹)`. -/
def qint (q : 𝕜) (k : ℕ) : 𝕜 := (q ^ k - q⁻¹ ^ k) / (q - q⁻¹)

@[simp] theorem qint_zero (q : 𝕜) : qint q 0 = 0 := by simp [qint]

/-! ### Over a commutative ring

`qintOf q qi k = Σ_{i<k} q^i qi^(k-1-i)` is the quantum integer with no division
(`qi` stands for `q⁻¹`); `qintOf q qi k · (q − qi) = q^k − qi^k`, and over a field with
`q − q⁻¹ ≠ 0` it is `qint` (`qint_eq_qintOf`).  The irreducible `V_{m+1}` is a `RepOf`
over any commutative ring (`irrepOf`). -/

section RingForm

variable {R : Type*} [CommRing R]

/-- The quantum integer over a commutative ring, `[k] = Σ_{i<k} q^i qi^(k-1-i)`. -/
def qintOf (q qi : R) (k : ℕ) : R := ∑ i ∈ Finset.range k, q ^ i * qi ^ (k - 1 - i)

@[simp] theorem qintOf_zero (q qi : R) : qintOf q qi 0 = 0 := by simp [qintOf]

@[simp] theorem qintOf_one (q qi : R) : qintOf q qi 1 = 1 := by simp [qintOf]

/-- `[k](q − qi) = q^k − qi^k`. -/
theorem qintOf_mul_sub (q qi : R) (k : ℕ) : qintOf q qi k * (q - qi) = q ^ k - qi ^ k :=
  geom_sum₂_mul q qi k

/-- `[p+1] = q^p + qi [p]`. -/
theorem qintOf_succ (q qi : R) (p : ℕ) : qintOf q qi (p + 1) = q ^ p + qi * qintOf q qi p := by
  unfold qintOf
  simp only [Nat.add_sub_cancel]
  exact geom_sum₂_succ_eq q qi

/-- `[k]` is symmetric in `q ↔ qi`. -/
theorem qintOf_comm (q qi : R) (k : ℕ) : qintOf q qi k = qintOf qi q k :=
  geom_sum₂_comm q qi k

/-- `[p+1] = qi^p + q [p]`. -/
theorem qintOf_succ' (q qi : R) (p : ℕ) : qintOf q qi (p + 1) = qi ^ p + q * qintOf q qi p := by
  rw [qintOf_comm, qintOf_succ, qintOf_comm]

/-- **The quantum-integer commutator identity, cleared**:
`(q − qi)([a][p+1] − [p][a+1]) = q^a qi^p − qi^a q^p`. -/
theorem qintOf_commutator (q qi : R) (a p : ℕ) :
    (q - qi) * (qintOf q qi a * qintOf q qi (p + 1) - qintOf q qi p * qintOf q qi (a + 1))
      = q ^ a * qi ^ p - qi ^ a * q ^ p := by
  rw [qintOf_succ q qi p, qintOf_succ q qi a]
  linear_combination q ^ p * qintOf_mul_sub q qi a - q ^ a * qintOf_mul_sub q qi p

variable (q qi : R)

/-- `E` on `V_{m+1}` over a commutative ring. -/
def irrepEOf (m : ℕ) : Matrix (Fin (m + 1)) (Fin (m + 1)) R :=
  fun i j => if (i : ℕ) + 1 = j then qintOf q qi (m - j + 1) else 0

/-- `F` on `V_{m+1}` over a commutative ring. -/
def irrepFOf (m : ℕ) : Matrix (Fin (m + 1)) (Fin (m + 1)) R :=
  fun i j => if (i : ℕ) = j + 1 then qintOf q qi (j + 1) else 0

/-- `K` on `V_{m+1}`: `K v_j = q^{m−j} qi^j v_j`. -/
def irrepKpOf (m : ℕ) : Matrix (Fin (m + 1)) (Fin (m + 1)) R :=
  Matrix.diagonal fun j => q ^ (m - (j : ℕ)) * qi ^ (j : ℕ)

/-- `K⁻¹` on `V_{m+1}`. -/
def irrepKmOf (m : ℕ) : Matrix (Fin (m + 1)) (Fin (m + 1)) R :=
  Matrix.diagonal fun j => qi ^ (m - (j : ℕ)) * q ^ (j : ℕ)

variable {q qi}

theorem irrepEOf_mul_irrepFOf (m : ℕ) :
    irrepEOf q qi m * irrepFOf q qi m
      = Matrix.diagonal fun j : Fin (m + 1) =>
          qintOf q qi (m - (j : ℕ)) * qintOf q qi ((j : ℕ) + 1) := by
  ext ⟨i, hi⟩ ⟨j, hj⟩
  simp only [mul_apply, irrepEOf, irrepFOf, diagonal_apply, Fin.mk.injEq]
  rw [Fin.sum_univ_eq_sum_range (fun k => (if i + 1 = k then qintOf q qi (m - k + 1) else 0) *
    (if k = j + 1 then qintOf q qi (j + 1) else 0))]
  simp only [ite_mul, zero_mul, mul_ite, mul_zero]
  rw [Finset.sum_ite_eq']
  simp only [Finset.mem_range]
  by_cases hij : i = j
  · subst hij
    by_cases him : i + 1 < m + 1
    · simp [him, show m - (i + 1) + 1 = m - i by omega]
    · have : m - i = 0 := by omega
      simp [him, this]
  · simp only [hij, if_false]
    split_ifs <;> first | rfl | omega

theorem irrepFOf_mul_irrepEOf (m : ℕ) :
    irrepFOf q qi m * irrepEOf q qi m
      = Matrix.diagonal fun j : Fin (m + 1) =>
          qintOf q qi (j : ℕ) * qintOf q qi (m - (j : ℕ) + 1) := by
  ext ⟨i, hi⟩ ⟨j, hj⟩
  simp only [mul_apply, irrepEOf, irrepFOf, diagonal_apply, Fin.mk.injEq]
  rw [Fin.sum_univ_eq_sum_range (fun k => (if i = k + 1 then qintOf q qi (k + 1) else 0) *
    (if k + 1 = j then qintOf q qi (m - j + 1) else 0))]
  by_cases hij : i = j
  · subst hij
    rcases Nat.eq_zero_or_pos i with h0 | hpos
    · subst h0
      simp
    · obtain ⟨k, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
      rw [Finset.sum_eq_single k]
      · simp
      · intro b _ hb; rw [if_neg (by omega), zero_mul]
      · intro h; exact absurd (Finset.mem_range.mpr (by omega)) h
  · simp only [hij, if_false]
    apply Finset.sum_eq_zero
    intro k _
    split_ifs <;> first | omega | simp

/-- **The `(m+1)`-dimensional irreducible representation over a commutative ring.** -/
def irrepOf (hqi : q * qi = 1) (m : ℕ) : RepOf q qi (Fin (m + 1)) where
  E := irrepEOf q qi m
  F := irrepFOf q qi m
  Kp := irrepKpOf q qi m
  Km := irrepKmOf q qi m
  Kp_Km := by
    rw [irrepKpOf, irrepKmOf, diagonal_mul_diagonal, ← diagonal_one]
    congr 1; funext j
    rw [show q ^ (m - (j : ℕ)) * qi ^ (j : ℕ) * (qi ^ (m - (j : ℕ)) * q ^ (j : ℕ))
        = (q * qi) ^ (m - (j : ℕ)) * (q * qi) ^ (j : ℕ) by ring, hqi, one_pow, one_pow, one_mul]
  Km_Kp := by
    rw [irrepKpOf, irrepKmOf, diagonal_mul_diagonal, ← diagonal_one]
    congr 1; funext j
    rw [show qi ^ (m - (j : ℕ)) * q ^ (j : ℕ) * (q ^ (m - (j : ℕ)) * qi ^ (j : ℕ))
        = (q * qi) ^ (m - (j : ℕ)) * (q * qi) ^ (j : ℕ) by ring, hqi, one_pow, one_pow, one_mul]
  KE := by
    ext ⟨i, hi⟩ ⟨j, hj⟩
    simp only [irrepKpOf, irrepKmOf, diagonal_mul, mul_diagonal, irrepEOf, smul_apply (m := _),
      smul_eq_mul]
    by_cases h : i + 1 = j
    · subst h
      simp only [if_true]
      rw [show m - i = (m - (i + 1)) + 1 by omega]
      rw [show q ^ (m - (i + 1) + 1) * qi ^ i * qintOf q qi (m - (i + 1) + 1)
            * (qi ^ (m - (i + 1)) * q ^ (i + 1))
          = (q * qi) ^ (m - (i + 1)) * (q * qi) ^ i * (q ^ 2 * qintOf q qi (m - (i + 1) + 1))
          by ring, hqi, one_pow, one_pow, one_mul, one_mul]
    · simp [h]
  KF := by
    ext ⟨i, hi⟩ ⟨j, hj⟩
    simp only [irrepKpOf, irrepKmOf, diagonal_mul, mul_diagonal, irrepFOf, smul_apply (m := _),
      smul_eq_mul]
    by_cases h : i = j + 1
    · subst h
      simp only [if_true]
      rw [show m - j = (m - (j + 1)) + 1 by omega]
      rw [show q ^ (m - (j + 1)) * qi ^ (j + 1) * qintOf q qi (j + 1)
            * (qi ^ (m - (j + 1) + 1) * q ^ j)
          = (q * qi) ^ (m - (j + 1)) * (q * qi) ^ j * (qi ^ 2 * qintOf q qi (j + 1))
          by ring, hqi, one_pow, one_pow, one_mul, one_mul]
    · simp [h]
  EF := by
    rw [irrepEOf_mul_irrepFOf, irrepFOf_mul_irrepEOf, diagonal_sub, irrepKpOf, irrepKmOf,
      diagonal_sub, ← diagonal_smul]
    congr 1; funext ⟨j, hj⟩
    simp only [Pi.smul_apply, smul_eq_mul]
    exact qintOf_commutator q qi (m - j) j

end RingForm

/-- Over a field with `q − q⁻¹ ≠ 0`, `qint` is the ring quantum integer at `qi = q⁻¹`. -/
theorem qint_eq_qintOf {q : 𝕜} (hq2 : q - q⁻¹ ≠ 0) (k : ℕ) : qint q k = qintOf q q⁻¹ k := by
  rw [qint, div_eq_iff hq2, qintOf_mul_sub]

/-- The quantum-integer identity behind `[E,F] = (K − K⁻¹)/(q − q⁻¹)`:
`[a][p+1] − [p][a+1] = (q^a q^{−p} − q^{−a} q^p)/(q − q⁻¹)`, i.e. `[a − p]` when `a ≥ p`.
Used with `a = m − p`. -/
theorem qint_commutator (q : 𝕜) (_hq : q ≠ 0) (a p : ℕ) :
    qint q a * qint q (p + 1) - qint q p * qint q (a + 1)
      = (q - q⁻¹)⁻¹ * (q ^ a * q⁻¹ ^ p - q⁻¹ ^ a * q ^ p) := by
  by_cases hq2 : q - q⁻¹ = 0
  · simp [qint, hq2]
  rw [qint_eq_qintOf hq2, qint_eq_qintOf hq2, qint_eq_qintOf hq2, qint_eq_qintOf hq2,
    eq_inv_mul_iff_mul_eq₀ hq2]
  exact qintOf_commutator q q⁻¹ a p

variable (q : 𝕜)

/-- `E` on `V_{m+1}`: `E v_j = [m−j+1] v_{j−1}`. -/
def irrepE (m : ℕ) : Matrix (Fin (m + 1)) (Fin (m + 1)) 𝕜 :=
  fun i j => if (i : ℕ) + 1 = j then qint q (m - j + 1) else 0

/-- `F` on `V_{m+1}`: `F v_j = [j+1] v_{j+1}`. -/
def irrepF (m : ℕ) : Matrix (Fin (m + 1)) (Fin (m + 1)) 𝕜 :=
  fun i j => if (i : ℕ) = j + 1 then qint q (j + 1) else 0

/-- `K` on `V_{m+1}`: `K v_j = q^{m−2j} v_j`. -/
def irrepKp (m : ℕ) : Matrix (Fin (m + 1)) (Fin (m + 1)) 𝕜 :=
  Matrix.diagonal fun j => q ^ (m - (j : ℕ)) * q⁻¹ ^ (j : ℕ)

/-- `K⁻¹` on `V_{m+1}`. -/
def irrepKm (m : ℕ) : Matrix (Fin (m + 1)) (Fin (m + 1)) 𝕜 :=
  Matrix.diagonal fun j => q⁻¹ ^ (m - (j : ℕ)) * q ^ (j : ℕ)


variable {q}

theorem irrepE_mul_irrepF (m : ℕ) :
    irrepE q m * irrepF q m
      = Matrix.diagonal fun j : Fin (m + 1) => qint q (m - (j : ℕ)) * qint q ((j : ℕ) + 1) := by
  ext ⟨i, hi⟩ ⟨j, hj⟩
  simp only [mul_apply, irrepE, irrepF, diagonal_apply, Fin.mk.injEq]
  rw [Fin.sum_univ_eq_sum_range (fun k => (if i + 1 = k then qint q (m - k + 1) else 0) *
    (if k = j + 1 then qint q (j + 1) else 0))]
  simp only [ite_mul, zero_mul, mul_ite, mul_zero]
  rw [Finset.sum_ite_eq']
  simp only [Finset.mem_range]
  by_cases hij : i = j
  · subst hij
    by_cases him : i + 1 < m + 1
    · simp [him, show m - (i + 1) + 1 = m - i by omega]
    · have : m - i = 0 := by omega
      simp [him, this]
  · simp only [hij, if_false]
    split_ifs <;> first | rfl | omega

theorem irrepF_mul_irrepE (m : ℕ) :
    irrepF q m * irrepE q m
      = Matrix.diagonal fun j : Fin (m + 1) => qint q (j : ℕ) * qint q (m - (j : ℕ) + 1) := by
  ext ⟨i, hi⟩ ⟨j, hj⟩
  simp only [mul_apply, irrepE, irrepF, diagonal_apply, Fin.mk.injEq]
  rw [Fin.sum_univ_eq_sum_range (fun k => (if i = k + 1 then qint q (k + 1) else 0) *
    (if k + 1 = j then qint q (m - j + 1) else 0))]
  by_cases hij : i = j
  · subst hij
    rcases Nat.eq_zero_or_pos i with h0 | hpos
    · subst h0
      simp
    · obtain ⟨k, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
      rw [Finset.sum_eq_single k]
      · simp
      · intro b _ hb; rw [if_neg (by omega), zero_mul]
      · intro h; exact absurd (Finset.mem_range.mpr (by omega)) h
  · simp only [hij, if_false]
    apply Finset.sum_eq_zero
    intro k _
    split_ifs <;> first | omega | simp

/-- **The `(m+1)`-dimensional irreducible representation `V_{m+1}` of `U_q(sl₂)`.** -/
def irrep (hq : q ≠ 0) (m : ℕ) : Rep q (Fin (m + 1)) where
  E := irrepE q m
  F := irrepF q m
  Kp := irrepKp q m
  Km := irrepKm q m
  Kp_Km := (irrepOf (mul_inv_cancel₀ hq) m).Kp_Km
  Km_Kp := (irrepOf (mul_inv_cancel₀ hq) m).Km_Kp
  KE := by
    ext ⟨i, hi⟩ ⟨j, hj⟩
    simp only [irrepKp, irrepKm, diagonal_mul, mul_diagonal, irrepE, smul_apply (m := _), smul_eq_mul]
    by_cases h : i + 1 = j
    · subst h
      simp only [if_true]
      rw [show m - i = (m - (i + 1)) + 1 by omega]
      rw [show q ^ (m - (i + 1) + 1) * q⁻¹ ^ i * qint q (m - (i + 1) + 1)
            * (q⁻¹ ^ (m - (i + 1)) * q ^ (i + 1))
          = (q * q⁻¹) ^ (m - (i + 1)) * (q * q⁻¹) ^ i * (q ^ 2 * qint q (m - (i + 1) + 1))
          by ring, mul_inv_cancel₀ hq, one_pow, one_pow, one_mul, one_mul]
    · simp [h]
  KF := by
    ext ⟨i, hi⟩ ⟨j, hj⟩
    simp only [irrepKp, irrepKm, diagonal_mul, mul_diagonal, irrepF, smul_apply (m := _), smul_eq_mul]
    by_cases h : i = j + 1
    · subst h
      simp only [if_true]
      rw [show m - j = (m - (j + 1)) + 1 by omega]
      rw [show q ^ (m - (j + 1)) * q⁻¹ ^ (j + 1) * qint q (j + 1)
            * (q⁻¹ ^ (m - (j + 1) + 1) * q ^ j)
          = (q * q⁻¹) ^ (m - (j + 1)) * (q * q⁻¹) ^ j * (q⁻¹ ^ 2 * qint q (j + 1))
          by ring, mul_inv_cancel₀ hq, one_pow, one_pow, one_mul, one_mul]
    · simp [h]
  EF := by
    rw [irrepE_mul_irrepF, irrepF_mul_irrepE, diagonal_sub, irrepKp, irrepKm, diagonal_sub,
      ← diagonal_smul]
    congr 1; funext ⟨j, hj⟩
    simp only [Pi.smul_apply, smul_eq_mul]
    rw [show m - j + 1 = (m - j) + 1 from rfl, qint_commutator q hq (m - j) j]

/-- Over a field with `q − q⁻¹ ≠ 0`, `irrepE` is the ring `irrepEOf` at `qi = q⁻¹`. -/
theorem irrepE_eq_irrepEOf {q : 𝕜} (hq2 : q - q⁻¹ ≠ 0) (m : ℕ) :
    irrepE q m = irrepEOf q q⁻¹ m := by
  ext i j; simp only [irrepE, irrepEOf, qint_eq_qintOf hq2]

/-- Over a field with `q − q⁻¹ ≠ 0`, `irrepF` is the ring `irrepFOf` at `qi = q⁻¹`. -/
theorem irrepF_eq_irrepFOf {q : 𝕜} (hq2 : q - q⁻¹ ≠ 0) (m : ℕ) :
    irrepF q m = irrepFOf q q⁻¹ m := by
  ext i j; simp only [irrepF, irrepFOf, qint_eq_qintOf hq2]

/-- Consistency: `V_2` is the textbook fundamental `fund'` (all four generators agree). -/
theorem irrep_one_eq_fund' (hq : q ≠ 0) (hq2 : q - q⁻¹ ≠ 0) :
    (irrep hq 1).E = (fund' q hq hq2).E ∧ (irrep hq 1).F = (fund' q hq hq2).F ∧
      (irrep hq 1).Kp = (fund' q hq hq2).Kp ∧ (irrep hq 1).Km = (fund' q hq hq2).Km := by
  have h1 : qint q 1 = 1 := by unfold qint; simp [div_self hq2]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [irrep, fund', irrepE, irrepF, irrepKp, irrepKm, h1]


/-! ### `[E, Fⁿ]` in any representation (Kassel, Lemma VI.1.3) -/

namespace Rep

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- `D_n = (q^{−n} K − q^{n} K⁻¹)/(q − q⁻¹)`. -/
def Dk (ρ : Rep q ι) (n : ℕ) : Matrix ι ι 𝕜 :=
  (q - q⁻¹)⁻¹ • (q⁻¹ ^ n • ρ.Kp - q ^ n • ρ.Km)

/-- `K⁻¹ F = q² F K⁻¹`. -/
theorem Km_F (hq : q ≠ 0) (ρ : Rep q ι) : ρ.Km * ρ.F = q ^ 2 • (ρ.F * ρ.Km) := by
  have h : ρ.Km * (ρ.Kp * ρ.F * ρ.Km) = ρ.Km * (q⁻¹ ^ 2 • ρ.F) := by rw [ρ.KF]
  rw [← mul_assoc, ← mul_assoc, ρ.Km_Kp, one_mul, mul_smul_comm] at h
  rw [h, smul_smul, ← mul_pow, mul_inv_cancel₀ hq, one_pow, one_smul]

/-- `D_n F = F D_{n+2}`. -/
theorem Dk_F (hq : q ≠ 0) (ρ : Rep q ι) (n : ℕ) : ρ.Dk n * ρ.F = ρ.F * ρ.Dk (n + 2) := by
  unfold Dk
  rw [smul_mul_assoc, mul_smul_comm, sub_mul, mul_sub, smul_mul_assoc, smul_mul_assoc,
    mul_smul_comm, mul_smul_comm, Kp_F, Km_F hq, smul_smul, smul_smul]
  congr 2 <;> rw [← pow_add]

/-- The scalar recursion `[n+1] D_{n+2} + D_0 = [n+2] D_{n+1}`. -/
theorem Dk_comb (hq : q ≠ 0) (ρ : Rep q ι) (n : ℕ) :
    qint q (n + 1) • ρ.Dk (n + 2) + ρ.Dk 0 = qint q (n + 2) • ρ.Dk (n + 1) := by
  by_cases hq2 : q - q⁻¹ = 0
  · simp [Dk, hq2]
  unfold Dk
  rw [qint_eq_qintOf hq2, qint_eq_qintOf hq2]
  have e : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  have hn : q ^ (n + 1) * q⁻¹ ^ (n + 1) = 1 := by rw [← mul_pow, e, one_pow]
  have h1 : qintOf q q⁻¹ (n + 2) = q ^ (n + 1) + q⁻¹ * qintOf q q⁻¹ (n + 1) :=
    qintOf_succ q q⁻¹ (n + 1)
  have h2 : qintOf q q⁻¹ (n + 2) = q⁻¹ ^ (n + 1) + q * qintOf q q⁻¹ (n + 1) :=
    qintOf_succ' q q⁻¹ (n + 1)
  set c := (q - q⁻¹)⁻¹
  match_scalars
  · linear_combination (-(c * q⁻¹ ^ (n + 1))) * h1 - c * hn
  · linear_combination (c * q ^ (n + 1)) * h2 + c * hn

/-- **`[E, F^{n+1}] = [n+1] F^n D_n`** (Kassel, Lemma VI.1.3). -/
theorem E_F_pow (hq : q ≠ 0) (hq2 : q - q⁻¹ ≠ 0) (ρ : Rep q ι) (n : ℕ) :
    ρ.E * ρ.F ^ (n + 1) - ρ.F ^ (n + 1) * ρ.E = qint q (n + 1) • (ρ.F ^ n * ρ.Dk n) := by
  induction n with
  | zero =>
    have h1 : qint q 1 = 1 := by unfold qint; simp [div_self hq2]
    simp only [zero_add, pow_one, pow_zero, one_mul, h1, one_smul, Dk, ρ.EF]
  | succ n ih =>
    have hsplit : ρ.E * ρ.F ^ (n + 1 + 1) - ρ.F ^ (n + 1 + 1) * ρ.E
        = (ρ.E * ρ.F ^ (n + 1) - ρ.F ^ (n + 1) * ρ.E) * ρ.F
          + ρ.F ^ (n + 1) * (ρ.E * ρ.F - ρ.F * ρ.E) := by
      rw [pow_succ ρ.F (n + 1), sub_mul, mul_sub, ← mul_assoc, ← mul_assoc, mul_assoc _ ρ.F ρ.E]
      abel
    rw [hsplit, ih, ρ.EF, smul_mul_assoc, mul_assoc, Dk_F hq, ← mul_assoc, ← pow_succ]
    have h0 : (q - q⁻¹)⁻¹ • (ρ.Kp - ρ.Km) = ρ.Dk 0 := by simp [Dk]
    rw [h0, ← mul_smul_comm, ← mul_add, Dk_comb hq ρ n, mul_smul_comm]

end Rep

end QOU.Mass.QuantumSl2
