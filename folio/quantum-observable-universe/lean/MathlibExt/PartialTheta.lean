import Mathlib.Data.Int.ModEq
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Tactic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Even periodic functions on the integers

Even periodic functions with mean value zero, with values in a commutative ring `R`, and two
families
of them: `ggen`, with the values `±c` on two pairs of classes, and `chi`, the periodic function
    which
belongs to a torus knot. The sum over a period vanishes when multiplication by an integer `e` with
`e² ≡ 1` changes the sign of the function (`sum_eq_zero_of_flip`).

-- Ref: [crew2023] arXiv:2304.07001v3, §1 and §3: Lemma 3.1
-- (`chi_symm`) and Lemma 3.2 (`signedSum_distinct`).
-/

set_option autoImplicit false

namespace MathlibExt.PartialTheta

variable {R : Type*} [CommRing R]

/-- An even function on the integers of period `N`, with value zero at `0` and mean value zero. -/
structure EvenPeriodic (N : ℕ) (g : ℤ → R) : Prop where
  pos : 0 < N
  per : ∀ n, g (n + N) = g n
  even : ∀ n, g (-n) = g n
  zero : g 0 = 0
  mean : ∑ m ∈ Finset.range N, g m = 0

/-- The coefficients of a series over the squares. -/
def sq (g : ℤ → R) (n : ℕ) : R := if n.sqrt * n.sqrt = n then g n.sqrt else 0

theorem sq_sq (g : ℤ → R) (n : ℕ) : sq g (n * n) = g n := by simp [sq]

variable {N : ℕ} {g : ℤ → R}

theorem EvenPeriodic.per_mul (h : EvenPeriodic N g) (n j : ℤ) : g (n + N * j) = g n := by
  have hp : Function.Periodic g (N : ℤ) := h.per
  rw [mul_comm]; exact hp.int_mul j n

/-- The function `f` of the source: `c` on `±k₁`, `-c` on `±k₂` modulo `M`, and `0` elsewhere. -/
def ggen (M k₁ k₂ : ℕ) (c : R) (n : ℤ) : R :=
  if n ≡ k₁ [ZMOD M] ∨ n ≡ M - k₁ [ZMOD M] then c
  else if n ≡ k₂ [ZMOD M] ∨ n ≡ M - k₂ [ZMOD M] then -c else 0

variable {M k₁ k₂ : ℕ} {c : R}

theorem ggen_add (n : ℤ) : ggen M k₁ k₂ c (n + M) = ggen M k₁ k₂ c n := by
  simp only [ggen, Int.ModEq, Int.add_emod_right]

theorem modEq_neg (n k : ℤ) : -n ≡ k [ZMOD M] ↔ n ≡ M - k [ZMOD M] := by
  rw [Int.modEq_iff_dvd, Int.modEq_iff_dvd, show (M - k - n : ℤ) = M - (k - -n) by ring]
  exact (dvd_sub_right (dvd_refl _)).symm

theorem ggen_neg (n : ℤ) : ggen M k₁ k₂ c (-n) = ggen M k₁ k₂ c n := by
  simp only [ggen, modEq_neg, sub_sub_cancel]
  simp only [or_comm]

theorem ggen_range (h0 : 0 < k₁) (h1 : k₁ < k₂) (h2 : 2 * k₂ < M) {m : ℕ} (hm : m < M) :
    ggen M k₁ k₂ c m = (if k₁ = m then c else 0) + (if M - k₁ = m then c else 0) -
      (if k₂ = m then c else 0) - (if M - k₂ = m then c else 0) := by
  have e : ∀ k : ℕ, k < M → ((m : ℤ) ≡ k [ZMOD M] ↔ k = m) := fun k hk => by
    rw [Int.ModEq, Int.emod_eq_of_lt (by omega) (by omega), Int.emod_eq_of_lt (by omega) (by omega)]
    omega
  have e1 : (M : ℤ) - k₁ = (M - k₁ : ℕ) := by omega
  have e2 : (M : ℤ) - k₂ = (M - k₂ : ℕ) := by omega
  simp only [ggen, e1, e2, e k₁ (by omega), e k₂ (by omega), e (M - k₁) (by omega),
    e (M - k₂) (by omega)]
  split_ifs <;> first | omega | simp

theorem sum_ggen (h0 : 0 < k₁) (h1 : k₁ < k₂) (h2 : 2 * k₂ < M) (F : ℕ → R) :
    ∑ m ∈ Finset.range M, ggen M k₁ k₂ c m * F m =
      c * (F k₁ + F (M - k₁) - F k₂ - F (M - k₂)) := by
  rw [Finset.sum_congr rfl fun m hm => by rw [ggen_range h0 h1 h2 (Finset.mem_range.1 hm)]]
  simp only [sub_mul, add_mul, ite_mul, zero_mul, Finset.sum_sub_distrib, Finset.sum_add_distrib,
    Finset.sum_ite_eq, Finset.mem_range]
  rw [if_pos (by omega), if_pos (by omega), if_pos (by omega), if_pos (by omega)]; ring

theorem evenPeriodic_ggen (h0 : 0 < k₁) (h1 : k₁ < k₂) (h2 : 2 * k₂ < M) :
    EvenPeriodic M (ggen M k₁ k₂ c) where
  pos := by omega
  per := ggen_add
  even := ggen_neg
  zero := by
    have := ggen_range (c := c) h0 h1 h2 (m := 0) (by omega)
    rw [Nat.cast_zero] at this
    rw [this, if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega)]; simp
  mean := by
    have := sum_ggen (c := c) h0 h1 h2 fun _ => 1
    simpa using this

theorem ggen_ne_zero (hc : c ≠ 0) : ggen M k₁ k₂ c k₁ ≠ 0 := by
  rw [ggen, if_pos (Or.inl (Int.ModEq.refl _))]; exact hc

/-- A splitting of `q` into two factors which keeps two coprime numbers coprime. -/
theorem exists_split {s t : ℕ} (hst : s.Coprime t) (q : ℕ) (hq : q ≠ 0) :
    ∃ q₁ q₂ : ℕ, q = q₁ * q₂ ∧ (s * q₁).Coprime (t * q₂) := by
  induction q using induction_on_primes with
  | zero => exact absurd rfl hq
  | one => exact ⟨1, 1, rfl, by simpa using hst⟩
  | prime_mul p a hp ih =>
    obtain ⟨q₁, q₂, h1, h2⟩ := ih fun h => hq (by simp [h])
    by_cases h : p ∣ t * q₂
    · refine ⟨q₁, p * q₂, by rw [h1]; ring, ?_⟩
      rw [show t * (p * q₂) = p * (t * q₂) by ring]
      exact Nat.Coprime.mul_right (Nat.Coprime.symm (h2.symm.coprime_dvd_left h)) h2
    · refine ⟨p * q₁, q₂, by rw [h1]; ring, ?_⟩
      rw [show s * (p * q₁) = p * (s * q₁) by ring]
      exact Nat.Coprime.mul_left ((Nat.Prime.coprime_iff_not_dvd hp).2 h) h2

/-- An integer which is `-1` on the part of `s` and `1` on the part of `t`. -/
theorem exists_flip {s t : ℕ} (hst : s.Coprime t) (q : ℕ) (hq : q ≠ 0) : ∃ e : ℤ,
    (2 * s : ℤ) ∣ e + 1 ∧ (2 * t : ℤ) ∣ e - 1 ∧ (4 * (s * t) * q : ℤ) ∣ e ^ 2 - 1 := by
  obtain ⟨q₁, q₂, h1, h2⟩ := exists_split hst q hq
  obtain ⟨x, y, h⟩ := Nat.isCoprime_iff_coprime.2 h2
  push_cast at h
  refine ⟨1 - 2 * y * (t * q₂), ⟨x * q₁, by linear_combination (-2) * h⟩,
    ⟨-(y * q₂), by ring⟩, ⟨-(x * y), ?_⟩⟩
  rw [h1]; push_cast; linear_combination (4 * y * (t * q₂)) * h

/-- The sum over a period vanishes when an integer `e` with `e² ≡ 1` changes the sign. -/
theorem sum_eq_zero_of_flip (h2 : ∀ x : R, x = -x → x = 0) {P : ℕ} (hP : 0 < P) {F : ℤ → R}
    (hF : ∀ k j : ℤ, F (k + P * j) = F k)
    {e : ℤ} (he : (P : ℤ) ∣ e ^ 2 - 1) (hs : ∀ k, F (e * k) = -F k) :
    ∑ k ∈ Finset.range P, F k = 0 := by
  have hP' : (0 : ℤ) < P := by exact_mod_cast hP
  have hm : ∀ k : ℤ, ((e * k % P).toNat : ℤ) = e * k % P := fun k =>
    Int.toNat_of_nonneg (Int.emod_nonneg _ hP'.ne')
  have hr : ∀ k : ℕ, (e * k % P).toNat ∈ Finset.range P := fun k => by
    rw [Finset.mem_range]
    have := Int.emod_lt_of_pos (e * k) hP'
    have := hm k
    omega
  have hi : ∀ k ∈ Finset.range P, (e * ((e * (k : ℕ) % P).toNat : ℕ) % P).toNat = k := fun k hk =>
      by
    have h1 : e * (e * (k : ℤ) % P) ≡ k [ZMOD P] := by
      have h2 : e * (e * (k : ℤ) % P) ≡ e * (e * k) [ZMOD P] := (Int.mod_modEq _ _).mul_left e
      refine h2.trans (Int.modEq_iff_dvd.2 ?_)
      rw [show (k : ℤ) - e * (e * k) = -((e ^ 2 - 1) * k) by ring]
      exact (he.mul_right _).neg_right
    have h3 : (k : ℤ) % P = k :=
      Int.emod_eq_of_lt (by positivity) (by exact_mod_cast Finset.mem_range.1 hk)
    have h4 : e * (e * (k : ℤ) % P) % P = k := Eq.trans h1 h3
    rw [hm, h4]; simp
  have hF' : ∀ k : ℤ, F (k % P) = F k := fun k => by
    conv_rhs => rw [← Int.emod_add_mul_ediv k P]
    exact (hF _ _).symm
  have h1 : ∑ k ∈ Finset.range P, F k = ∑ k ∈ Finset.range P, -F k :=
    Finset.sum_nbij' (fun k : ℕ => (e * k % P).toNat) (fun k : ℕ => (e * k % P).toNat)
      (fun k _ => hr k) (fun k _ => hr k) hi hi fun k _ => by rw [hm, hF', hs, neg_neg]
  rw [Finset.sum_neg_distrib] at h1
  exact h2 _ h1

/-- The function `χ_{s,t}^{(n,m)}` of the source. -/
def chi (R : Type*) [CommRing R] (s t n m : ℕ) (k : ℤ) : R :=
  if k ≡ n * t - m * s [ZMOD (2 * s * t : ℕ)] ∨ k ≡ -(n * t - m * s) [ZMOD (2 * s * t : ℕ)] then 1
  else if k ≡ n * t + m * s [ZMOD (2 * s * t : ℕ)] ∨ k ≡ -(n * t + m * s) [ZMOD (2 * s * t : ℕ)]
    then -1 else 0

variable {s t n m : ℕ}

theorem neg_modEq (N k l : ℤ) : -k ≡ l [ZMOD N] ↔ k ≡ -l [ZMOD N] := by
  rw [Int.modEq_iff_dvd, Int.modEq_iff_dvd, ← dvd_neg]
  rw [show -(l - -k) = -l - k by ring]

/-- The two pairs of classes are disjoint. -/
theorem classes_disjoint (hn : 0 < n) (hn' : n < s) (hm : 0 < m) (hm' : m < t)
    {k : ℤ} (h1 : k ≡ n * t - m * s [ZMOD (2 * s * t : ℕ)] ∨
      k ≡ -(n * t - m * s) [ZMOD (2 * s * t : ℕ)])
    (h2 : k ≡ n * t + m * s [ZMOD (2 * s * t : ℕ)] ∨
      k ≡ -(n * t + m * s) [ZMOD (2 * s * t : ℕ)]) : False := by
  have hs : (s : ℤ) ≠ 0 := by omega
  have ht : (t : ℤ) ≠ 0 := by omega
  have a1 : ¬ ((2 * s * t : ℕ) : ℤ) ∣ 2 * (m * s) := by
    rintro ⟨j, hj⟩
    have h3 : (m : ℤ) = t * j := by
      push_cast at hj
      exact mul_left_cancel₀ (mul_ne_zero two_ne_zero hs) (by linear_combination hj)
    have h4 : (t : ℤ) ∣ m := ⟨j, h3⟩
    exact absurd (Nat.le_of_dvd hm (by exact_mod_cast h4)) (by omega)
  have a2 : ¬ ((2 * s * t : ℕ) : ℤ) ∣ 2 * (n * t) := by
    rintro ⟨j, hj⟩
    have h3 : (n : ℤ) = s * j := by
      push_cast at hj
      exact mul_left_cancel₀ (mul_ne_zero two_ne_zero ht) (by linear_combination hj)
    have h4 : (s : ℤ) ∣ n := ⟨j, h3⟩
    exact absurd (Nat.le_of_dvd hn (by exact_mod_cast h4)) (by omega)
  rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;>
    have h3 := Int.modEq_iff_dvd.1 (h1.symm.trans h2)
  · exact a1 (by convert h3 using 1; ring)
  · exact a2 ((dvd_neg.2 h3).trans (by rw [show -(-(n * t + m * s : ℤ) - (n * t - m * s)) =
      2 * (n * t) by ring]))
  · exact a2 (by convert h3 using 1; ring)
  · exact a1 ((dvd_neg.2 h3).trans (by rw [show -(-(n * t + m * s : ℤ) - -(n * t - m * s)) =
      2 * (m * s) by ring]))

theorem chi_neg (k : ℤ) : chi R s t n m (-k) = chi R s t n m k := by
  simp only [chi, neg_modEq, neg_neg]
  simp only [or_comm]

theorem chi_add_mul (k j : ℤ) : chi R s t n m (k + (2 * s * t : ℕ) * j) = chi R s t n m k := by
  simp only [chi, Int.ModEq, Int.add_mul_emod_self_left]

/-- Multiplication by `e` exchanges the two pairs of classes. -/
theorem chi_flip (hn : 0 < n) (hn' : n < s) (hm : 0 < m) (hm' : m < t) {e : ℤ}
    (h1 : (2 * s : ℤ) ∣ e + 1) (h2 : (2 * t : ℤ) ∣ e - 1)
    (h3 : ((2 * s * t : ℕ) : ℤ) ∣ e ^ 2 - 1) (k : ℤ) :
    chi R s t n m (e * k) = -chi R s t n m k := by
  obtain ⟨x, hx⟩ := h1
  obtain ⟨y, hy⟩ := h2
  have e1 : e * (n * t - m * s) ≡ -(n * t + m * s) [ZMOD (2 * s * t : ℕ)] :=
    Int.modEq_iff_dvd.2 ⟨-(n * x) + m * y, by push_cast; linear_combination (-(n * t : ℤ)) * hx +
        (m * s : ℤ) * hy⟩
  have e2 : e * (n * t + m * s) ≡ -(n * t - m * s) [ZMOD (2 * s * t : ℕ)] :=
    Int.modEq_iff_dvd.2 ⟨-(n * x) - m * y, by push_cast; linear_combination (-(n * t : ℤ)) * hx -
        (m * s : ℤ) * hy⟩
  have e3 : e * (e * k) ≡ k [ZMOD (2 * s * t : ℕ)] := Int.modEq_iff_dvd.2
    (by rw [show k - e * (e * k) = -((e ^ 2 - 1) * k) by ring]; exact (h3.mul_right _).neg_right)
  -- the classes of `k` and of `e k`
  have c1 : ∀ k : ℤ, (k ≡ n * t - m * s [ZMOD (2 * s * t : ℕ)] ∨
      k ≡ -(n * t - m * s) [ZMOD (2 * s * t : ℕ)]) → (e * k ≡ n * t + m * s [ZMOD (2 * s * t : ℕ)] ∨
      e * k ≡ -(n * t + m * s) [ZMOD (2 * s * t : ℕ)]) := fun k hk => by
    rcases hk with h | h
    · exact Or.inr ((h.mul_left e).trans e1)
    · refine Or.inl ((h.mul_left e).trans ?_)
      have := e1.neg
      rwa [← mul_neg, neg_neg] at this
  have c2 : ∀ k : ℤ, (k ≡ n * t + m * s [ZMOD (2 * s * t : ℕ)] ∨
      k ≡ -(n * t + m * s) [ZMOD (2 * s * t : ℕ)]) → (e * k ≡ n * t - m * s [ZMOD (2 * s * t : ℕ)] ∨
      e * k ≡ -(n * t - m * s) [ZMOD (2 * s * t : ℕ)]) := fun k hk => by
    rcases hk with h | h
    · exact Or.inr ((h.mul_left e).trans e2)
    · refine Or.inl ((h.mul_left e).trans ?_)
      have := e2.neg
      rwa [← mul_neg, neg_neg] at this
  by_cases ha : k ≡ n * t - m * s [ZMOD (2 * s * t : ℕ)] ∨ k ≡ -(n * t - m * s)
      [ZMOD (2 * s * t : ℕ)]
  · have hb := c1 k ha
    rw [chi, chi, if_neg fun h => classes_disjoint hn hn' hm hm' h hb, if_pos hb, if_pos ha]
  by_cases hb : k ≡ n * t + m * s [ZMOD (2 * s * t : ℕ)] ∨ k ≡ -(n * t + m * s)
      [ZMOD (2 * s * t : ℕ)]
  · rw [chi, chi, if_pos (c2 k hb), if_neg ha, if_pos hb, neg_neg]
  · have ha' : ¬ (e * k ≡ n * t - m * s [ZMOD (2 * s * t : ℕ)] ∨
        e * k ≡ -(n * t - m * s) [ZMOD (2 * s * t : ℕ)]) := fun h => hb
      ((c1 _ h).imp e3.symm.trans e3.symm.trans)
    have hb' : ¬ (e * k ≡ n * t + m * s [ZMOD (2 * s * t : ℕ)] ∨
        e * k ≡ -(n * t + m * s) [ZMOD (2 * s * t : ℕ)]) := fun h => ha
      ((c2 _ h).imp e3.symm.trans e3.symm.trans)
    rw [chi, chi, if_neg ha, if_neg hb, if_neg ha', if_neg hb', neg_zero]

theorem evenPeriodic_chi (h2R : ∀ x : R, x = -x → x = 0) (hst : s.Coprime t) (hn : 0 < n)
    (hn' : n < s) (hm : 0 < m) (hm' : m < t) :
    EvenPeriodic (2 * s * t) (chi R s t n m) where
  pos := by
    have : 0 < s := by omega
    have : 0 < t := by omega
    positivity
  per k := by simpa using chi_add_mul (s := s) (t := t) (n := n) (m := m) (R := R) k 1
  even := chi_neg
  zero := by
    obtain ⟨e, h1, h2, h3⟩ := exists_flip hst 1 one_ne_zero
    have := chi_flip (R := R) hn hn' hm hm' h1 h2
      ((Dvd.intro (2 : ℤ) (by push_cast; ring)).trans h3) 0
    rw [mul_zero] at this
    exact h2R _ this
  mean := by
    obtain ⟨e, h1, h2, h3⟩ := exists_flip hst 1 one_ne_zero
    have h4 : ((2 * s * t : ℕ) : ℤ) ∣ e ^ 2 - 1 := (Dvd.intro (2 : ℤ) (by push_cast; ring)).trans h3
    have h5 : 0 < 2 * s * t := by
      have : 0 < s := by omega
      have : 0 < t := by omega
      positivity
    exact sum_eq_zero_of_flip h2R h5 chi_add_mul h4 (chi_flip hn hn' hm hm' h1 h2 h4)

/-- **Lemma 3.1** of arXiv:2304.07001: the pairs `(n, m)` and `(s - n, t - m)` give the same
function `χ`.

Cited result: arxiv-2304.07001v3#lemma:3.1 -/
theorem chi_symm (hn : n ≤ s) (hm : m ≤ t) (k : ℤ) :
    chi R s t (s - n) (t - m) k = chi R s t n m k := by
  have e1 : (((s - n : ℕ) : ℤ) * t - ((t - m : ℕ) : ℤ) * s) = -(n * t - m * s) := by
    push_cast [hn, hm]; ring
  have e2 : ∀ k : ℤ, k ≡ ((s - n : ℕ) : ℤ) * t + ((t - m : ℕ) : ℤ) * s [ZMOD (2 * s * t : ℕ)] ↔
      k ≡ -(n * t + m * s) [ZMOD (2 * s * t : ℕ)] := fun k => by
    have : ((s - n : ℕ) : ℤ) * t + ((t - m : ℕ) : ℤ) * s =
        -(n * t + m * s) + (2 * s * t : ℕ) * 1 := by push_cast [hn, hm]; ring
    rw [this, Int.ModEq, Int.ModEq, Int.add_mul_emod_self_left]
  have e3 : ∀ k : ℤ, k ≡ -(((s - n : ℕ) : ℤ) * t + ((t - m : ℕ) : ℤ) * s) [ZMOD (2 * s * t : ℕ)] ↔
      k ≡ n * t + m * s [ZMOD (2 * s * t : ℕ)] := fun k => by
    rw [← neg_modEq, e2, neg_modEq, neg_neg]
  simp only [chi, e1, e2, e3, neg_neg]
  simp only [or_comm]

/-- The set `𝒟₁(s,t)` of the source: `1 ≤ n ≤ (s-1)/2` and `1 ≤ m ≤ t - 1`. -/
def pairs₁ (s t : ℕ) : Finset (ℕ × ℕ) := Finset.Icc 1 ((s - 1) / 2) ×ˢ Finset.Icc 1 (t - 1)

/-- The set `𝒟₂(s,t)` of the source: `1 ≤ n ≤ s - 1` and `1 ≤ m ≤ (t-1)/2`. -/
def pairs₂ (s t : ℕ) : Finset (ℕ × ℕ) := Finset.Icc 1 (s - 1) ×ˢ Finset.Icc 1 ((t - 1) / 2)

/-- The integer `±(n t ± m s)`, with the two signs `e.1` and `e.2`. -/
def signedSum (s t : ℕ) (x : (ℕ × ℕ) × ℤˣ × ℤˣ) : ℤ :=
  x.2.1 * (x.1.1 * t + x.2.2 * (x.1.2 * s))

theorem unit_mul_inj {u v : ℤˣ} {a b : ℕ} (ha : 0 < a) (h : (u : ℤ) * a = v * b) :
    u = v ∧ a = b := by
  rcases Int.units_eq_one_or u with rfl | rfl <;> rcases Int.units_eq_one_or v with rfl | rfl <;>
    simp at h ⊢ <;> omega

theorem signedSum_injOn₁ (hst : s.Coprime t) :
    Set.InjOn (signedSum s t) (pairs₁ s t ×ˢ (Finset.univ : Finset (ℤˣ × ℤˣ)) : Finset _) := by
  rintro ⟨⟨n₁, m₁⟩, u₁, v₁⟩ h1 ⟨⟨n₂, m₂⟩, u₂, v₂⟩ h2 h
  simp only [pairs₁, Finset.coe_product, Set.mem_prod, Finset.mem_coe,
    Finset.mem_Icc, Finset.mem_univ, and_true] at h1 h2
  simp only [signedSum] at h
  have hs : (0 : ℤ) < s := by omega
  have key : (t : ℤ) * (u₁ * n₁ - u₂ * n₂) = s * (u₂ * v₂ * m₂ - u₁ * v₁ * m₁) := by
    linear_combination h
  have hd : (s : ℤ) ∣ u₁ * n₁ - u₂ * n₂ :=
    (Nat.isCoprime_iff_coprime.2 hst).dvd_of_dvd_mul_left ⟨_, key⟩
  have hz : (u₁ : ℤ) * n₁ - u₂ * n₂ = 0 := by
    refine Int.eq_zero_of_abs_lt_dvd hd ?_
    rw [abs_lt]
    rcases Int.units_eq_one_or u₁ with rfl | rfl <;>
      rcases Int.units_eq_one_or u₂ with rfl | rfl <;>
      push_cast <;> constructor <;> omega
  obtain ⟨rfl, rfl⟩ := unit_mul_inj (by omega) (sub_eq_zero.1 hz)
  rw [hz, mul_zero] at key
  have h3 : ((u₁ * v₁ : ℤˣ) : ℤ) * m₁ = (u₁ * v₂ : ℤˣ) * m₂ := by
    have := (mul_eq_zero.1 key.symm).resolve_left hs.ne'
    push_cast; linear_combination -this
  obtain ⟨h4, rfl⟩ := unit_mul_inj (by omega) h3
  rw [mul_left_cancel h4]

theorem signedSum_injOn₂ (hst : s.Coprime t) :
    Set.InjOn (signedSum s t) (pairs₂ s t ×ˢ (Finset.univ : Finset (ℤˣ × ℤˣ)) : Finset _) := by
  rintro ⟨⟨n₁, m₁⟩, u₁, v₁⟩ h1 ⟨⟨n₂, m₂⟩, u₂, v₂⟩ h2 h
  have e : ∀ (n m : ℕ) (u v : ℤˣ),
      signedSum t s ((m, n), u * v, v) = signedSum s t ((n, m), u, v) :=
    fun n m u v => by
      have : (v : ℤ) * v = 1 := by rw [← Units.val_mul, Int.units_mul_self, Units.val_one]
      simp only [signedSum]; push_cast; linear_combination (u * (n * t) : ℤ) * this
  have h3 := signedSum_injOn₁ hst.symm (x₁ := ((m₁, n₁), u₁ * v₁, v₁))
    (x₂ := ((m₂, n₂), u₂ * v₂, v₂))
    (by simp [pairs₁, pairs₂] at h1 ⊢; omega) (by simp [pairs₁, pairs₂] at h2 ⊢; omega)
    (by rw [e, e, h])
  simp only [Prod.mk.injEq] at h3 ⊢
  obtain ⟨⟨rfl, rfl⟩, h4, rfl⟩ := h3
  exact ⟨⟨rfl, rfl⟩, mul_right_cancel h4, rfl⟩

/-- **Lemma 3.2** of arXiv:2304.07001. For coprime `s` and `t` the integers `±(nt ± ms)`, with
`(n, m)` in `𝒟(s,t)`, are distinct, and there are `2(s-1)(t-1)` of them. The source's `𝒟(s,t)` is
`𝒟₁(s,t)` for odd `s` and `𝒟₂(s,t)` for even `s`; for odd `s` and `t` either choice is allowed.

Cited result: arxiv-2304.07001v3#lemma:3.2 -/
theorem signedSum_distinct (hst : s.Coprime t) :
    (Odd s → Set.InjOn (signedSum s t) (pairs₁ s t ×ˢ (Finset.univ : Finset (ℤˣ × ℤˣ)) : Finset _) ∧
      ((pairs₁ s t ×ˢ (Finset.univ : Finset (ℤˣ × ℤˣ))).image (signedSum s t)).card =
        2 * (s - 1) * (t - 1)) ∧
    (Odd t → Set.InjOn (signedSum s t) (pairs₂ s t ×ˢ (Finset.univ : Finset (ℤˣ × ℤˣ)) : Finset _) ∧
      ((pairs₂ s t ×ˢ (Finset.univ : Finset (ℤˣ × ℤˣ))).image (signedSum s t)).card =
        2 * (s - 1) * (t - 1)) := by
  have hu : (Finset.univ : Finset (ℤˣ × ℤˣ)).card = 4 := by decide
  refine ⟨fun ⟨j, hj⟩ => ⟨signedSum_injOn₁ hst, ?_⟩, fun ⟨j, hj⟩ => ⟨signedSum_injOn₂ hst, ?_⟩⟩
  · rw [Finset.card_image_of_injOn (signedSum_injOn₁ hst), Finset.card_product, hu, pairs₁,
      Finset.card_product, Nat.card_Icc, Nat.card_Icc, show (s - 1) / 2 + 1 - 1 = j by omega,
      show s - 1 = 2 * j by omega, Nat.add_sub_cancel]; ring
  · rw [Finset.card_image_of_injOn (signedSum_injOn₂ hst), Finset.card_product, hu, pairs₂,
      Finset.card_product, Nat.card_Icc, Nat.card_Icc, show (t - 1) / 2 + 1 - 1 = j by omega,
      show t - 1 = 2 * j by omega, Nat.add_sub_cancel]; ring

/-- The representation of `signedSum_injOn₁` is also unique modulo `2st`. -/
theorem signedSum_modEq₁ (hst : s.Coprime t) {x y : (ℕ × ℕ) × ℤˣ × ℤˣ} (hx : x.1 ∈ pairs₁ s t)
    (hy : y.1 ∈ pairs₁ s t) (h : signedSum s t x ≡ signedSum s t y [ZMOD (2 * s * t : ℕ)]) :
    x = y := by
  obtain ⟨⟨n₁, m₁⟩, u₁, v₁⟩ := x
  obtain ⟨⟨n₂, m₂⟩, u₂, v₂⟩ := y
  simp only [pairs₁, Finset.mem_product, Finset.mem_Icc] at hx hy
  obtain ⟨j, hj⟩ := Int.modEq_iff_dvd.1 h
  simp only [signedSum] at hj
  push_cast at hj
  have hs : (0 : ℤ) < s := by omega
  have key : (t : ℤ) * (u₂ * n₂ - u₁ * n₁) = s * (2 * t * j - u₂ * v₂ * m₂ + u₁ * v₁ * m₁) := by
    linear_combination hj
  have hd : (s : ℤ) ∣ u₂ * n₂ - u₁ * n₁ :=
    (Nat.isCoprime_iff_coprime.2 hst).dvd_of_dvd_mul_left ⟨_, key⟩
  have hz : (u₂ : ℤ) * n₂ - u₁ * n₁ = 0 := by
    refine Int.eq_zero_of_abs_lt_dvd hd ?_
    rw [abs_lt]
    rcases Int.units_eq_one_or u₁ with rfl | rfl <;>
      rcases Int.units_eq_one_or u₂ with rfl | rfl <;>
      push_cast <;> constructor <;> omega
  rw [hz, mul_zero] at key
  have h3 := (mul_eq_zero.1 key.symm).resolve_left hs.ne'
  have hz' : ((u₂ * v₂ : ℤˣ) : ℤ) * m₂ - (u₁ * v₁ : ℤˣ) * m₁ = 0 := by
    refine Int.eq_zero_of_abs_lt_dvd (m := 2 * t) ⟨j, by push_cast; linear_combination -h3⟩ ?_
    rw [abs_lt]
    rcases Int.units_eq_one_or (u₂ * v₂) with e | e <;>
      rcases Int.units_eq_one_or (u₁ * v₁) with e' | e' <;>
      rw [e, e'] <;> push_cast <;> constructor <;> omega
  refine signedSum_injOn₁ hst (by simp [pairs₁]; omega) (by simp [pairs₁]; omega) ?_
  simp only [signedSum]
  push_cast at hz'
  linear_combination (-(t : ℤ)) * hz - (s : ℤ) * hz'

/-- Every integer which `s` and `t` do not divide is `±(nt ± ms)` modulo `2st`, with `(n, m)` in
`𝒟₁(s,t)`, for odd `s`. -/
theorem exists_signedSum₁ (hst : s.Coprime t) (hs : Odd s) (ht : 0 < t) {k : ℤ} (h1 : ¬ (s : ℤ) ∣ k)
    (h2 : ¬ (t : ℤ) ∣ k) : ∃ x : (ℕ × ℕ) × ℤˣ × ℤˣ, x.1 ∈ pairs₁ s t ∧
      k ≡ signedSum s t x [ZMOD (2 * s * t : ℕ)] := by
  obtain ⟨j, hj⟩ := hs
  obtain ⟨p, q, hpq⟩ := Nat.isCoprime_iff_coprime.2 hst
  have hu : ∀ a : ℤ, ∃ u : ℤˣ, a = u * a.natAbs := fun a => by
    rcases Int.natAbs_eq a with h | h
    · exact ⟨1, by simpa using h⟩
    · exact ⟨-1, by simpa using h⟩
  have ht' : (0 : ℤ) < t := by exact_mod_cast ht
  have hs' : (0 : ℤ) < s := by omega
  -- the coefficient of `t`, reduced modulo `s`
  set a : ℤ := (k * q + j) % s - j with ha
  have a1 := Int.emod_nonneg (k * q + j) hs'.ne'
  have a2 := Int.emod_lt_of_pos (k * q + j) hs'
  have a3 := Int.emod_add_mul_ediv (k * q + j) s
  set c : ℤ := (k * q + j) / s
  -- the coefficient of `s`, reduced modulo `2t`
  set b₀ : ℤ := k * p + t * c with hb₀
  set b : ℤ := (b₀ + t) % (2 * t) - t with hb
  have b1 := Int.emod_nonneg (b₀ + t) (by omega : (2 * t : ℤ) ≠ 0)
  have b2 := Int.emod_lt_of_pos (b₀ + t) (by omega : (0 : ℤ) < 2 * t)
  have b3 := Int.emod_add_mul_ediv (b₀ + t) (2 * t)
  set d : ℤ := (b₀ + t) / (2 * t)
  have hk : k = a * t + b * s + 2 * s * t * d := by
    linear_combination (-k) * hpq + (-(t : ℤ)) * a3 + (-(s : ℤ)) * b3
  have ha0 : a ≠ 0 := fun h => h1 ⟨b + 2 * t * d, by rw [hk, h]; ring⟩
  have hb0 : b ≠ 0 := fun h => h2 ⟨a + 2 * s * d, by rw [hk, h]; ring⟩
  have hbt : b ≠ -t := fun h => h2 ⟨a - s + 2 * s * d, by rw [hk, h]; ring⟩
  obtain ⟨u, hu1⟩ := hu a
  obtain ⟨v, hv1⟩ := hu b
  refine ⟨((a.natAbs, b.natAbs), u, u * v), ?_, ?_⟩
  · simp only [pairs₁, Finset.mem_product, Finset.mem_Icc]; omega
  · refine Int.modEq_iff_dvd.2 ⟨-d, ?_⟩
    have huu : (u : ℤ) * u = 1 := by rw [← Units.val_mul, Int.units_mul_self, Units.val_one]
    simp only [signedSum, Units.val_mul, Nat.cast_mul, Nat.cast_ofNat]
    rw [hk]
    linear_combination (-(t : ℤ)) * hu1 - (s : ℤ) * hv1 + (v * b.natAbs * s : ℤ) * huu

/-- The value of `χ` at `±(nt ± ms)`. -/
theorem chi_signedSum (hn : 0 < n) (hn' : n < s) (hm : 0 < m) (hm' : m < t) {u v : ℤˣ} {k : ℤ}
    (h : k ≡ signedSum s t ((n, m), u, v) [ZMOD (2 * s * t : ℕ)]) :
    chi R s t n m k = -((v : ℤ) : R) := by
  simp only [signedSum] at h
  rcases Int.units_eq_one_or v with rfl | rfl
  · have h2 : k ≡ n * t + m * s [ZMOD (2 * s * t : ℕ)] ∨
        k ≡ -(n * t + m * s) [ZMOD (2 * s * t : ℕ)] := by
      rcases Int.units_eq_one_or u with rfl | rfl
      · left; simpa using h
      · right; simpa using h
    rw [chi, if_neg fun h1 => classes_disjoint hn hn' hm hm' h1 h2, if_pos h2]; simp
  · have h2 : k ≡ n * t - m * s [ZMOD (2 * s * t : ℕ)] ∨
        k ≡ -(n * t - m * s) [ZMOD (2 * s * t : ℕ)] := by
      rcases Int.units_eq_one_or u with rfl | rfl
      · left; simpa [sub_eq_add_neg] using h
      · right
        rw [show (-(n * t - m * s) : ℤ) = ((-1 : ℤˣ) : ℤ) * (n * t + ((-1 : ℤˣ) : ℤ) * (m * s)) by
          push_cast; ring]
        exact h
    rw [chi, if_pos h2]; simp

/-- The support of `χ`. -/
theorem exists_of_chi_ne_zero {k : ℤ} (h : chi R s t n m k ≠ 0) :
    ∃ u v : ℤˣ, k ≡ signedSum s t ((n, m), u, v) [ZMOD (2 * s * t : ℕ)] := by
  simp only [signedSum]
  rw [chi] at h
  split_ifs at h with h1 h2
  · rcases h1 with h1 | h1
    · exact ⟨1, -1, by simpa [sub_eq_add_neg] using h1⟩
    · refine ⟨-1, -1, ?_⟩
      rwa [show ((-1 : ℤˣ) : ℤ) * (n * t + ((-1 : ℤˣ) : ℤ) * (m * s)) = -(n * t - m * s) by
        push_cast; ring]
  · rcases h2 with h2 | h2
    · exact ⟨1, 1, by simpa using h2⟩
    · exact ⟨-1, 1, by simpa using h2⟩
  · exact absurd rfl h

/-- A sum over `𝒟₁(s,t)` against the functions `χ` has one term. -/
theorem sum_chi₁ (hst : s.Coprime t) (F : ℕ × ℕ → R) {x : (ℕ × ℕ) × ℤˣ × ℤˣ}
    (hx : x.1 ∈ pairs₁ s t) {k : ℤ} (hk : k ≡ signedSum s t x [ZMOD (2 * s * t : ℕ)]) :
    ∑ p ∈ pairs₁ s t, F p * chi R s t p.1 p.2 k = -(F x.1 * ((x.2.2 : ℤ) : R)) := by
  obtain ⟨⟨n, m⟩, u, v⟩ := x
  have hb := hx
  simp only [pairs₁, Finset.mem_product, Finset.mem_Icc] at hb
  rw [Finset.sum_eq_single_of_mem (n, m) hx fun p hp hne => ?_, chi_signedSum (u := u) (v := v)
    (by omega) (by omega) (by omega) (by omega) hk, mul_neg]
  by_contra h
  obtain ⟨u, v, h1⟩ := exists_of_chi_ne_zero (right_ne_zero_of_mul h)
  exact hne (congrArg Prod.fst (signedSum_modEq₁ hst (x := (p, u, v)) hp hx (h1.symm.trans hk)))

/-- The functions `χ` vanish on the multiples of `s`. -/
theorem chi_eq_zero_of_dvd (hst : s.Coprime t) (hn : 0 < n) (hn' : n < s) {k : ℤ}
    (h : (s : ℤ) ∣ k) : chi R s t n m k = 0 := by
  by_contra h0
  obtain ⟨u, v, h1⟩ := exists_of_chi_ne_zero h0
  obtain ⟨j, hj⟩ := Int.modEq_iff_dvd.1 h1
  obtain ⟨i, rfl⟩ := h
  simp only [signedSum] at hj
  push_cast at hj
  have huu : (u : ℤ) * u = 1 := by rw [← Units.val_mul, Int.units_mul_self, Units.val_one]
  have h2 : (s : ℤ) ∣ t * n :=
    ⟨u * (2 * t * j + i) - v * m,
      by linear_combination (u : ℤ) * hj - (n * t + v * (m * s) : ℤ) * huu⟩
  have h3 := (Nat.isCoprime_iff_coprime.2 hst).dvd_of_dvd_mul_left h2
  exact absurd (Nat.le_of_dvd hn (by exact_mod_cast h3)) (by omega)

theorem chi_swap (k : ℤ) : chi R t s m n k = chi R s t n m k := by
  simp only [chi, show 2 * t * s = 2 * s * t by ring,
    show (m * s - n * t : ℤ) = -(n * t - m * s) by ring, neg_neg,
    show (m * s + n * t : ℤ) = n * t + m * s by ring]
  simp only [or_comm]

theorem sum_pairs₂ (F : ℕ × ℕ → R) :
    ∑ p ∈ pairs₂ s t, F p = ∑ p ∈ pairs₁ t s, F p.swap :=
  Finset.sum_nbij' Prod.swap Prod.swap
    (fun p hp => by simp [pairs₁, pairs₂] at hp ⊢; omega)
    (fun p hp => by simp [pairs₁, pairs₂] at hp ⊢; omega) (fun _ _ => rfl) (fun _ _ => rfl)
    fun _ _ => rfl

end MathlibExt.PartialTheta
