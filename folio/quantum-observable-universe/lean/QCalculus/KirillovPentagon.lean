import Mathlib.Algebra.BigOperators.NatAntidiagonal
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Kirillov, Theorem I (Faddeev–Kashaev pentagon): `e_q(a) e_q(b) = e_q(b) e_q(-ba) e_q(a)`

Kirillov, *Dilogarithm identities*, Prog. Theor. Phys. Suppl. 118 (1995), §2.5, Theorem I,
eq. (2.60). Let `a, b` satisfy `ab = q·ba`. Let `e_q(x) = Σ_{n≥0} xⁿ/(q;q)_n` with
`(q;q)_n = (1-q)⋯(1-qⁿ)`. Then `e_q(a) e_q(b) = e_q(b) e_q(-ba) e_q(a)`.

## The algebra

The identity lives in the completed quantum plane over a commutative ring `K`. Its elements are formal
series `Σ c_{k,n} bᵏ aⁿ` in normal order, so an element is its coefficient function
`ℕ × ℕ → K`. Products are normal-ordered using `aⁿ bᵏ = q^{nk} bᵏ aⁿ`:
`(f·g)_{k,n} = Σ_{k₁+k₂=k} Σ_{n₁+n₂=n} q^{n₁k₂} f_{k₁,n₁} g_{k₂,n₂}` (`qmul`).

The generators are `a = mono (0,1) 1` and `b = mono (1,0) 1`, and `ab = q·ba` holds
(`gen_a_mul_gen_b`). Powers are iterated products (`qpow`). For `x` with no constant term,
`e_q(x)` is the formal series `Σ_j x^j/(q;q)_j`. Its `(k,n)` coefficient only receives terms
with `j ≤ k + n`, so it is the finite sum `eSeries`. The statement is proved for both
bracketings of the triple product (`kirillov_theorem_I`).

## Proof

Comparing coefficients of `bᵏaⁿ` reduces the identity to a `q`-Chu–Vandermonde sum,
`Σ_j (-1)^j q^{C(j,2)} P(k,j) P(n,j)/(q;q)_j = q^{nk}` (`chuVdm`). Here
`P(m,j) = Π_{i<j}(1-q^{m-i})`. The sum is proved by induction on `n`, using `q`-Pascal for `P`.

**Hypothesis.** every `1 − q^(i+1)` is a unit, so every `(q;q)_n` is a unit (over a field:
`q` is not a root of unity).
No numerical value of `q` enters.

-- Ref: [kirillov1995] §2.5, Theorem I, eq. (2.60)
-/

namespace QCalculus.KirillovPentagon

open Finset

variable {K : Type*} [CommRing K] (q : K)

/-! ## 1. The `q`-Chu–Vandermonde sum -/

/-- `(q;q)_m = Π_{i<m} (1 - q^{i+1})`. -/
def poch (m : ℕ) : K := ∏ i ∈ range m, (1 - q ^ (i + 1))

/-- `P(m,j) = Π_{i<j} (1 - q^{m-i})`, which is `(q;q)_m/(q;q)_{m-j}` for `j ≤ m` and `0` else. -/
def fall (m j : ℕ) : K := ∏ i ∈ range j, (1 - q ^ (m - i))

theorem poch_succ (m : ℕ) : poch q (m + 1) = poch q m * (1 - q ^ (m + 1)) := by
  simp [poch, prod_range_succ]

theorem poch_isUnit (hq : ∀ i : ℕ, IsUnit (1 - q ^ (i + 1))) (m : ℕ) : IsUnit (poch q m) := by
  induction m with
  | zero => simp [poch]
  | succ m ih => rw [poch_succ]; exact ih.mul (hq m)

theorem fall_zero (m : ℕ) : fall q m 0 = 1 := by simp [fall]

theorem fall_succ (m j : ℕ) : fall q m (j + 1) = fall q m j * (1 - q ^ (m - j)) := by
  simp [fall, prod_range_succ]

theorem fall_eq_zero {m j : ℕ} (h : m < j) : fall q m j = 0 := by
  unfold fall
  exact prod_eq_zero (mem_range.mpr h) (by simp)

theorem fall_succ_succ (n j : ℕ) : fall q (n + 1) (j + 1) = (1 - q ^ (n + 1)) * fall q n j := by
  unfold fall
  rw [prod_range_succ', mul_comm]
  congr 1
  refine prod_congr rfl fun i _ => ?_
  congr 2
  omega

/-- `(q;q)_m = P(m,j) (q;q)_{m-j}` for `j ≤ m`. -/
theorem poch_eq_fall_mul (m : ℕ) : ∀ j ≤ m, poch q m = fall q m j * poch q (m - j) := by
  intro j
  induction j with
  | zero => intro _; simp [fall_zero]
  | succ j ih =>
    intro hj
    rw [ih (by omega), fall_succ, mul_assoc]
    congr 1
    have : m - j = (m - (j + 1)) + 1 := by omega
    rw [this, poch_succ, mul_comm]

/-- `q`-Pascal: `P(n+1,j+1) = q^{j+1} P(n,j+1) + (1-q^{j+1}) P(n,j)`. -/
theorem fall_pascal (n j : ℕ) :
    fall q (n + 1) (j + 1) = q ^ (j + 1) * fall q n (j + 1) + (1 - q ^ (j + 1)) * fall q n j := by
  rw [fall_succ_succ, fall_succ]
  rcases le_or_gt j n with h | h
  · have hp : q ^ (j + 1) * q ^ (n - j) = q ^ (n + 1) := by rw [← pow_add]; congr 1; omega
    linear_combination (fall q n j) * hp
  · rw [fall_eq_zero q h]; ring

theorem fall_mul_aux (k i : ℕ) :
    fall q k i * (q ^ i * (1 - q ^ (k - i))) = fall q k i * (q ^ i - q ^ k) := by
  rcases le_or_gt i k with h | h
  · have hp : q ^ i * q ^ (k - i) = q ^ k := by rw [← pow_add]; congr 1; omega
    linear_combination (-(fall q k i)) * hp
  · rw [fall_eq_zero q h]; ring

/-- The summand weight `(-1)^j q^{C(j,2)} P(k,j)/(q;q)_j`. -/
noncomputable def wt (k j : ℕ) : K := (-1) ^ j * q ^ (j.choose 2) * fall q k j * Ring.inverse (poch q j)

/-- The `q`-Chu–Vandermonde sum `T(k,n) = Σ_{j≤n} wt(k,j) P(n,j)`. -/
noncomputable def T (k n : ℕ) : K := ∑ j ∈ range (n + 1), wt q k j * fall q n j

theorem wt_zero (k : ℕ) : wt q k 0 = 1 := by simp [wt, fall_zero, poch]

theorem wt_succ_mul (hq : ∀ i : ℕ, IsUnit (1 - q ^ (i + 1))) (k i : ℕ) :
    wt q k (i + 1) * (1 - q ^ (i + 1)) = -(wt q k i) * (q ^ i - q ^ k) := by
  have h1 : Ring.inverse (poch q (i + 1)) * (1 - q ^ (i + 1)) = Ring.inverse (poch q i) := by
    rw [poch_succ, Ring.mul_inverse_rev, mul_comm, ← mul_assoc,
      Ring.mul_inverse_cancel _ (hq i), one_mul]
  have hk := fall_mul_aux q k i
  have hc : (i + 1).choose 2 = i.choose 2 + i := by
    rw [Nat.choose_succ_succ', Nat.choose_one_right, add_comm]
  unfold wt
  rw [fall_succ, hc]
  linear_combination ((-1) ^ (i + 1) * q ^ (i.choose 2 + i) * fall q k i * (1 - q ^ (k - i))) * h1
    - ((-1) ^ i * q ^ (i.choose 2) * Ring.inverse (poch q i)) * hk

/-- **The `q`-Chu–Vandermonde sum.** `Σ_j (-1)^j q^{C(j,2)} P(k,j) P(n,j)/(q;q)_j = q^{nk}`. -/
theorem chuVdm (hq : ∀ i : ℕ, IsUnit (1 - q ^ (i + 1))) (k n : ℕ) : T q k n = q ^ (n * k) := by
  induction n with
  | zero => simp [T, wt_zero, fall_zero]
  | succ n ih =>
    have hterm : ∀ i, wt q k (i + 1) * fall q (n + 1) (i + 1) =
        wt q k (i + 1) * q ^ (i + 1) * fall q n (i + 1) +
          (q ^ k * (wt q k i * fall q n i) - wt q k i * q ^ i * fall q n i) := by
      intro i
      rw [fall_pascal]
      linear_combination (fall q n i) * wt_succ_mul q hq k i
    have hS : ∑ i ∈ range (n + 1), wt q k (i + 1) * q ^ (i + 1) * fall q n (i + 1) + 1 =
        ∑ i ∈ range (n + 1), wt q k i * q ^ i * fall q n i := by
      have h0 : wt q k 0 * q ^ 0 * fall q n 0 = 1 := by simp [wt_zero, fall_zero]
      rw [← h0, ← sum_range_succ' (fun j => wt q k j * q ^ j * fall q n j), sum_range_succ,
        fall_eq_zero q (Nat.lt_succ_self n), mul_zero, add_zero]
    unfold T
    rw [sum_range_succ', fall_zero, wt_zero, mul_one]
    simp only [hterm]
    rw [sum_add_distrib, sum_sub_distrib, ← mul_sum, add_assoc, add_comm (_ - _) 1, ← add_assoc,
      hS]
    unfold T at ih
    rw [ih]
    ring

/-- The sum is unchanged if its range is extended past `n`, since `P(n,j) = 0` for `j > n`. -/
theorem T_range (k n N : ℕ) (hN : n + 1 ≤ N) :
    ∑ j ∈ range N, wt q k j * fall q n j = T q k n := by
  unfold T
  symm
  apply sum_subset (range_mono hN)
  intro j hj hj'
  rw [fall_eq_zero q (by simp at hj hj'; omega), mul_zero]

/-! ## 2. The completed quantum plane -/

/-- The normal-ordered product of two series `Σ f_{k,n} bᵏaⁿ` and `Σ g_{k,n} bᵏaⁿ`, using
`b^{k₁}a^{n₁} b^{k₂}a^{n₂} = q^{n₁k₂} b^{k₁+k₂} a^{n₁+n₂}`. -/
def qmul (f g : ℕ × ℕ → K) : ℕ × ℕ → K := fun kn =>
  ∑ x ∈ antidiagonal kn.1, ∑ y ∈ antidiagonal kn.2,
    q ^ (y.1 * x.2) * f (x.1, y.1) * g (x.2, y.2)

/-- The monomial `c bᵖ¹ aᵖ²`. -/
def mono (p : ℕ × ℕ) (c : K) : ℕ × ℕ → K := fun kn => if kn = p then c else 0

theorem qmul_mono (p r : ℕ × ℕ) (c d : K) :
    qmul q (mono p c) (mono r d) = mono (p + r) (q ^ (p.2 * r.1) * c * d) := by
  funext kn
  obtain ⟨k, n⟩ := kn
  obtain ⟨p1, p2⟩ := p
  obtain ⟨r1, r2⟩ := r
  have hc : ∀ x y : ℕ × ℕ, q ^ (y.1 * x.2) * (if (x.1, y.1) = (p1, p2) then c else 0) *
      (if (x.2, y.2) = (r1, r2) then d else 0) =
      if x = (p1, r1) then (if y = (p2, r2) then q ^ (p2 * r1) * c * d else 0) else 0 := by
    rintro ⟨x1, x2⟩ ⟨y1, y2⟩
    simp only [Prod.mk.injEq]
    by_cases h1 : x1 = p1 <;> by_cases h2 : x2 = r1 <;> by_cases h3 : y1 = p2 <;>
      by_cases h4 : y2 = r2 <;> simp [h1, h2, h3, h4]
  simp only [qmul, mono]
  simp only [hc]
  simp only [Prod.mk_add_mk, Prod.mk.injEq]
  by_cases h1 : p1 + r1 = k <;> by_cases h2 : p2 + r2 = n <;> simp [h1, h2] <;> omega

/-- The generator `a`. -/
def gen_a : ℕ × ℕ → K := mono (0, 1) 1

/-- The generator `b`. -/
def gen_b : ℕ × ℕ → K := mono (1, 0) 1

/-- **The defining relation** `ab = q·ba` holds in the model. -/
theorem gen_a_mul_gen_b : qmul q gen_a gen_b = fun kn => q * qmul q gen_b gen_a kn := by
  funext kn
  simp only [gen_a, gen_b, qmul_mono, mono]
  split_ifs <;> simp_all

/-- `ba` is the normal-ordered monomial `b a`. -/
theorem gen_b_mul_gen_a : qmul q gen_b gen_a = mono (1, 1) 1 := by
  simp [gen_a, gen_b, qmul_mono]

/-- Powers `x⁰ = 1`, `x^{j+1} = x^j · x`. -/
def qpow (x : ℕ × ℕ → K) : ℕ → ℕ × ℕ → K
  | 0 => mono (0, 0) 1
  | j + 1 => qmul q (qpow x j) x

theorem qpow_mono (p : ℕ × ℕ) (c : K) (j : ℕ) :
    qpow q (mono p c) j = mono (j * p.1, j * p.2) (c ^ j * q ^ (p.1 * p.2 * j.choose 2)) := by
  induction j with
  | zero => simp [qpow]
  | succ j ih =>
    rw [qpow, ih, qmul_mono]
    have hc : (j + 1).choose 2 = j.choose 2 + j := by
      rw [Nat.choose_succ_succ', Nat.choose_one_right, add_comm]
    simp only [hc]
    congr 1
    · ext <;> simp <;> ring
    · rw [mul_add, pow_add, pow_succ]; ring

/-- `e_q(x) = Σ_j x^j/(q;q)_j` for `x` with no constant term. Each `x^j` then has no terms
of total degree below `j`, so the `(k,n)` coefficient is a finite sum over `j ≤ k + n`. -/
noncomputable def eSeries (x : ℕ × ℕ → K) : ℕ × ℕ → K := fun kn =>
  ∑ j ∈ range (kn.1 + kn.2 + 1), Ring.inverse (poch q j) * qpow q x j kn

/-- `e_q(a) = Σ aⁿ/(q;q)_n`. -/
noncomputable def EA : ℕ × ℕ → K := fun kn => if kn.1 = 0 then Ring.inverse (poch q kn.2) else 0

/-- `e_q(b) = Σ bᵏ/(q;q)_k`. -/
noncomputable def EB : ℕ × ℕ → K := fun kn => if kn.2 = 0 then Ring.inverse (poch q kn.1) else 0

/-- `e_q(-ba) = Σ (-1)^j q^{C(j,2)} b^j a^j/(q;q)_j`. -/
noncomputable def EBA : ℕ × ℕ → K := fun kn =>
  if kn.1 = kn.2 then (-1) ^ kn.1 * q ^ (kn.1.choose 2) * Ring.inverse (poch q kn.1) else 0

theorem eSeries_a : eSeries q (gen_a) = EA q := by
  funext kn
  obtain ⟨k, n⟩ := kn
  simp only [eSeries, gen_a, qpow_mono, EA, mono, Prod.mk.injEq]
  rw [sum_eq_single n]
  · by_cases hk : k = 0 <;> simp [hk]
  · intro j _ hj; simp [Ne.symm hj]
  · intro h; simp at h; omega

theorem eSeries_b : eSeries q (gen_b) = EB q := by
  funext kn
  obtain ⟨k, n⟩ := kn
  simp only [eSeries, gen_b, qpow_mono, EB, mono, Prod.mk.injEq]
  rw [sum_eq_single k]
  · by_cases hn : n = 0 <;> simp [hn]
  · intro j _ hj; simp [Ne.symm hj]
  · intro h; simp at h; omega

theorem eSeries_neg_ba : eSeries q (fun kn => -(qmul q gen_b gen_a kn)) = EBA q := by
  have hneg : (fun kn => -(qmul q gen_b gen_a kn)) = mono (1, 1) (-1 : K) := by
    funext kn; rw [gen_b_mul_gen_a]; simp only [mono]; split_ifs <;> simp
  rw [hneg]
  funext kn
  obtain ⟨k, n⟩ := kn
  simp only [eSeries, qpow_mono, EBA, mono, Prod.mk.injEq]
  rw [sum_eq_single k]
  · by_cases hkn : k = n
    · subst hkn; simp; ring
    · simp [hkn, Ne.symm hkn]
  · intro j _ hj; simp [Ne.symm hj]
  · intro h; simp at h; omega

/-! ## 3. Coefficients of the two sides -/

/-- A left factor supported on `n = 0` (powers of `b`). -/
theorem qmul_left_b (f g : ℕ × ℕ → K) (hf : ∀ k n, n ≠ 0 → f (k, n) = 0) (k n : ℕ) :
    qmul q f g (k, n) = ∑ x ∈ antidiagonal k, f (x.1, 0) * g (x.2, n) := by
  unfold qmul
  refine sum_congr rfl fun x _ => ?_
  rw [sum_eq_single (0, n)]
  · simp
  · intro y hy hne
    have : y.1 ≠ 0 := by
      intro h0; apply hne; rw [mem_antidiagonal] at hy; ext <;> simp <;> omega
    rw [hf _ _ this]; ring
  · intro h; simp at h

/-- A right factor supported on `k = 0` (powers of `a`). -/
theorem qmul_right_a (f g : ℕ × ℕ → K) (hg : ∀ k n, k ≠ 0 → g (k, n) = 0) (k n : ℕ) :
    qmul q f g (k, n) = ∑ y ∈ antidiagonal n, f (k, y.1) * g (0, y.2) := by
  unfold qmul
  rw [sum_eq_single (k, 0)]
  · simp
  · intro x hx hne
    have : x.2 ≠ 0 := by
      intro h0; apply hne; rw [mem_antidiagonal] at hx; ext <;> simp <;> omega
    exact sum_eq_zero fun y _ => by rw [hg _ _ this]; ring
  · intro h; simp at h

theorem EA_supp (k n : ℕ) (h : k ≠ 0) : EA q (k, n) = 0 := by simp [EA, h]

theorem EB_supp (k n : ℕ) (h : n ≠ 0) : EB q (k, n) = 0 := by simp [EB, h]

/-- The summand of the right-hand side, `(-1)^j q^{C(j,2)}/((q;q)_{k-j}(q;q)_j(q;q)_{n-j})`,
written so that it vanishes for `j > k` or `j > n`. -/
theorem summand_eq (hq : ∀ i : ℕ, IsUnit (1 - q ^ (i + 1))) (k n j : ℕ) (hjk : j ≤ k) (hjn : j ≤ n) :
    Ring.inverse (poch q (k - j)) * ((-1) ^ j * q ^ (j.choose 2) * Ring.inverse (poch q j)) * Ring.inverse (poch q (n - j)) =
      Ring.inverse (poch q n) * Ring.inverse (poch q k) * (wt q k j * fall q n j) := by
  have hk := poch_eq_fall_mul q k j hjk
  have hn := poch_eq_fall_mul q n j hjn
  have uk : IsUnit (fall q k j) := isUnit_of_mul_isUnit_left (hk ▸ poch_isUnit q hq k)
  have un : IsUnit (fall q n j) := isUnit_of_mul_isUnit_left (hn ▸ poch_isUnit q hq n)
  have ek := Ring.mul_inverse_cancel _ uk
  have en := Ring.mul_inverse_cancel _ un
  unfold wt
  rw [hk, hn, Ring.mul_inverse_rev, Ring.mul_inverse_rev]
  linear_combination (-(Ring.inverse (poch q (n - j)) * Ring.inverse (poch q (k - j)) *
      ((-1) ^ j * q ^ (j.choose 2) * Ring.inverse (poch q j))) * fall q k j
      * Ring.inverse (fall q k j)) * en
    - (Ring.inverse (poch q (n - j)) * Ring.inverse (poch q (k - j)) *
      ((-1) ^ j * q ^ (j.choose 2) * Ring.inverse (poch q j))) * ek

/-- The left-hand side `e_q(a) e_q(b)` has coefficient `q^{nk}/((q;q)_n (q;q)_k)`. -/
theorem lhs_coeff (k n : ℕ) :
    qmul q (EA q) (EB q) (k, n) = q ^ (n * k) * Ring.inverse (poch q n) * Ring.inverse (poch q k) := by
  unfold qmul
  rw [sum_eq_single (0, k), sum_eq_single (n, 0)]
  · simp [EA, EB]
  · intro y hy hne
    have : y.2 ≠ 0 := by
      intro h0; apply hne; rw [mem_antidiagonal] at hy; ext <;> simp <;> omega
    rw [EB_supp q _ _ this]; ring
  · intro h; simp at h
  · intro x hx hne
    have : x.1 ≠ 0 := by
      intro h0; apply hne; rw [mem_antidiagonal] at hx; ext <;> simp <;> omega
    exact sum_eq_zero fun y _ => by rw [EA_supp q _ _ this]; ring
  · intro h; simp at h

/-- `T(k,n)` as a sum over `j ≤ k + n` of the right-hand summand. -/
theorem rhs_sum (hq : ∀ i : ℕ, IsUnit (1 - q ^ (i + 1))) (k n : ℕ) :
    ∑ j ∈ range (k + n + 1), (if j ≤ k ∧ j ≤ n then
      Ring.inverse (poch q (k - j)) * ((-1) ^ j * q ^ (j.choose 2) * Ring.inverse (poch q j)) * Ring.inverse (poch q (n - j))
      else 0) = q ^ (n * k) * Ring.inverse (poch q n) * Ring.inverse (poch q k) := by
  have hT := T_range q k n (k + n + 1) (by omega)
  rw [chuVdm q hq] at hT
  rw [← hT, sum_mul, sum_mul]
  refine sum_congr rfl fun j _ => ?_
  split_ifs with h
  · rw [summand_eq q hq k n j h.1 h.2]; ring
  · rcases not_and_or.mp h with h' | h'
    · rw [show wt q k j = 0 by unfold wt; rw [fall_eq_zero q (by omega)]; ring]; ring
    · rw [fall_eq_zero q (by omega : n < j)]; ring

/-- Coefficient of `(e_q(b) e_q(-ba)) e_q(a)`. -/
theorem rhs1_coeff (hq : ∀ i : ℕ, IsUnit (1 - q ^ (i + 1))) (k n : ℕ) :
    qmul q (qmul q (EB q) (EBA q)) (EA q) (k, n) =
      q ^ (n * k) * Ring.inverse (poch q n) * Ring.inverse (poch q k) := by
  rw [qmul_right_a q _ _ (EA_supp q), ← rhs_sum q hq k n,
    Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  rw [← sum_subset (range_mono (by omega : n + 1 ≤ k + n + 1))]
  · refine sum_congr rfl fun j hj => ?_
    rw [mem_range] at hj
    rw [qmul_left_b q _ _ (EB_supp q), Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
    simp only [EA, EB, EBA, if_true]
    by_cases hjk : j ≤ k
    · rw [sum_eq_single (k - j)]
      · simp [hjk, show j ≤ n by omega, show k - (k - j) = j by omega]
      · intro i hi hne
        rw [if_neg (by rw [mem_range] at hi; omega)]; ring
      · intro h; simp at h; omega
    · rw [if_neg (by omega), sum_eq_zero (fun i hi => ?_), zero_mul]
      rw [if_neg (by rw [mem_range] at hi; omega)]; ring
  · intro j _ hj
    rw [if_neg (by simp at hj; omega)]

/-- Coefficient of `e_q(b) (e_q(-ba) e_q(a))`. -/
theorem rhs2_coeff (hq : ∀ i : ℕ, IsUnit (1 - q ^ (i + 1))) (k n : ℕ) :
    qmul q (EB q) (qmul q (EBA q) (EA q)) (k, n) =
      q ^ (n * k) * Ring.inverse (poch q n) * Ring.inverse (poch q k) := by
  rw [qmul_left_b q _ _ (EB_supp q), ← rhs_sum q hq k n,
    ← Finset.Nat.sum_antidiagonal_swap, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  rw [← sum_subset (range_mono (by omega : k + 1 ≤ k + n + 1))]
  · refine sum_congr rfl fun j hj => ?_
    rw [mem_range] at hj
    rw [qmul_right_a q _ _ (EA_supp q), Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
    simp only [EA, EB, EBA, Prod.swap_prod_mk]
    by_cases hjn : j ≤ n
    · rw [sum_eq_single j]
      · simp [show j ≤ k by omega, hjn]; ring
      · intro i _ hne; rw [if_neg (Ne.symm hne)]; ring
      · intro h; simp at h; omega
    · rw [if_neg (show ¬(j ≤ k ∧ j ≤ n) by omega), sum_eq_zero, mul_zero]
      intro i hi
      rw [mem_range] at hi
      rw [if_neg (show ¬ j = i by omega)]; ring
  · intro j _ hj
    rw [if_neg (by simp at hj; omega)]

/-! ## 4. Theorem I -/

/-- **Kirillov (1995), Theorem I (eq. (2.60)), the Faddeev–Kashaev pentagon.** In the completed
quantum plane over a commutative ring, with `ab = q·ba` (`gen_a_mul_gen_b`) and every
`1 − q^(i+1)` a unit (over a field: `q` not a root of unity),
`e_q(a) e_q(b) = e_q(b) e_q(-ba) e_q(a)`. Both bracketings of the right-hand side are proved.
Cited result: arxiv-hep-th-9408113v2#theorem:I -/
theorem kirillov_theorem_I (hq : ∀ i : ℕ, IsUnit (1 - q ^ (i + 1))) :
    qmul q (eSeries q gen_a) (eSeries q gen_b) =
        qmul q (qmul q (eSeries q gen_b) (eSeries q fun kn => -(qmul q gen_b gen_a kn)))
          (eSeries q gen_a) ∧
      qmul q (eSeries q gen_a) (eSeries q gen_b) =
        qmul q (eSeries q gen_b)
          (qmul q (eSeries q fun kn => -(qmul q gen_b gen_a kn)) (eSeries q gen_a)) := by
  rw [eSeries_a, eSeries_b, eSeries_neg_ba]
  constructor <;> funext kn <;> obtain ⟨k, n⟩ := kn
  · rw [lhs_coeff, rhs1_coeff q hq]
  · rw [lhs_coeff, rhs2_coeff q hq]

end QCalculus.KirillovPentagon
