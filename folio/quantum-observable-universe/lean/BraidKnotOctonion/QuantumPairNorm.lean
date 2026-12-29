import BraidKnotOctonion.QuantumPairForm
import BraidKnotOctonion.QuantumVandermonde
import BraidKnotOctonion.QuantumMatrixHighestWeight

/-!
# The norm of the highest weight vectors

`pairForm_highVec`: with `A = μ₁ - i` and `B = μ₂ - i`,

`⟨v_i, v_i⟩ = q^e ([i]!)² [A]! [B]! [A + B + i + 1 choose i]`.

The sum over the monomials of `v_i` is the quantum Vandermonde sum.

-- Ref: [toledano-laredo2000] Lemma 6.1
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2 Finset

universe u

variable {R : Type u} [CommRing R] {q qi : R} {n : ℕ}

theorem choose_two_add (m k : ℕ) : (m + k).choose 2 = m.choose 2 + k.choose 2 + m * k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [← add_assoc, Nat.choose_succ_succ' (m + k) 1, Nat.choose_succ_succ' k 1,
      Nat.choose_one_right, Nat.choose_one_right, ih]
    ring

theorem nrm₁_eq (m : ℕ) : nrm₁ q qi m = qfac q qi m * q ^ m.choose 2 := by
  induction m with
  | zero => simp [nrm₁]
  | succ m ih =>
    rw [nrm₁, prod_range_succ, ← nrm₁, ih, qfac_succ, choose_two_add m 1, Nat.choose_eq_zero_of_lt
      (by omega : 1 < 2), add_zero, mul_one, pow_add]
    ring

theorem nrm_twoExp (hn : 1 ≤ n) (x y : ℕ) :
    nrm q qi (twoExp n x y) = nrm₁ q qi x * nrm₁ q qi y := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  rw [nrm, Fin.prod_univ_succ, Fin.prod_univ_succ]
  simp [twoExp, nrm₁]

/-- `[i choose a] [a]! [i-a]! = [i]!`. -/
theorem qbinomOf_mul (b : ℕ) : ∀ a,
    qbinomOf q qi (b + a) a * (qfac q qi a * qfac q qi b) = qfac q qi (b + a) := by
  intro a
  induction a generalizing b with
  | zero => simp [qbinomOf_zero]
  | succ a ih =>
    have h1 := qbinomOf_succ (q := q) (qi := qi) (show a ≤ b + 1 + a by omega)
    have h2 := ih (b + 1)
    rw [show b + 1 + a - a = b + 1 by omega] at h1
    rw [show b + (a + 1) = b + 1 + a by ring, qfac_succ]
    rw [qfac_succ q qi b] at h2
    linear_combination qfac q qi a * qfac q qi b * h1 + h2

theorem isUnit_qfac (hu : ∀ r, IsUnit (qintOf q qi (r + 1))) (m : ℕ) : IsUnit (qfac q qi m) := by
  induction m with
  | zero => simp
  | succ m ih => rw [qfac_succ]; exact ih.mul (hu m)

theorem isUnit_nrm₁ (hq : q * qi = 1) (hu : ∀ r, IsUnit (qintOf q qi (r + 1))) (m : ℕ) :
    IsUnit (nrm₁ q qi m) := by
  rw [nrm₁_eq]
  exact (isUnit_qfac hu m).mul ((IsUnit.of_mul_eq_one (a := _) _ hq).pow _)

theorem isUnit_nrm (hq : q * qi = 1) (hu : ∀ r, IsUnit (qintOf q qi (r + 1)))
    (a : Fin (n + 1) → ℕ) : IsUnit (nrm q qi a) :=
  IsUnit.prod_univ_iff.2 fun _ => isUnit_nrm₁ hq hu _

theorem pairForm_pairMon (hn : 1 ≤ n) (μ₁ μ₂ i a b : ℕ) :
    pairForm q qi n (pairMon R n μ₁ μ₂ i a) (pairMon R n μ₁ μ₂ i b) =
      if a = b then nrm₁ q qi (μ₁ - i + a) * nrm₁ q qi (i - a) *
        (nrm₁ q qi (μ₂ - a) * nrm₁ q qi a) else 0 := by
  rw [pairMon, pairMon, pairForm_rowMon]
  by_cases h : a = b
  · subst h; rw [if_pos rfl, if_pos rfl, if_pos rfl, nrm_twoExp hn, nrm_twoExp hn]
  · rw [if_neg h, if_neg (fun e : twoExp n (μ₂ - a) a = twoExp n (μ₂ - b) b => h (by
      simpa [twoExp] using congrFun e ⟨1, by omega⟩)), mul_zero]

/-- **The norm of `v_i`.** -/
theorem pairForm_highVec (hq : q * qi = 1) (hn : 1 ≤ n)
    (A B i : ℕ) :
    pairForm q qi n (highVec q qi n (A + i) (B + i) i) (highVec q qi n (A + i) (B + i) i) =
      q ^ (A.choose 2 + i.choose 2 + (B + i).choose 2 + i * (A + 1)) *
        (qfac q qi i ^ 2 * (qfac q qi A * qfac q qi B)) * hbin q qi (A + 1 + (B + 1)) i := by
  have h1 : pairForm q qi n (highVec q qi n (A + i) (B + i) i) (highVec q qi n (A + i) (B + i) i) =
      ∑ a ∈ range (i + 1), highCoeff q qi (B + i) i a ^ 2 *
        (nrm₁ q qi (A + a) * nrm₁ q qi (i - a) * (nrm₁ q qi (B + i - a) * nrm₁ q qi a)) := by
    rw [highVec]
    simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul,
      pairForm_pairMon hn, mul_ite, mul_zero, Nat.add_sub_cancel]
    refine sum_congr rfl fun a ha => ?_
    rw [sum_ite_eq' _ a, if_pos ha]
    ring
  have h2 : ∀ x y z w : R, x * y * z * w = x * z * (y * w) := fun x y z w => by ring
  rw [h1, pow_add _ _ (i * (A + 1)), h2, ← hbin_vandermonde hq, mul_sum,
    Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  refine sum_congr rfl fun a ha => ?_
  obtain ⟨b, rfl⟩ := Nat.exists_eq_add_of_le' (Nat.lt_succ_iff.1 (mem_range.1 ha))
  have e1 := qbinomOf_mul (q := q) (qi := qi) b a
  have e2 := hbin_mul (q := q) (qi := qi) A a
  have e3 := hbin_mul (q := q) (qi := qi) B b
  have e4 : q ^ (a * (B + b + 1)) * q ^ (a * (B + b + 1)) *
      (q ^ (A + a).choose 2 * q ^ b.choose 2 * (q ^ (B + b).choose 2 * q ^ a.choose 2)) =
      q ^ (A.choose 2 + (b + a).choose 2 + (B + (b + a)).choose 2) *
        q ^ (a * (A + 1 + (B + 1))) := by
    simp only [← pow_add]
    congr 1
    rw [← add_assoc B b a, choose_two_add A a, choose_two_add b a, choose_two_add (B + b) a]
    ring
  have e5 : ((-1 : R) ^ a) * (-1) ^ a = 1 := by rw [← mul_pow]; simp
  simp only [highCoeff, nrm₁_eq, show B + (b + a) - a = B + b by omega, show b + a - a = b by omega]
  rw [← e2, ← e3]
  have e6 : qfac q qi (b + a) ^ 2 =
      qbinomOf q qi (b + a) a ^ 2 * (qfac q qi a * qfac q qi b) ^ 2 := by
    rw [← e1]; ring
  rw [e6]
  linear_combination qbinomOf q qi (b + a) a ^ 2 * (qfac q qi a * qfac q qi b) ^ 2 *
    (qfac q qi A * qfac q qi B) * hbin q qi (A + 1) a * hbin q qi (B + 1) b * e4 +
    q ^ (a * (B + b + 1)) * q ^ (a * (B + b + 1)) *
      (q ^ (A + a).choose 2 * q ^ b.choose 2 * (q ^ (B + b).choose 2 * q ^ a.choose 2)) *
    qbinomOf q qi (b + a) a ^ 2 * (qfac q qi a * qfac q qi b) ^ 2 *
    (qfac q qi A * qfac q qi B) * hbin q qi (A + 1) a * hbin q qi (B + 1) b * e5

/-- The norm of `v_i` is a unit when the quantum integers are units. -/
theorem isUnit_pairForm_highVec (hq : q * qi = 1) (hu : ∀ r, IsUnit (qintOf q qi (r + 1)))
    (hn : 1 ≤ n) {μ₁ μ₂ i : ℕ} (h1 : i ≤ μ₁) (h2 : i ≤ μ₂) :
    IsUnit (pairForm q qi n (highVec q qi n μ₁ μ₂ i) (highVec q qi n μ₁ μ₂ i)) := by
  obtain ⟨A, rfl⟩ := Nat.exists_eq_add_of_le' h1
  obtain ⟨B, rfl⟩ := Nat.exists_eq_add_of_le' h2
  have h := isUnit_qfac hu
  rw [pairForm_highVec hq hn]
  refine (((IsUnit.of_mul_eq_one (a := _) _ hq).pow _).mul (((h i).pow 2).mul ((h A).mul (h B)))).mul ?_
  have h3 := hbin_mul (q := q) (qi := qi) (A + 1 + B) i
  exact isUnit_of_mul_isUnit_left (h3 ▸ h _)

end QOU.Mass.QuantumSl2.Alg
