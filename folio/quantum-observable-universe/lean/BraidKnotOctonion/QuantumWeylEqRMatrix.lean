import BraidKnotOctonion.QuantumWeylOnMonomials

/-!
# The `R`-matrix of the columns is the quantum Weyl element of the rows

`U_q(gl₂)` acts on the rows and on the columns of a quantum `2 × 2` matrix, and the two actions
commute. **Theorem** (`weylOp_eq_braid`; Toledano Laredo 2002, Theorem 6.5, for two rows and two
columns). On `x₁₁^a x₂₁^b x₁₂^c x₂₂^d`, Lusztig's quantum Weyl element for the action on the rows is
`(−q)^{a+c}` times the braiding of the two rows, given by the `R`-matrix for the action on the
columns:

  `Σ_{i−j+k = −n} (−1)^j q^{j−ik} E^(i) F^(j) E^(k) = (−q)^{μ₁} · flip ∘ q^{ab + cd} ∘ Σ_n c_n Eⁿ ⊗ Fⁿ`,

with `n = a − b + c − d` and `μ₁ = a + c`, the degree in the first row. `braid_eq_rSum` identifies the
right side with the quasi-`R`-matrix `Alg.rSum`, and `weylOp_eq_rMatrix` combines the two. The base is any
commutative ring in which `q` and all `[n]`, `n ≥ 1`, are units: for example `ℚ(q)`, or `ℚ` with `q = 2`.

**Proof.** Both sides commute with the quantum determinant `D` and with the lowering operator `F` of
the columns: for the left side because the actions commute, for the right side by a telescoping sum
(`braid_det`, `braid_rowsF`). Both sides agree on the first column (`weylOp_column`). The monomials
of the first column generate everything under `F` and `D`: modulo `D`, the operator `F` takes
`x₁₁^{a+1} x₂₁^b x₁₂^c x₂₂^d` to `[a+b+1]` times a power of `q` times the next monomial. So the two
sides agree, by induction on the degree `c + d` in the second column. ∎

-- Ref: [toledano-laredo2000] Theorem 6.5; [lusztig1993] 5.2.1.
-/

namespace QOU.Mass.QuantumSl2

open QOU.SchurWeyl.QSchurWeightIdempotent Finset
open scoped TensorProduct

variable {R : Type*} [CommRing R] {q qi : R}

/-! ### The braiding of the two rows -/

/-- The `n`-th coefficient of the braiding on `x₁₁^a x₂₁^b x₁₂^c x₂₂^d`. -/
def braidCoeff (q qi : R) (a b c d n : ℕ) : R :=
  q ^ ((a + n) * (b - n) + (c - n) * (d + n)) * rBin q qi b c n

/-- The braiding of the two rows, times `(−q)^{μ₁}`. -/
noncomputable def braid (q qi : R) : Module.End R (V R) :=
  (monomialBasis R).constr R fun p => (-q) ^ (p.1.1 + p.2.1) •
    ∑ n ∈ range (p.1.2 + 1), braidCoeff q qi p.1.1 p.1.2 p.2.1 p.2.2 n •
      X R (p.1.2 - n) (p.1.1 + n) (p.2.2 + n) (p.2.1 - n)

lemma braidCoeff_eq_zero {a b c d n : ℕ} (h : b < n ∨ c < n) : braidCoeff q qi a b c d n = 0 := by
  rw [braidCoeff, rBin_eq_zero h, mul_zero]

lemma braid_X (a b c d K : ℕ) (hK : b < K) : braid q qi (X R a b c d) = (-q) ^ (a + c) •
    ∑ n ∈ range K, braidCoeff q qi a b c d n • X R (b - n) (a + n) (d + n) (c - n) := by
  rw [← monomialBasis_apply, braid, Module.Basis.constr_basis]
  congr 1
  refine sum_subset (range_subset_range.2 hK) fun n _ hn => ?_
  rw [braidCoeff_eq_zero (Or.inl (by simpa using hn)), zero_smul]

/-- Cancel the unit `[n+1]`. -/
lemma cancel_qint (hu : ∀ n, IsUnit (qintOf q qi (n + 1))) (n : ℕ) {x : R}
    (h : qintOf q qi (n + 1) * x = 0) : x = 0 := (hu n).mul_right_eq_zero.1 h

/-- The coefficient identity behind `braid_det`. -/
lemma det_coeff (hq : q * qi = 1) (hu : ∀ n, IsUnit (qintOf q qi (n + 1))) (a b c d n : ℕ) :
    q * braidCoeff q qi a (b + 1) (c + 1) d (n + 1) -
        braidCoeff q qi a b c d (n + 1) * q ^ (1 + (a + (n + 1)) + (d + (n + 1))) +
      (braidCoeff q qi a b c d n - q * q ^ (1 + b + c) * braidCoeff q qi (a + 1) b c (d + 1) n) =
      0 := by
  rcases lt_or_ge b n with h | hb
  · simp [braidCoeff_eq_zero (q := q) (qi := qi) (n := n) (Or.inl h),
      braidCoeff_eq_zero (q := q) (qi := qi) (b := b) (n := n + 1) (Or.inl (by omega)),
      braidCoeff_eq_zero (q := q) (qi := qi) (b := b + 1) (n := n + 1) (Or.inl (by omega))]
  rcases lt_or_ge c n with h | hc
  · simp [braidCoeff_eq_zero (q := q) (qi := qi) (n := n) (Or.inr h),
      braidCoeff_eq_zero (q := q) (qi := qi) (c := c) (n := n + 1) (Or.inr (by omega)),
      braidCoeff_eq_zero (q := q) (qi := qi) (c := c + 1) (n := n + 1) (Or.inr (by omega))]
  obtain ⟨b, rfl⟩ := Nat.exists_eq_add_of_le hb
  obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_le hc
  apply cancel_qint hu n
  have h1 := rBin_succ_succ (q := q) (qi := qi) (n + b) (n + c) n
  have h2 := rBin_succ (q := q) (qi := qi) (n + b) (n + c) n
  have h3 := qintOf_mul_add hq b c (n + 1)
  have hk : q ^ (b + c) * qi ^ (b + c) = 1 := by rw [← mul_pow, hq, one_pow]
  have hn : q ^ (n + 1) * qi ^ (n + 1) = 1 := by rw [← mul_pow, hq, one_pow]
  simp only [braidCoeff, Nat.add_sub_cancel_left, show n + b + 1 - (n + 1) = b by omega,
    show n + c + 1 - (n + 1) = c by omega, show n + b - (n + 1) = b - 1 by omega,
    show n + c - (n + 1) = c - 1 by omega] at h1 h2 ⊢
  rw [show n + b + 1 = b + (n + 1) by ring, show n + c + 1 = c + (n + 1) by ring] at h1 ⊢
  have h2' : q ^ ((a + (n + 1)) * (b - 1) + (c - 1) * (d + (n + 1))) *
        q ^ (1 + (a + (n + 1)) + (d + (n + 1))) * (qintOf q qi b * qintOf q qi c) =
      q * q ^ ((a + (n + 1)) * b + c * (d + (n + 1))) * (qintOf q qi b * qintOf q qi c) := by
    rcases b with _ | b
    · simp
    rcases c with _ | c
    · simp
    rw [← pow_add, ← pow_succ']
    congr 2
    simp only [Nat.add_sub_cancel]
    ring
  have e1 : q ^ ((a + n) * b + c * (d + n)) * q ^ (b + c) =
      q ^ ((a + (n + 1)) * b + c * (d + (n + 1))) := by rw [← pow_add]; congr 1; ring
  have e2 : q ^ ((a + 1 + n) * b + c * (d + 1 + n)) =
      q ^ ((a + (n + 1)) * b + c * (d + (n + 1))) := by congr 1; ring
  have e3 : q ^ (n + 1) * q ^ (b + c + (n + 1)) = q * q ^ (1 + (n + b) + (n + c)) := by
    rw [← pow_add, ← pow_succ']; congr 1; ring
  have e4 : q ^ (n + 1) * qi ^ (b + c + (n + 1)) = qi ^ (b + c) := by
    rw [pow_add]; linear_combination qi ^ (b + c) * hn
  have e5 : q ^ ((a + (n + 1)) * b + c * (d + (n + 1))) * qi ^ (b + c) =
      q ^ ((a + n) * b + c * (d + n)) := by
    rw [← e1]; linear_combination q ^ ((a + n) * b + c * (d + n)) * hk
  rw [e2]
  set Q := q ^ ((a + (n + 1)) * b + c * (d + (n + 1)))
  set r := rBin q qi (n + b) (n + c) n
  linear_combination q * Q * h1 - q ^ ((a + (n + 1)) * (b - 1) + (c - 1) * (d + (n + 1))) *
    q ^ (1 + (a + (n + 1)) + (d + (n + 1))) * h2 - q ^ n * (q - qi) * r * h2' +
    q ^ (n + 1) * Q * r * h3 + qintOf q qi (n + 1) * Q * r * (e3 - e4) - qintOf q qi (n + 1) * r * e5

/-- **The braiding commutes with the quantum determinant.** -/
theorem braid_det (hq : q * qi = 1) (hu : ∀ n, IsUnit (qintOf q qi (n + 1))) (a b c d : ℕ) :
    braid q qi (detOp hq (X R a b c d)) = detOp hq (braid q qi (X R a b c d)) := by
  set U : ℕ → V R := fun n => X R (b + 1 - n) (a + n) (d + n) (c + 1 - n) with hU
  have hT := sum_telescope U
    (fun n => q * braidCoeff q qi a (b + 1) (c + 1) d n -
      braidCoeff q qi a b c d n * q ^ (1 + (a + n) + (d + n)))
    (fun n => braidCoeff q qi a b c d n -
      q * q ^ (1 + b + c) * braidCoeff q qi (a + 1) b c (d + 1) n) (b + 1)
    (by simp only [braidCoeff, rBin_zero, Nat.sub_zero, Nat.add_zero, mul_one]
        rw [← pow_succ', ← pow_add, sub_eq_zero]; congr 1; ring)
    (by simp [braidCoeff_eq_zero (q := q) (qi := qi) (b := b) (n := b + 1) (Or.inl (by omega))])
    (fun n _ => det_coeff hq hu a b c d n)
  rw [detOp_X, map_sub, map_smul, braid_X _ _ _ _ (b + 1 + 1) (by omega),
    braid_X _ _ _ _ (b + 1 + 1) (by omega), braid_X _ _ _ _ (b + 1 + 1) (by omega), map_smul, map_sum]
  have h1 : ∀ n, detOp hq (braidCoeff q qi a b c d n • X R (b - n) (a + n) (d + n) (c - n)) =
      (braidCoeff q qi a b c d n * q ^ (1 + (a + n) + (d + n))) • U n -
        braidCoeff q qi a b c d n • U (n + 1) := by
    intro n
    rw [map_smul, detOp_X, smul_sub, smul_smul]
    rcases lt_or_ge b n with h | hb
    · simp [braidCoeff_eq_zero (q := q) (qi := qi) (n := n) (Or.inl h)]
    rcases lt_or_ge c n with h | hc
    · simp [braidCoeff_eq_zero (q := q) (qi := qi) (n := n) (Or.inr h)]
    simp only [hU, show b - n + 1 = b + 1 - n by omega, show c - n + 1 = c + 1 - n by omega,
      show b + 1 - (n + 1) = b - n by omega, show c + 1 - (n + 1) = c - n by omega, add_assoc]
  have h2 : ∀ n, X R (b - n) (a + 1 + n) (d + 1 + n) (c - n) = U (n + 1) := by
    intro n
    simp only [hU, show b + 1 - (n + 1) = b - n by omega, show c + 1 - (n + 1) = c - n by omega,
      show a + 1 + n = a + (n + 1) by ring, show d + 1 + n = d + (n + 1) by ring]
  simp only [h1, h2]
  rw [show a + 1 + c = a + c + 1 by ring, show a + (c + 1) = a + c + 1 by ring,
    pow_succ (-q), smul_comm (q ^ (1 + b + c)), ← smul_sub, mul_smul, ← sub_eq_zero, ← smul_sub]
  rw [show (-q) • (q ^ (1 + b + c) • ∑ n ∈ range (b + 1 + 1),
      braidCoeff q qi (a + 1) b c (d + 1) n • U (n + 1) -
      ∑ n ∈ range (b + 1 + 1), braidCoeff q qi a (b + 1) (c + 1) d n • U n) -
      ∑ n ∈ range (b + 1 + 1), ((braidCoeff q qi a b c d n * q ^ (1 + (a + n) + (d + n))) • U n -
        braidCoeff q qi a b c d n • U (n + 1)) = 0 from ?_, smul_zero]
  rw [← hT, smul_sum, ← sum_sub_distrib, smul_sum, ← sum_sub_distrib]
  exact sum_congr rfl fun n _ => by module

/-- The coefficient identity behind `braid_rowsF`. -/
lemma rowsF_coeff (hq : q * qi = 1) (hu : ∀ n, IsUnit (qintOf q qi (n + 1))) (a b c d n : ℕ) :
    qintOf q qi a * braidCoeff q qi (a - 1) b (c + 1) d (n + 1) -
        braidCoeff q qi a b c d (n + 1) *
          (qintOf q qi (a + (n + 1)) * qi ^ (b - (n + 1)) * q ^ (d + (n + 1))) +
      (qintOf q qi b * qi ^ a * q ^ c * braidCoeff q qi a (b - 1) c (d + 1) n -
        braidCoeff q qi a b c d n * qintOf q qi (b - n)) = 0 := by
  have hp := rBin_pred (q := q) (qi := qi) b c n
  rcases lt_or_ge c n with h | hc
  · simp [braidCoeff_eq_zero (q := q) (qi := qi) (n := n) (Or.inr h),
      braidCoeff_eq_zero (q := q) (qi := qi) (c := c) (n := n + 1) (Or.inr (by omega)),
      braidCoeff_eq_zero (q := q) (qi := qi) (c := c + 1) (n := n + 1) (Or.inr (by omega))]
  rcases lt_or_ge n b with hb | hb
  swap
  · have h0 : b - n = 0 := by omega
    rw [h0, qintOf_zero, zero_mul] at hp
    rw [braidCoeff_eq_zero (q := q) (qi := qi) (b := b) (n := n + 1) (Or.inl (by omega)),
      braidCoeff_eq_zero (q := q) (qi := qi) (b := b) (n := n + 1) (Or.inl (by omega)), h0,
      braidCoeff, qintOf_zero]
    linear_combination qi ^ a * q ^ c * q ^ ((a + n) * (b - 1 - n) + (c - n) * (d + 1 + n)) * hp
  obtain ⟨b, rfl⟩ := Nat.exists_eq_add_of_lt hb
  obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_le hc
  apply cancel_qint hu n
  have h1 := rBin_succ_right (q := q) (qi := qi) (n + b + 1) (n + c) n
  have h2 := rBin_succ (q := q) (qi := qi) (n + b + 1) (n + c) n
  have h3 := qintOf_exchange (q := q) (qi := qi) a c (n + 1)
  have hc' : q ^ c * qi ^ c = 1 := by rw [← mul_pow, hq, one_pow]
  have hb' : q ^ b * qi ^ b = 1 := by rw [← mul_pow, hq, one_pow]
  simp only [braidCoeff, Nat.add_sub_cancel_left, show n + b + 1 - (n + 1) = b by omega,
    show n + c + 1 - (n + 1) = c by omega, show n + b + 1 - n = b + 1 by omega,
    show n + c - (n + 1) = c - 1 by omega, show n + b + 1 - 1 - n = b by omega] at h1 h2 hp ⊢
  rw [show n + c + 1 = c + (n + 1) by ring] at h1 ⊢
  set r := rBin q qi (n + b + 1) (n + c) n
  set P := q ^ ((a + n) * b + c * (d + n)) with hP
  have e1 : qintOf q qi a * q ^ ((a - 1 + (n + 1)) * b + c * (d + (n + 1))) =
      qintOf q qi a * (P * q ^ c) := by
    rcases a with _ | a
    · simp
    rw [hP, ← pow_add]; congr 2; simp only [Nat.add_sub_cancel]; ring
  have e2 : q ^ ((a + (n + 1)) * b + (c - 1) * (d + (n + 1))) * qi ^ b * q ^ (d + (n + 1)) *
      qintOf q qi c = P * q ^ c * qintOf q qi c := by
    rcases c with _ | c
    · simp
    have : q ^ ((a + (n + 1)) * b + (c + 1 - 1) * (d + (n + 1))) * q ^ (d + (n + 1)) =
        P * q ^ (c + 1) * q ^ b := by
      rw [hP, ← pow_add, ← pow_add, ← pow_add]; congr 1; simp only [Nat.add_sub_cancel]; ring
    linear_combination qi ^ b * qintOf q qi (c + 1) * this +
      P * q ^ (c + 1) * qintOf q qi (c + 1) * hb'
  have e3 : q ^ ((a + n) * b + c * (d + 1 + n)) = P * q ^ c := by
    rw [hP, ← pow_add]; congr 1; ring
  have e4 : q ^ ((a + n) * (b + 1) + c * (d + n)) = P * (q ^ a * q ^ n) := by
    rw [hP, ← pow_add, ← pow_add]; congr 1; ring
  rw [e3, e4, show q ^ (n + c) = q ^ n * q ^ c from pow_add _ _ _]
  linear_combination
    q ^ ((a - 1 + (n + 1)) * b + c * (d + (n + 1))) * qintOf q qi a * h1 -
    q ^ ((a + (n + 1)) * b + (c - 1) * (d + (n + 1))) * qi ^ b * q ^ (d + (n + 1)) *
      qintOf q qi (a + (n + 1)) * h2 +
    q ^ n * (q - qi) * qintOf q qi (b + 1) * qintOf q qi (c + (n + 1)) * r * e1 -
    q ^ n * (q - qi) * qintOf q qi (b + 1) * qintOf q qi (a + (n + 1)) * r * e2 +
    qintOf q qi (n + 1) * qi ^ a * q ^ n * q ^ c * P * q ^ c * hp +
    q ^ n * P * q ^ c * qintOf q qi (b + 1) * r * h3 +
    qintOf q qi (n + 1) * P * q ^ n * q ^ a * qintOf q qi (b + 1) * r * hc'

/-- **The braiding commutes with the lowering operator of the columns.** -/
theorem braid_rowsF (hq : q * qi = 1) (hu : ∀ n, IsUnit (qintOf q qi (n + 1))) (a b c d : ℕ) :
    braid q qi ((rows hq).F (X R a b c d)) = (rows hq).F (braid q qi (X R a b c d)) := by
  have hq' : ∀ k : ℕ, q ^ k * qi ^ k = 1 := fun k => by rw [← mul_pow, hq, one_pow]
  set U : ℕ → V R := fun n => X R (b - n) (a + n - 1) (d + n) (c + 1 - n) with hU
  have hT := sum_telescope U
    (fun n => qintOf q qi a * braidCoeff q qi (a - 1) b (c + 1) d n -
      braidCoeff q qi a b c d n * (qintOf q qi (a + n) * qi ^ (b - n) * q ^ (d + n)))
    (fun n => qintOf q qi b * qi ^ a * q ^ c * braidCoeff q qi a (b - 1) c (d + 1) n -
      braidCoeff q qi a b c d n * qintOf q qi (b - n)) (b + 1)
    (by
      rcases a with _ | a
      · simp
      simp only [braidCoeff, rBin_zero, Nat.sub_zero, Nat.add_zero, mul_one, Nat.add_sub_cancel]
      have : q ^ ((a + 1) * b + c * d) * q ^ d = q ^ (a * b + (c + 1) * d) * q ^ b := by
        rw [← pow_add, ← pow_add]; congr 1; ring
      linear_combination -(qintOf q qi (a + 1) * qi ^ b) * this -
        qintOf q qi (a + 1) * q ^ (a * b + (c + 1) * d) * hq' b)
    (by simp [braidCoeff_eq_zero (q := q) (qi := qi) (b := b) (n := b + 1) (Or.inl (by omega)),
      braidCoeff_eq_zero (q := q) (qi := qi) (b := b - 1) (n := b + 1) (Or.inl (by omega))])
    (fun n _ => rowsF_coeff hq hu a b c d n)
  rw [rowsF_X, map_add, map_smul, map_smul, braid_X _ _ _ _ (b + 1 + 1) (by omega),
    braid_X _ _ _ _ (b + 1 + 1) (by omega), braid_X _ _ _ _ (b + 1 + 1) (by omega), map_smul, map_sum]
  have h1 : ∀ n, (rows hq).F (braidCoeff q qi a b c d n • X R (b - n) (a + n) (d + n) (c - n)) =
      (braidCoeff q qi a b c d n * qintOf q qi (b - n)) • U (n + 1) +
      (braidCoeff q qi a b c d n * (qintOf q qi (a + n) * qi ^ (b - n) * q ^ (d + n))) • U n := by
    intro n
    rw [map_smul, rowsF_X, smul_add, smul_smul, smul_smul]
    rcases lt_or_ge c n with h | hc
    · simp [braidCoeff_eq_zero (q := q) (qi := qi) (n := n) (Or.inr h)]
    simp only [hU, show c - n + 1 = c + 1 - n by omega, show b - (n + 1) = b - n - 1 by omega,
      show c + 1 - (n + 1) = c - n by omega, show a + (n + 1) - 1 = a + n by omega, add_assoc]
  have h2 : ∀ n, X R (b - 1 - n) (a + n) (d + 1 + n) (c - n) = U (n + 1) := by
    intro n
    simp only [hU, show b - (n + 1) = b - 1 - n by omega, show c + 1 - (n + 1) = c - n by omega,
      show a + (n + 1) - 1 = a + n by omega, show d + 1 + n = d + (n + 1) by ring]
  have h3 : ∀ n, qintOf q qi a • X R (b - n) (a - 1 + n) (d + n) (c + 1 - n) =
      qintOf q qi a • U n := by
    intro n
    rcases a with _ | a
    · simp
    simp only [hU, show a + 1 + n - 1 = a + 1 - 1 + n by omega]
  have h4 : qintOf q qi a • ((-q) ^ (a - 1 + (c + 1)) • ∑ n ∈ range (b + 1 + 1),
      braidCoeff q qi (a - 1) b (c + 1) d n • X R (b - n) (a - 1 + n) (d + n) (c + 1 - n)) =
      (-q) ^ (a + c) • ∑ n ∈ range (b + 1 + 1),
        (qintOf q qi a * braidCoeff q qi (a - 1) b (c + 1) d n) • U n := by
    rcases a with _ | a
    · simp
    rw [show a + 1 - 1 + (c + 1) = a + 1 + c by omega, smul_comm, smul_sum]
    congr 1
    refine sum_congr rfl fun n _ => ?_
    rw [smul_comm, h3, smul_smul, mul_comm]
  simp only [h1, h2]
  rw [h4, smul_comm (qintOf q qi b * qi ^ a * q ^ c), ← smul_add, ← sub_eq_zero, ← smul_sub]
  rw [show ∑ n ∈ range (b + 1 + 1),
        (qintOf q qi a * braidCoeff q qi (a - 1) b (c + 1) d n) • U n +
      (qintOf q qi b * qi ^ a * q ^ c) • ∑ n ∈ range (b + 1 + 1),
        braidCoeff q qi a (b - 1) c (d + 1) n • U (n + 1) -
      ∑ n ∈ range (b + 1 + 1), ((braidCoeff q qi a b c d n * qintOf q qi (b - n)) • U (n + 1) +
        (braidCoeff q qi a b c d n * (qintOf q qi (a + n) * qi ^ (b - n) * q ^ (d + n))) • U n) = 0
      from ?_, smul_zero]
  rw [← hT, smul_sum, ← sum_add_distrib, ← sum_sub_distrib]
  exact sum_congr rfl fun n _ => by module

/-! ### The theorem -/

/-- The braiding on one column. -/
lemma braid_column (a b : ℕ) :
    braid q qi (X R a b 0 0) = ((-q) ^ a * q ^ (a * b)) • X R b a 0 0 := by
  rw [braid_X a b 0 0 (b + 1) (Nat.lt_succ_self b), sum_range_succ', sum_eq_zero, zero_add]
  · simp [braidCoeff, smul_smul]
  · intro n _
    rw [braidCoeff_eq_zero (Or.inr (Nat.succ_pos n)), zero_smul]

/-- **Toledano Laredo's Theorem 6.5 for two rows and two columns.** On `x₁₁^a x₂₁^b x₁₂^c x₂₂^d`,
the quantum Weyl element of the action on the rows is the braiding of the two rows by the
`R`-matrix of the action on the columns, times `(−q)^{a+c}`. -/
theorem weylOp_eq_braid (hq : q * qi = 1) (hu : ∀ n, IsUnit (qintOf q qi (n + 1))) (N : ℕ) :
    ∀ m a b c d : ℕ, c + d = m → a + b + c + d < N →
      weylOp (cols hq) N ((a : ℤ) - b + c - d) (X R a b c d) = braid q qi (X R a b c d) := by
  have hD : ∀ n v, weylOp (cols hq) N n (detOp hq v) = detOp hq (weylOp (cols hq) N n v) :=
    fun n v => (LinearMap.congr_fun
      (commute_weylOp _ (detOp_comm hq).1 (detOp_comm hq).2 N n).eq v).symm
  have hF : ∀ n v, weylOp (cols hq) N n ((rows hq).F v) = (rows hq).F (weylOp (cols hq) N n v) :=
    fun n v => (LinearMap.congr_fun
      (commute_weylOp _ (rowsF_comm hq).1 (rowsF_comm hq).2 N n).eq v).symm
  have hk : ∀ k : ℕ, q ^ k * qi ^ k = 1 := fun k => by rw [← mul_pow, hq, one_pow]
  have hun : ∀ k : ℕ, IsUnit (q ^ k) := fun k => IsUnit.of_mul_eq_one (a := _) _ (hk k)
  intro m
  induction m with
  | zero =>
    intro a b c d hcd hN
    obtain ⟨rfl, rfl⟩ : c = 0 ∧ d = 0 := by omega
    rw [show (a : ℤ) - b + (0 : ℕ) - (0 : ℕ) = a - b by simp, weylOp_column hq hu a b N (by omega),
      braid_column]
  | succ m ih =>
    have hs : ∀ {r : R} {v : V R} {n : ℤ}, IsUnit r →
        weylOp (cols hq) N n (r • v) = braid q qi (r • v) →
          weylOp (cols hq) N n v = braid q qi v := by
      intro r v n hr h
      rw [map_smul, map_smul] at h
      exact hr.smul_left_cancel.1 h
    -- `F` applied to a monomial with one factor of the second column fewer
    have hFX : ∀ a b c d, c + d = m → a + b + c + d < N →
        weylOp (cols hq) N ((a : ℤ) - b + c - d) ((rows hq).F (X R a b c d)) =
          braid q qi ((rows hq).F (X R a b c d)) := fun a b c d hcd hN => by
      rw [hF, ih a b c d hcd hN, braid_rowsF hq hu]
    have key : ∀ a b c d, c + d = m → a + b + c + d + 2 < N →
        weylOp (cols hq) N ((a : ℤ) - b + c - d) (X R a (b + 1) (c + 1) d) =
          braid q qi (X R a (b + 1) (c + 1) d) ∧
        weylOp (cols hq) N ((a : ℤ) - b + c - d) (X R (a + 1) b c (d + 1)) =
          braid q qi (X R (a + 1) b c (d + 1)) := by
      intro a b c d hcd hN
      have h1 := hD ((a : ℤ) - b + c - d) (X R a b c d)
      rw [ih a b c d hcd (by omega), ← braid_det hq hu, detOp_X, map_sub, map_sub, map_smul,
        map_smul] at h1
      have h2 := hFX (a + 1) (b + 1) c d hcd (by omega)
      rw [show ((a + 1 : ℕ) : ℤ) - (b + 1 : ℕ) + c - d = (a : ℤ) - b + c - d by push_cast; ring,
        rowsF_X, map_add, map_add, map_smul, map_smul, map_smul, map_smul, Nat.add_sub_cancel,
        Nat.add_sub_cancel] at h2
      set S := weylOp (cols hq) N ((a : ℤ) - b + c - d)
      set u := X R a (b + 1) (c + 1) d
      set w := X R (a + 1) b c (d + 1)
      have h3 : S u - braid q qi u = q ^ (1 + b + c) • (S w - braid q qi w) := by
        rw [sub_eq_sub_iff_add_eq_add] at h1
        rw [smul_sub, sub_eq_sub_iff_add_eq_add, h1, add_comm]
      have h4 : (q ^ c * qintOf q qi (a + b + 1 + 1)) • (S w - braid q qi w) = 0 := by
        have e : q ^ c * qintOf q qi (a + b + 1 + 1) = qintOf q qi (a + 1) * q ^ (1 + b + c) +
            qintOf q qi (b + 1) * qi ^ (a + 1) * q ^ c := by
          rw [show a + b + 1 + 1 = a + 1 + (b + 1) by ring, qintOf_add (a + 1) (b + 1)]; ring
        rw [e, add_smul, mul_smul (qintOf q qi (a + 1)), ← h3]
        rw [smul_sub, smul_sub, sub_add_sub_comm, h2, sub_self]
      have h5 : S w - braid q qi w = 0 :=
        (((hun c).mul (hu (a + b + 1))).smul_eq_zero).1 h4
      rw [h5, smul_zero] at h3
      exact ⟨sub_eq_zero.1 h3, sub_eq_zero.1 h5⟩
    intro a b c d hcd hN
    rcases c with _ | c
    · obtain ⟨d, rfl⟩ : ∃ e, d = e + 1 := ⟨m, by omega⟩
      rcases a with _ | a
      · have h := hFX 0 (b + 1) 0 d (by omega) (by omega)
        rw [rowsF_X, qintOf_zero, zero_smul, zero_add, pow_zero, pow_zero, mul_one, mul_one,
          Nat.add_sub_cancel] at h
        rw [show ((0 : ℕ) : ℤ) - b + (0 : ℕ) - (d + 1 : ℕ) =
          ((0 : ℕ) : ℤ) - (b + 1 : ℕ) + (0 : ℕ) - d by push_cast; ring]
        exact hs (hu b) h
      · rw [show ((a + 1 : ℕ) : ℤ) - b + (0 : ℕ) - (d + 1 : ℕ) =
          (a : ℤ) - b + (0 : ℕ) - d by push_cast; ring]
        exact (key a b 0 d (by omega) (by omega)).2
    · rcases b with _ | b
      · have h := hFX (a + 1) 0 c d (by omega) (by omega)
        rw [rowsF_X, qintOf_zero, zero_mul, zero_mul, zero_smul, add_zero, Nat.add_sub_cancel] at h
        rw [show (a : ℤ) - (0 : ℕ) + (c + 1 : ℕ) - d =
          ((a + 1 : ℕ) : ℤ) - (0 : ℕ) + c - d by push_cast; ring]
        exact hs (hu a) h
      · rw [show (a : ℤ) - (b + 1 : ℕ) + (c + 1 : ℕ) - d = (a : ℤ) - b + c - d by push_cast; ring]
        exact (key a b c d (by omega) (by omega)).1

/-! ### The braiding is the `R`-matrix of the columns -/

/-- Exchange of the two rows. -/
noncomputable def flipRows (R : Type*) [CommRing R] : Module.End R (V R) :=
  TensorProduct.map (TensorProduct.comm R _ _).toLinearMap (TensorProduct.comm R _ _).toLinearMap

lemma flipRows_X (a b c d : ℕ) : flipRows R (X R a b c d) = X R b a d c := rfl

/-- The Cartan factor `q^{ab + cd}`: the pairing of the weights of the two rows. -/
noncomputable def cartanRows (q : R) : Module.End R (V R) :=
  (monomialBasis R).constr R fun p =>
    q ^ (p.1.1 * p.1.2 + p.2.1 * p.2.2) • X R p.1.1 p.1.2 p.2.1 p.2.2

lemma cartanRows_X (a b c d : ℕ) :
    cartanRows q (X R a b c d) = q ^ (a * b + c * d) • X R a b c d := by
  rw [← monomialBasis_apply, cartanRows, Module.Basis.constr_basis, ← monomialBasis_apply]

lemma mono_x_pow (hq : q * qi = 1) (n m : ℕ) :
    ((Alg.Osc.monomials hq).x ^ n) (Finsupp.single m 1) = Finsupp.single (m + n) 1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow_succ', Module.End.mul_apply, ih, mono_x]; rfl

lemma mono_d_pow (hq : q * qi = 1) (n m : ℕ) : ((Alg.Osc.monomials hq).d ^ n) (Finsupp.single m 1) =
    qfall q qi m n • Finsupp.single (m - n) 1 := by
  induction n with
  | zero => simp [qfall]
  | succ n ih =>
    rw [pow_succ', Module.End.mul_apply, ih, map_smul, mono_d, smul_smul, qfall_succ]; rfl

/-- `c_n [b]⋯[b−n+1] [c]⋯[c−n+1] = r(b, c, n)`. -/
lemma rcoefOf_mul_qfall {s si : R} (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1))) (b c n : ℕ) :
    rcoefOf s si n * (qfall (s ^ 2) (si ^ 2) b n * qfall (s ^ 2) (si ^ 2) c n) =
      rBin (s ^ 2) (si ^ 2) b c n := by
  have h2 : n * (n - 1) = 2 * n.choose 2 := by
    rw [Nat.choose_two_right, Nat.mul_div_cancel' (Nat.even_mul_pred_self n).two_dvd]
  have h1 := Ring.inverse_mul_cancel _ (isUnit_qfactOf hu n)
  rw [rcoefOf, rBin, qfall_eq c n, h2, pow_mul]
  linear_combination (s ^ 2) ^ n.choose 2 * (s ^ 2 - si ^ 2) ^ n * qfall (s ^ 2) (si ^ 2) b n *
    qbin (s ^ 2) (si ^ 2) c n * h1

lemma map_rSum {A B C : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B] [Ring C] [Algebra R C]
    (g : A ⊗[R] B →ₐ[R] C) (s si : R) (E : A) (F : B) (M : ℕ) : g (Alg.rSum s si E F M) =
      ∑ n ∈ range (M + 1), rcoefOf s si n • g ((E ^ n) ⊗ₜ (F ^ n)) := by
  rw [Alg.rSum, map_sum]
  exact sum_congr rfl fun n _ => map_smul g _ _

/-- The `n`-th term of the quasi-`R`-matrix on a monomial. -/
lemma act_term (hq : q * qi = 1) (n a b c d : ℕ) :
    act R (Alg.Osc.swapMid R _ _ _ _
      ((((Alg.Osc.monomials hq).rep (Alg.Osc.monomials hq) hq).E ^ n) ⊗ₜ
        (((Alg.Osc.monomials hq).rep (Alg.Osc.monomials hq) hq).F ^ n))) (X R a b c d) =
      (qfall q qi b n * qfall q qi c n) • X R (a + n) (b - n) (c - n) (d + n) := by
  have hE : ((Alg.Osc.monomials hq).rep (Alg.Osc.monomials hq) hq).E ^ n =
    ((Alg.Osc.monomials hq).x ^ n) ⊗ₜ ((Alg.Osc.monomials hq).d ^ n) :=
      Algebra.TensorProduct.tmul_pow _ _ _
  have hF : ((Alg.Osc.monomials hq).rep (Alg.Osc.monomials hq) hq).F ^ n =
    ((Alg.Osc.monomials hq).d ^ n) ⊗ₜ ((Alg.Osc.monomials hq).x ^ n) :=
      Algebra.TensorProduct.tmul_pow _ _ _
  rw [hE, hF, Alg.Osc.swapMid_tmul, act_X, mono_x_pow, mono_x_pow, mono_d_pow, mono_d_pow]
  simp only [TensorProduct.tmul_smul, ← TensorProduct.smul_tmul', smul_smul, X,
    mul_comm (qfall q qi c n)]

/-- **The braiding is the `R`-matrix of the columns**: `flip ∘ q^{ab+cd} ∘ Σ_n c_n Eⁿ ⊗ Fⁿ`, with
`E` acting on the first row and `F` on the second. -/
theorem braid_eq_rSum {s si : R} (hsi : s ^ 2 * si ^ 2 = 1)
    (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1))) (a b c d M : ℕ) (hM : b ≤ M) :
    braid (s ^ 2) (si ^ 2) (X R a b c d) = (-s ^ 2) ^ (a + c) • flipRows R (cartanRows (s ^ 2)
      (act R (Alg.Osc.swapMid R _ _ _ _
        (Alg.rSum s si ((Alg.Osc.monomials hsi).rep (Alg.Osc.monomials hsi) hsi).E
          ((Alg.Osc.monomials hsi).rep (Alg.Osc.monomials hsi) hsi).F M)) (X R a b c d))) := by
  have h := map_rSum ((act R).comp (Alg.Osc.swapMid R _ _ _ _)) s si
    ((Alg.Osc.monomials hsi).rep (Alg.Osc.monomials hsi) hsi).E
    ((Alg.Osc.monomials hsi).rep (Alg.Osc.monomials hsi) hsi).F M
  simp only [AlgHom.comp_apply] at h
  rw [braid_X _ _ _ _ (M + 1) (by omega), h, LinearMap.sum_apply, map_sum, map_sum]
  congr 1
  refine sum_congr rfl fun n _ => ?_
  rw [LinearMap.smul_apply, act_term, smul_smul, rcoefOf_mul_qfall hu, map_smul, map_smul,
    cartanRows_X, map_smul, flipRows_X, smul_smul, braidCoeff, mul_comm]

/-- **Toledano Laredo's Theorem 6.5, two rows and two columns, with the `R`-matrix written out.** -/
theorem weylOp_eq_rMatrix {s si : R} (hsi : s ^ 2 * si ^ 2 = 1)
    (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1))) (N a b c d : ℕ) (hN : a + b + c + d < N) :
    weylOp (cols hsi) N ((a : ℤ) - b + c - d) (X R a b c d) =
      (-s ^ 2) ^ (a + c) • flipRows R (cartanRows (s ^ 2)
      (act R (Alg.Osc.swapMid R _ _ _ _
        (Alg.rSum s si ((Alg.Osc.monomials hsi).rep (Alg.Osc.monomials hsi) hsi).E
          ((Alg.Osc.monomials hsi).rep (Alg.Osc.monomials hsi) hsi).F N)) (X R a b c d))) := by
  rw [weylOp_eq_braid hsi hu N _ a b c d rfl hN, braid_eq_rSum hsi hu a b c d N (by omega)]

end QOU.Mass.QuantumSl2
