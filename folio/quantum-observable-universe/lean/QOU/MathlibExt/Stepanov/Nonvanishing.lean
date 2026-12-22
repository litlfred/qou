import Mathlib.Algebra.Polynomial.Degree.Lemmas
import Mathlib.Algebra.Polynomial.RingDivision
import Mathlib.Tactic

/-!
# Stepanov's method: the auxiliary polynomial is not zero

For `r t j` of degree `< K`, the polynomial
`∑ t, (∑ j, r t j * X ^ (j * q)) * g ^ (t * c)` vanishes only when every `r t j` does,
provided `q = d * c + 1`, `K + m ≤ c` and `deg g = m` is prime to `d`.
The summands with nonzero coefficient block have pairwise distinct degrees.
-/

set_option autoImplicit false

open Polynomial

namespace Polynomial.Stepanov

variable {F : Type*} [CommRing F]

theorem coeff_block {q K J : ℕ} (hq : 0 < q) (hKq : K ≤ q) (r : Fin J → F[X])
    (hr : ∀ j, (r j).degree < K) (n : ℕ) : (∑ j, r j * X ^ ((j : ℕ) * q)).coeff n
      = ∑ j : Fin J, if (j : ℕ) = n / q then (r j).coeff (n % q) else 0 := by
  rw [finset_sum_coeff]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [coeff_mul_X_pow']
  have hdm := Nat.div_add_mod n q
  have hml := Nat.mod_lt n hq
  generalize n / q = a at hdm ⊢
  generalize n % q = b at hdm hml ⊢
  obtain ⟨j, hj⟩ := j
  simp only
  split_ifs with h1 h2 h2
  · subst h2
    congr 1
    rw [mul_comm] at h1 ⊢
    omega
  · refine coeff_eq_zero_of_degree_lt ((hr _).trans_le ?_)
    have hlt : j < a := by
      by_contra hc
      have : (a + 1) * q ≤ j * q := Nat.mul_le_mul_right q (by omega)
      nlinarith
    have : (j + 1) * q ≤ a * q := Nat.mul_le_mul_right q hlt
    exact_mod_cast (show K ≤ n - j * q by nlinarith [Nat.sub_add_cancel h1])
  · exfalso; apply h1; subst h2; nlinarith
  · rfl

theorem eq_zero_of_block_eq_zero {q K J : ℕ} (hq : 0 < q) (hKq : K ≤ q) (r : Fin J → F[X])
    (hr : ∀ j, (r j).degree < K) (h : ∑ j, r j * X ^ ((j : ℕ) * q) = 0) (j : Fin J) :
    r j = 0 := by
  ext i
  rw [coeff_zero]
  rcases lt_or_ge i q with hi | hi
  · have := congrArg (fun p => p.coeff ((j : ℕ) * q + i)) h
    simp only [coeff_zero] at this
    rw [coeff_block hq hKq r hr] at this
    have e1 : ((j : ℕ) * q + i) / q = j := by
      rw [add_comm, Nat.add_mul_div_right _ _ hq, Nat.div_eq_of_lt hi, zero_add]
    have e2 : ((j : ℕ) * q + i) % q = i := by
      rw [add_comm, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hi]
    rw [e1, e2, Finset.sum_eq_single j (fun b _ hb => if_neg (fun h => hb (Fin.ext h)))
      (by simp)] at this
    simpa using this
  · exact coeff_eq_zero_of_degree_lt ((hr j).trans_le (by exact_mod_cast hKq.trans hi))

theorem natDegree_mod_lt {q K J : ℕ} (hq : 0 < q) (hKq : K ≤ q) (r : Fin J → F[X])
    (hr : ∀ j, (r j).degree < K) (h : ∑ j, r j * X ^ ((j : ℕ) * q) ≠ 0) :
    (∑ j, r j * X ^ ((j : ℕ) * q)).natDegree % q < K := by
  have hc := mt leadingCoeff_eq_zero.1 h
  rw [leadingCoeff, coeff_block hq hKq r hr] at hc
  obtain ⟨j, -, hj⟩ := Finset.exists_ne_zero_of_sum_ne_zero hc
  split_ifs at hj with h1
  · by_contra hK
    exact hj (coeff_eq_zero_of_degree_lt ((hr j).trans_le (by exact_mod_cast not_lt.1 hK)))
  · exact absurd rfl hj

variable [IsDomain F]

/-- Two summands with nonzero blocks have different degrees. -/
theorem natDegree_ne {q c d m K : ℕ} (hqc : q = d * c + 1) (hK : K + m ≤ c)
    (hcop : Nat.Coprime m d) {D₁ D₂ t t' : ℕ} (htt : t < t') (ht' : t' < d)
    (h₁ : D₁ % q < K) (h₂ : D₂ % q < K) : D₁ + t * c * m ≠ D₂ + t' * c * m := by
  intro heq
  have hq : 0 < q := by omega
  obtain ⟨s, rfl⟩ : ∃ s, t' = t + s := ⟨t' - t, by omega⟩
  have hs0 : 0 < s := by omega
  have hsd : s < d := by omega
  have hb : s * m % d ≠ 0 := by
    intro h0
    have h1 : d ∣ m * s := by rw [mul_comm]; exact Nat.dvd_of_mod_eq_zero h0
    have h2 : d ∣ s := (Nat.Coprime.dvd_of_dvd_mul_left hcop.symm h1)
    exact absurd (Nat.le_of_dvd hs0 h2) (by omega)
  have hb' : s * m % d < d := Nat.mod_lt _ (by omega)
  have hA := Nat.div_add_mod (s * m) d
  have hAm : s * m / d < m ∨ m = 0 := by
    rcases Nat.eq_zero_or_pos m with hm | hm
    · exact Or.inr hm
    · left
      rw [Nat.div_lt_iff_lt_mul (by omega)]
      nlinarith
  have hm0 : m ≠ 0 := by
    rintro rfl
    simp [Nat.coprime_zero_left] at hcop
    omega
  replace hAm := hAm.resolve_right hm0
  have e1 := Nat.div_add_mod D₁ q
  have e2 := Nat.div_add_mod D₂ q
  generalize s * m / d = A at hA hAm
  generalize s * m % d = b at hA hb hb'
  generalize D₁ / q = a₁ at e1
  generalize D₂ / q = a₂ at e2
  generalize D₁ % q = k₁ at e1 h₁
  generalize D₂ % q = k₂ at e2 h₂
  -- `q * (a₁ - a₂ - A) = k₂ - k₁ - A + b * c`
  have key : (q : ℤ) * (a₁ - a₂ - A) = k₂ - k₁ - A + b * c := by
    have : (D₁ : ℤ) + t * c * m = D₂ + (t + s) * c * m := by exact_mod_cast heq
    have hA' : ((s * m : ℕ) : ℤ) = d * A + b := by exact_mod_cast hA.symm
    push_cast at hA'
    rw [← e1, ← e2] at this
    subst hqc
    push_cast at this ⊢
    linear_combination this + c * hA'
  have hb1 : 1 ≤ b := Nat.pos_of_ne_zero hb
  rcases le_or_gt (a₁ - a₂ - A : ℤ) 0 with hx | hx
  · have : (q : ℤ) * (a₁ - a₂ - A) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) hx
    have : (c : ℤ) ≤ b * c := by exact_mod_cast Nat.le_mul_of_pos_left c hb1
    omega
  · have : (q : ℤ) ≤ q * (a₁ - a₂ - A) := le_mul_of_one_le_right (by positivity) hx
    have : (b : ℤ) * c ≤ (d - 1) * c := by
      have : (b : ℤ) ≤ d - 1 := by omega
      exact mul_le_mul_of_nonneg_right this (by positivity)
    subst hqc
    push_cast at *
    nlinarith

/-- **Stepanov's nonvanishing lemma.** -/
theorem eq_zero_of_sum_eq_zero [DecidableEq F] {q c d m K J : ℕ} (hqc : q = d * c + 1)
    (hK : K + m ≤ c)
    (hcop : Nat.Coprime m d) {g : F[X]} (hg : g.natDegree = m) (hg0 : g ≠ 0)
    (r : Fin d → Fin J → F[X]) (hr : ∀ t j, (r t j).degree < K)
    (h : ∑ t : Fin d, (∑ j, r t j * X ^ ((j : ℕ) * q)) * g ^ ((t : ℕ) * c) = 0) (t : Fin d)
    (j : Fin J) : r t j = 0 := by
  have hq : 0 < q := by omega
  have hd : 0 < d := t.pos
  have hKq : K ≤ q := by nlinarith
  set P : Fin d → F[X] := fun t => ∑ j, r t j * X ^ ((j : ℕ) * q) with hP
  suffices hall : ∀ t, P t = 0 from eq_zero_of_block_eq_zero hq hKq (r t) (hr t) (hall t) j
  by_contra hne
  push_neg at hne
  obtain ⟨t₀, ht₀⟩ := hne
  have hdeg : ∀ t, P t ≠ 0 → (P t * g ^ ((t : ℕ) * c)).natDegree
      = (P t).natDegree + (t : ℕ) * c * m := fun t ht => by
    rw [natDegree_mul ht (pow_ne_zero _ hg0), natDegree_pow, hg, mul_assoc]
  have hmod : ∀ t, P t ≠ 0 → (P t).natDegree % q < K :=
    fun t ht => natDegree_mod_lt hq hKq (r t) (hr t) ht
  let S := Finset.univ.filter fun t => P t ≠ 0
  have hS : S.Nonempty := ⟨t₀, by simpa [S] using ht₀⟩
  obtain ⟨t₁, ht₁S, ht₁⟩ :=
    S.exists_max_image (fun t => (P t).natDegree + (t : ℕ) * c * m) hS
  have ht₁' : P t₁ ≠ 0 := (Finset.mem_filter.1 ht₁S).2
  have key := congrArg (fun p => p.coeff ((P t₁).natDegree + (t₁ : ℕ) * c * m)) h
  simp only [coeff_zero, finset_sum_coeff] at key
  change ∑ b, (P b * g ^ ((b : ℕ) * c)).coeff _ = 0 at key
  rw [Finset.sum_eq_single t₁] at key
  · rw [← hdeg t₁ ht₁', coeff_natDegree, leadingCoeff_eq_zero] at key
    exact mul_ne_zero ht₁' (pow_ne_zero _ hg0) key
  · intro t _ htt
    by_cases ht : P t = 0
    · rw [ht, zero_mul, coeff_zero]
    · apply coeff_eq_zero_of_natDegree_lt
      rw [hdeg t ht]
      refine lt_of_le_of_ne (ht₁ t (by simp [S, ht])) ?_
      rcases lt_or_gt_of_ne (Fin.val_ne_of_ne htt) with hlt | hlt
      · exact natDegree_ne hqc hK hcop hlt t₁.2 (hmod t ht) (hmod t₁ ht₁')
      · exact (natDegree_ne hqc hK hcop hlt t.2 (hmod t₁ ht₁') (hmod t ht)).symm
  · simp

end Polynomial.Stepanov
