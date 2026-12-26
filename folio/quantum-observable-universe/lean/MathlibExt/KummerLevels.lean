import MathlibExt.KummerCongruence

/-!
# Kummer's congruences at every level `p^e`

`MathlibExt.KummerCongruence` proves the first level (`e = 1`). This file proves every level:
for a prime `p ≥ 5`, even `k ≥ 2` with `(p − 1) ∤ k`, and `k' = k + t·φ(p^e)`,

`ζ*(1−k) ≡ ζ*(1−k') (mod p^e)`,  `ζ*(1−k) = −(1 − p^{k−1}) B_k / k`,

whenever `p ∤ k, k'` (`kummerCongruence_coprime`). For `e ≥ 2` the hypothesis `p ∤ k'` follows
from `p ∤ k`.

The proof is Voronoi's argument, run over the units mod `N = p^e`, and uses only Faulhaber's
formula and Euler's theorem.

* `padicNorm_sum_pow_sub_le`: `Σ_{a < p^j} a^k ≡ p^j B_k (mod p^{2j})` (`j ≥ 1`, `p ≥ 5`,
  `k ≥ 2` even).
* `padicNorm_sumU_sub_le`: dropping the multiples of `p`,
  `T(k) = Σ_{a < p^e, p ∤ a} a^k ≡ p^e (1 − p^{k−1}) B_k (mod p^{2e})`. This is where the Euler
  factor comes from.
* `voronoi_int`: with `ca = N q_a + r_a`, `r_a^k ≡ (ca)^k − k (ca)^{k−1} N q_a (mod N²)`, and
  `a ↦ r_a` permutes the units (`sum_U_mul_mod`), so
  `(c^k − 1) T(k) ≡ k c^{k−1} N W(k) (mod N²)` with `W(k) = Σ a^{k−1} q_a ∈ ℤ`.
* Dividing by `N`: `(c^k − 1)(1 − p^{k−1}) B_k / k ≡ c^{k−1} W(k) (mod p^e)` for `p ∤ k`. The
  right side depends on `k` only modulo `φ(p^e)`, by Euler's theorem. Choosing `c` with
  `c^k ≢ 1 (mod p)`, possible exactly when `(p − 1) ∤ k`, gives the congruence.

The classes `p ∣ k` (and Adams' theorem) are in `MathlibExt.KummerAdams`.

Reference: L. C. Washington, *Introduction to Cyclotomic Fields*, 2nd ed., GTM 83, Cor. 5.14;
the Voronoi congruence is in K. Ireland and M. Rosen, *A Classical Introduction to Modern Number
Theory*, 2nd ed., GTM 84, Ch. 15, §2, Exercises.

Sorry-free, axiom-free.
-/

open Finset

namespace KummerLevels

open VonStaudt Kummer

variable {p : ℕ} [hp : Fact p.Prime]

omit hp in
lemma inv_nonneg' : (0 : ℚ) ≤ (p : ℚ)⁻¹ := inv_nonneg.2 (Nat.cast_nonneg _)

lemma inv_le_one' : (p : ℚ)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by exact_mod_cast hp.out.one_le)

lemma inv_pos' : (0 : ℚ) < (p : ℚ)⁻¹ := inv_pos.2 (by exact_mod_cast hp.out.pos)

/-- **Faulhaber modulo `p^{2j}`:** `Σ_{a < p^j} a^k ≡ p^j B_k (mod p^{2j})` for `p ≥ 5`, `j ≥ 1`
and even `k ≥ 2`. -/
theorem padicNorm_sum_pow_sub_le (hp5 : 5 ≤ p) (j k : ℕ) (hj : 1 ≤ j) (hk2 : 2 ≤ k)
    (hke : Even k) :
    padicNorm p ((∑ a ∈ range (p ^ j), (a : ℚ) ^ k) - (p : ℚ) ^ j * bernoulli k) ≤
      ((p : ℚ)⁻¹) ^ (2 * j) := by
  obtain ⟨j₁, rfl⟩ : ∃ j₁, j = j₁ + 1 := ⟨j - 1, by omega⟩
  have h := p_mul_bernoulli_eq (p := p ^ (j₁ + 1)) k
  simp only [Nat.cast_pow] at h
  rw [h, sub_sub_cancel]
  obtain ⟨k₀, rfl⟩ : ∃ k₀, k = k₀ + 1 := ⟨k - 1, by omega⟩
  rw [sum_range_succ]
  refine padicNorm.nonarchimedean.trans (max_le ?_ ?_)
  · refine padicNorm.sum_le' (fun i hi => ?_) (by have := inv_nonneg' (p := p); positivity)
    have hik : i < k₀ := mem_range.1 hi
    have hm2 : 2 ≤ k₀ + 1 - i := by omega
    have heq : ((p : ℚ) ^ (j₁ + 1) * bernoulli i) * ((k₀ + 1).choose i : ℚ) *
        (((p : ℚ) ^ (j₁ + 1)) ^ (k₀ + 1 - i) / (((k₀ + 1 - i : ℕ) : ℚ) + 1)) =
        (p : ℚ) ^ j₁ * ((p : ℚ) * bernoulli i) * ((k₀ + 1).choose i : ℚ) *
          ((p : ℚ) ^ (j₁ * (k₀ + 1 - i)) *
            ((p : ℚ) ^ (k₀ + 1 - i) / (((k₀ + 1 - i : ℕ) : ℚ) + 1))) := by
      rw [← pow_mul, show (j₁ + 1) * (k₀ + 1 - i) = j₁ * (k₀ + 1 - i) + (k₀ + 1 - i) by ring,
        pow_add, pow_succ]
      ring
    have h1 := padicNorm_p_mul_bernoulli_le_one (p := p) i
    rw [heq]
    generalize (p : ℚ) * bernoulli i = P at h1 ⊢
    rw [padicNorm.mul, padicNorm.mul, padicNorm.mul, padicNorm.mul, padicNorm_p_pow,
      padicNorm_p_pow]
    have h2 : padicNorm p ((k₀ + 1).choose i : ℚ) ≤ 1 := padicNorm.of_nat _
    have h3 : padicNorm p ((p : ℚ) ^ (k₀ + 1 - i) / (((k₀ + 1 - i : ℕ) : ℚ) + 1)) ≤
        ((p : ℚ)⁻¹) ^ 2 :=
      padicNorm_pow_div_succ_le (p := p) (k₀ + 1 - i) 2 (by omega)
        (by simpa [show k₀ + 1 - i + 1 - 2 = k₀ + 1 - i - 1 by omega] using
          succ_lt_pow_pred_of_five_le hp5 hm2)
    have hnn := inv_nonneg' (p := p)
    calc _ ≤ ((p : ℚ)⁻¹) ^ j₁ * 1 * 1 * (((p : ℚ)⁻¹) ^ (j₁ * (k₀ + 1 - i)) * ((p : ℚ)⁻¹) ^ 2) := by
          gcongr <;> first | exact padicNorm.nonneg _ | exact mul_nonneg (by positivity) (padicNorm.nonneg _) | positivity
      _ = ((p : ℚ)⁻¹) ^ (j₁ + j₁ * (k₀ + 1 - i) + 2) := by rw [pow_add, pow_add]; ring
      _ ≤ _ := pow_le_pow_of_le_one hnn inv_le_one' (by nlinarith)
  · rw [show k₀ + 1 - k₀ = 1 by omega]
    rcases Nat.lt_or_ge k₀ 2 with hk0 | hk0
    · obtain rfl : k₀ = 1 := by omega
      have hB : ((p : ℚ) ^ (j₁ + 1) * bernoulli 1) * ((1 + 1).choose 1 : ℚ) *
          (((p : ℚ) ^ (j₁ + 1)) ^ 1 / (((1 : ℕ) : ℚ) + 1)) =
          -((p : ℚ) ^ (2 * (j₁ + 1)) / ((2 : ℕ) : ℚ)) := by
        rw [bernoulli_one]; simp; ring
      rw [hB, padicNorm.neg, padicNorm.div, padicNorm_p_pow,
        (padicNorm.nat_eq_one_iff 2).2 (fun h => by have := Nat.le_of_dvd two_pos h; omega),
        div_one]
    · have hodd : Odd k₀ := by
        rcases hke with ⟨r, hr⟩; exact ⟨r - 1, by omega⟩
      rw [bernoulli_eq_bernoulli'_of_ne_one (by omega), bernoulli'_odd_eq_zero hodd (by omega)]
      simp only [mul_zero, zero_mul, padicNorm.zero]
      have := inv_nonneg' (p := p); positivity

/-- The units below `p^e`: `{a < p^e : p ∤ a}`. -/
def U (p e : ℕ) : Finset ℕ := (range (p ^ e)).filter (fun a => ¬ p ∣ a)

/-- The multiples of `p` below `p · M` are `p · b`, `b < M`. -/
lemma sum_filter_dvd (M k : ℕ) :
    ∑ a ∈ (range (p * M)).filter (fun a => p ∣ a), (a : ℚ) ^ k =
      (p : ℚ) ^ k * ∑ b ∈ range M, (b : ℚ) ^ k := by
  have hset : (range (p * M)).filter (fun a => p ∣ a) =
      (range M).map ⟨fun b => p * b, mul_right_injective₀ hp.out.ne_zero⟩ := by
    ext a
    simp only [mem_filter, mem_range, mem_map, Function.Embedding.coeFn_mk]
    constructor
    · rintro ⟨ha, b, rfl⟩
      exact ⟨b, Nat.lt_of_mul_lt_mul_left ha, rfl⟩
    · rintro ⟨b, hb, rfl⟩
      have := hp.out.pos
      exact ⟨by nlinarith, dvd_mul_right _ _⟩
  rw [hset, sum_map, mul_sum]
  refine sum_congr rfl fun b _ => ?_
  simp [mul_pow]

lemma sum_U_eq (e₁ k : ℕ) :
    ∑ a ∈ U p (e₁ + 1), (a : ℚ) ^ k =
      (∑ a ∈ range (p ^ (e₁ + 1)), (a : ℚ) ^ k) - (p : ℚ) ^ k * ∑ b ∈ range (p ^ e₁), (b : ℚ) ^ k := by
  have h := sum_filter_add_sum_filter_not (range (p ^ (e₁ + 1))) (fun a => p ∣ a)
    (fun a => (a : ℚ) ^ k)
  rw [pow_succ', sum_filter_dvd] at h
  unfold U
  rw [pow_succ', ← h]
  ring

/-- **The Euler factor.** `Σ_{a < p^e, p ∤ a} a^k ≡ p^e (1 − p^{k−1}) B_k (mod p^{2e})` for
`p ≥ 5`, `e ≥ 1`, even `k ≥ 2` with `(p − 1) ∤ k`. -/
theorem padicNorm_sumU_sub_le (hp5 : 5 ≤ p) (e : ℕ) (he : 1 ≤ e) (K : ℕ) (hK2 : 2 ≤ K)
    (hKe : Even K) (hK : ¬ (p - 1) ∣ K) :
    padicNorm p ((∑ a ∈ U p e, (a : ℚ) ^ K) - (p : ℚ) ^ e * ((1 - (p : ℚ) ^ (K - 1)) * bernoulli K)) ≤
      ((p : ℚ)⁻¹) ^ (2 * e) := by
  have hF := padicNorm_sum_pow_sub_le hp5 e K he hK2 hKe
  obtain ⟨e₁, rfl⟩ : ∃ e₁, e = e₁ + 1 := ⟨e - 1, by omega⟩
  obtain ⟨k, rfl⟩ : ∃ k, K = k + 1 := ⟨K - 1, by omega⟩
  rw [sum_U_eq, Nat.add_sub_cancel]
  have hnn := inv_nonneg' (p := p)
  have hsplit : (∑ a ∈ range (p ^ (e₁ + 1)), (a : ℚ) ^ (k + 1)) -
      (p : ℚ) ^ (k + 1) * (∑ b ∈ range (p ^ e₁), (b : ℚ) ^ (k + 1)) -
      (p : ℚ) ^ (e₁ + 1) * ((1 - (p : ℚ) ^ k) * bernoulli (k + 1)) =
      ((∑ a ∈ range (p ^ (e₁ + 1)), (a : ℚ) ^ (k + 1)) - (p : ℚ) ^ (e₁ + 1) * bernoulli (k + 1)) -
      (p : ℚ) ^ (k + 1) * ((∑ b ∈ range (p ^ e₁), (b : ℚ) ^ (k + 1)) -
        (p : ℚ) ^ e₁ * bernoulli (k + 1)) := by ring
  rw [hsplit]
  refine padicNorm.sub.trans (max_le hF ?_)
  rw [padicNorm.mul, padicNorm_p_pow]
  rcases Nat.eq_zero_or_pos e₁ with rfl | he₁
  · simp only [pow_zero, range_one, sum_singleton, Nat.cast_zero, ne_eq, Nat.add_eq_zero,
      one_ne_zero, and_false, not_false_eq_true, zero_pow, one_mul, zero_sub, padicNorm.neg]
    calc _ ≤ ((p : ℚ)⁻¹) ^ (k + 1) * 1 := by
          gcongr <;> first | exact padicNorm.nonneg _ | exact mul_nonneg (by positivity) (padicNorm.nonneg _) | positivity | exact padicNorm_bernoulli_le_one (k + 1) hK
      _ ≤ _ := by rw [mul_one]; exact pow_le_pow_of_le_one hnn inv_le_one' (by omega)
  · have h2 := padicNorm_sum_pow_sub_le hp5 e₁ (k + 1) he₁ hK2 hKe
    calc _ ≤ ((p : ℚ)⁻¹) ^ (k + 1) * ((p : ℚ)⁻¹) ^ (2 * e₁) := by gcongr <;> first | exact padicNorm.nonneg _ | exact mul_nonneg (by positivity) (padicNorm.nonneg _) | positivity
      _ = ((p : ℚ)⁻¹) ^ (k + 1 + 2 * e₁) := (pow_add _ _ _).symm
      _ ≤ _ := pow_le_pow_of_le_one hnn inv_le_one' (by omega)

/-- `(x − y)^{k+1} ≡ x^{k+1} − (k+1) x^k y (mod y²)`. -/
lemma sq_dvd_aux (x y : ℤ) (k : ℕ) :
    y ^ 2 ∣ (x - y) ^ (k + 1) - x ^ (k + 1) + ((k : ℤ) + 1) * x ^ k * y := by
  induction k with
  | zero => exact ⟨0, by push_cast; ring⟩
  | succ k ih =>
    obtain ⟨z, hz⟩ := ih
    refine ⟨(x - y) * z + ((k : ℤ) + 1) * x ^ k, ?_⟩
    have : (x - y) ^ (k + 1 + 1) - x ^ (k + 1 + 1) + (((k + 1 : ℕ) : ℤ) + 1) * x ^ (k + 1) * y =
        (x - y) * ((x - y) ^ (k + 1) - x ^ (k + 1) + ((k : ℤ) + 1) * x ^ k * y) +
          ((k : ℤ) + 1) * x ^ k * y ^ 2 := by push_cast; ring
    rw [this, hz]; ring

/-- **Voronoi's congruence, integer form.** If `a ↦ ca mod N` permutes `s`, then
`(c^{k+1} − 1) Σ_s a^{k+1} ≡ (k+1) c^k N Σ_s a^k ⌊ca/N⌋ (mod N²)`. -/
lemma voronoi_int (N c k : ℕ) (s : Finset ℕ)
    (hperm : ∑ a ∈ s, (a : ℤ) ^ (k + 1) = ∑ a ∈ s, ((c * a % N : ℕ) : ℤ) ^ (k + 1)) :
    (N : ℤ) ^ 2 ∣ ((c : ℤ) ^ (k + 1) - 1) * ∑ a ∈ s, (a : ℤ) ^ (k + 1) -
      ((k : ℤ) + 1) * (c : ℤ) ^ k * N * ∑ a ∈ s, (a : ℤ) ^ k * ((c * a / N : ℕ) : ℤ) := by
  have hr : ∀ a, ((c * a % N : ℕ) : ℤ) = (c : ℤ) * a - N * ((c * a / N : ℕ) : ℤ) := by
    intro a
    have h' : ((c * a % N : ℕ) : ℤ) + (N : ℤ) * ((c * a / N : ℕ) : ℤ) = (c : ℤ) * (a : ℤ) := by
      exact_mod_cast Nat.mod_add_div (c * a) N
    linarith
  have key : ((c : ℤ) ^ (k + 1) - 1) * ∑ a ∈ s, (a : ℤ) ^ (k + 1) -
      ((k : ℤ) + 1) * (c : ℤ) ^ k * N * ∑ a ∈ s, (a : ℤ) ^ k * ((c * a / N : ℕ) : ℤ) =
      ∑ a ∈ s, -(((c : ℤ) * a - N * ((c * a / N : ℕ) : ℤ)) ^ (k + 1) - ((c : ℤ) * a) ^ (k + 1) +
        ((k : ℤ) + 1) * ((c : ℤ) * a) ^ k * (N * ((c * a / N : ℕ) : ℤ))) := by
    calc _ = (c : ℤ) ^ (k + 1) * ∑ a ∈ s, (a : ℤ) ^ (k + 1) -
          ∑ a ∈ s, ((c * a % N : ℕ) : ℤ) ^ (k + 1) -
          ((k : ℤ) + 1) * (c : ℤ) ^ k * N * ∑ a ∈ s, (a : ℤ) ^ k * ((c * a / N : ℕ) : ℤ) := by
          rw [← hperm]; ring
      _ = _ := by
          rw [mul_sum, mul_sum, ← sum_sub_distrib, ← sum_sub_distrib]
          refine sum_congr rfl fun a _ => ?_
          rw [hr]; ring
  rw [key]
  refine dvd_sum fun a _ => (dvd_neg).2 ?_
  exact (pow_dvd_pow_of_dvd (dvd_mul_right (N : ℤ) _) 2).trans (sq_dvd_aux _ _ k)

lemma coprime_pow_of_not_dvd (e a : ℕ) (ha : ¬ p ∣ a) : Nat.Coprime a (p ^ e) :=
  Nat.Coprime.pow_right e ((Nat.Prime.coprime_iff_not_dvd hp.out).2 ha).symm

/-- Multiplication by a unit `c` permutes the units below `p^e`. -/
lemma sum_U_mul_mod {M : Type*} [AddCommMonoid M] (f : ℕ → M) (e c : ℕ) (he : 1 ≤ e)
    (hc : ¬ p ∣ c) : ∑ a ∈ U p e, f (c * a % p ^ e) = ∑ a ∈ U p e, f a := by
  have hN : 0 < p ^ e := pow_pos hp.out.pos e
  have hinj : Set.InjOn (fun a => c * a % p ^ e) (U p e : Set ℕ) := by
    intro a ha b hb hab
    simp only [Finset.mem_coe, U, mem_filter, mem_range] at ha hb
    have h1 : ((c * a : ℕ) : ZMod (p ^ e)) = ((c * b : ℕ) : ZMod (p ^ e)) :=
      (ZMod.natCast_eq_natCast_iff' _ _ _).2 hab
    push_cast at h1
    have hu : IsUnit (c : ZMod (p ^ e)) :=
      (ZMod.isUnit_iff_coprime c (p ^ e)).2 (coprime_pow_of_not_dvd e c hc)
    have h2 := hu.mul_left_cancel h1
    rw [ZMod.natCast_eq_natCast_iff', Nat.mod_eq_of_lt ha.1, Nat.mod_eq_of_lt hb.1] at h2
    exact h2
  have himg : (U p e).image (fun a => c * a % p ^ e) = U p e := by
    apply eq_of_subset_of_card_le
    · intro x hx
      obtain ⟨a, ha, rfl⟩ := mem_image.1 hx
      simp only [U, mem_filter, mem_range] at ha ⊢
      refine ⟨Nat.mod_lt _ hN, fun hd => ?_⟩
      have : p ∣ c * a := (Nat.dvd_mod_iff (dvd_pow_self p (by omega))).1 hd
      rcases (Nat.Prime.dvd_mul hp.out).1 this with h | h
      · exact hc h
      · exact ha.2 h
    · rw [card_image_of_injOn hinj]
  conv_rhs => rw [← himg]
  rw [sum_image hinj]

/-- **Euler's theorem** in `ZMod (p^e)`. -/
lemma zmod_pow_totient (e a : ℕ) (ha : ¬ p ∣ a) :
    (a : ZMod (p ^ e)) ^ Nat.totient (p ^ e) = 1 := by
  haveI : NeZero (p ^ e) := ⟨pow_ne_zero _ hp.out.ne_zero⟩
  have hu := (ZMod.isUnit_iff_coprime a (p ^ e)).2 (coprime_pow_of_not_dvd e a ha)
  rw [← hu.unit_spec, ← Units.val_pow_eq_pow_val, ZMod.pow_totient, Units.val_one]

lemma padicNorm_int_le_of_zmod (e : ℕ) (z : ℤ) (h : (z : ZMod (p ^ e)) = 0) :
    padicNorm p (z : ℚ) ≤ ((p : ℚ)⁻¹) ^ e := by
  have hd : ((p ^ e : ℕ) : ℤ) ∣ z := (ZMod.intCast_zmod_eq_zero_iff_dvd z (p ^ e)).1 h
  have := (padicNorm.dvd_iff_norm_le (p := p) (n := e) (z := z)).1 hd
  simpa [zpow_neg, inv_pow] using this

/-- `W(K) = Σ_{a < p^e, p ∤ a} a^{K−1} ⌊ca/p^e⌋`. -/
def W (p e c K : ℕ) : ℕ := ∑ a ∈ U p e, a ^ (K - 1) * (c * a / p ^ e)

/-- **Voronoi's congruence modulo `p^e`, with the Euler factor:**
`(c^K − 1)(1 − p^{K−1}) B_K ≡ K c^{K−1} W(K) (mod p^e)`. -/
theorem padicNorm_voronoi_le (hp5 : 5 ≤ p) (e : ℕ) (he : 1 ≤ e) (c : ℕ) (hc : ¬ p ∣ c) (K : ℕ)
    (hK2 : 2 ≤ K) (hKe : Even K) (hK : ¬ (p - 1) ∣ K) :
    padicNorm p (((c : ℚ) ^ K - 1) * ((1 - (p : ℚ) ^ (K - 1)) * bernoulli K) -
      (K : ℚ) * (c : ℚ) ^ (K - 1) * (W p e c K : ℚ)) ≤ ((p : ℚ)⁻¹) ^ e := by
  have hA := padicNorm_sumU_sub_le hp5 e he K hK2 hKe hK
  obtain ⟨k, rfl⟩ : ∃ k, K = k + 1 := ⟨K - 1, by omega⟩
  simp only [Nat.add_sub_cancel] at hA ⊢
  have hperm : ∑ a ∈ U p e, (a : ℤ) ^ (k + 1) = ∑ a ∈ U p e, ((c * a % p ^ e : ℕ) : ℤ) ^ (k + 1) :=
    (sum_U_mul_mod (fun a => (a : ℤ) ^ (k + 1)) e c he hc).symm
  have hV := voronoi_int (p ^ e) c k (U p e) hperm
  set V : ℤ := ((c : ℤ) ^ (k + 1) - 1) * ∑ a ∈ U p e, (a : ℤ) ^ (k + 1) -
      ((k : ℤ) + 1) * (c : ℤ) ^ k * ((p ^ e : ℕ) : ℤ) *
        ∑ a ∈ U p e, (a : ℤ) ^ k * ((c * a / p ^ e : ℕ) : ℤ) with hVdef
  have hVn : padicNorm p (V : ℚ) ≤ ((p : ℚ)⁻¹) ^ (2 * e) := by
    have hd : ((p ^ (2 * e) : ℕ) : ℤ) ∣ V := by
      rw [show ((p ^ (2 * e) : ℕ) : ℤ) = ((p ^ e : ℕ) : ℤ) ^ 2 by push_cast; ring]; exact hV
    have := (padicNorm.dvd_iff_norm_le (p := p) (n := 2 * e) (z := V)).1 hd
    simp only [zpow_neg, zpow_natCast] at this; rw [inv_pow]; exact_mod_cast this
  have hcast : (V : ℚ) = ((c : ℚ) ^ (k + 1) - 1) * ∑ a ∈ U p e, (a : ℚ) ^ (k + 1) -
      ((k : ℚ) + 1) * (c : ℚ) ^ k * (p : ℚ) ^ e * (W p e c (k + 1) : ℚ) := by
    simp only [hVdef, W, Nat.add_sub_cancel, Int.cast_sub, Int.cast_mul, Int.cast_pow,
      Int.cast_sum, Int.cast_natCast, Int.cast_one, Int.cast_add, Nat.cast_sum, Nat.cast_mul,
      Nat.cast_pow, mul_sum]
  have hu1 : padicNorm p ((c : ℚ) ^ (k + 1) - 1) ≤ 1 := by
    have := padicNorm.of_int (p := p) ((c : ℤ) ^ (k + 1) - 1)
    push_cast at this; exact this
  have hid : (p : ℚ) ^ e * (((c : ℚ) ^ (k + 1) - 1) * ((1 - (p : ℚ) ^ k) * bernoulli (k + 1)) -
      ((k + 1 : ℕ) : ℚ) * (c : ℚ) ^ k * (W p e c (k + 1) : ℚ)) =
      (V : ℚ) - ((c : ℚ) ^ (k + 1) - 1) * ((∑ a ∈ U p e, (a : ℚ) ^ (k + 1)) -
        (p : ℚ) ^ e * ((1 - (p : ℚ) ^ k) * bernoulli (k + 1))) := by
    rw [hcast]; push_cast; ring
  have hmain : padicNorm p ((p : ℚ) ^ e * (((c : ℚ) ^ (k + 1) - 1) *
      ((1 - (p : ℚ) ^ k) * bernoulli (k + 1)) -
      ((k + 1 : ℕ) : ℚ) * (c : ℚ) ^ k * (W p e c (k + 1) : ℚ))) ≤
      ((p : ℚ)⁻¹) ^ e * ((p : ℚ)⁻¹) ^ e := by
    rw [hid, ← pow_add, ← two_mul]
    refine padicNorm.sub.trans (max_le hVn ?_)
    rw [padicNorm.mul]
    calc _ ≤ 1 * ((p : ℚ)⁻¹) ^ (2 * e) := by gcongr <;> first | exact padicNorm.nonneg _ | exact mul_nonneg (by positivity) (padicNorm.nonneg _) | positivity
      _ = _ := one_mul _
  rw [padicNorm.mul, padicNorm_p_pow] at hmain
  exact le_of_mul_le_mul_left hmain (pow_pos inv_pos' e)

/-- **Kummer's congruence at level `p^e`, with `p ∤ k, k'`.** For a prime `p ≥ 5`, `e ≥ 1`,
even `k ≥ 2` with `(p − 1) ∤ k`, and `k' = k + t φ(p^e)`:
`‖ζ*(1−k) − ζ*(1−k')‖_p ≤ p^{−e}`. -/
theorem padicNorm_zetaReg_sub_le_pow (hp5 : 5 ≤ p) (e : ℕ) (he : 1 ≤ e) (k t : ℕ) (hk2 : 2 ≤ k)
    (hke : Even k) (hk : ¬ (p - 1) ∣ k) (hpk : ¬ p ∣ k)
    (hpk' : ¬ p ∣ k + t * Nat.totient (p ^ e)) :
    padicNorm p (zetaReg p k - zetaReg p (k + t * Nat.totient (p ^ e))) ≤ ((p : ℚ)⁻¹) ^ e := by
  set φ := Nat.totient (p ^ e) with hφ
  have hφv : φ = p ^ (e - 1) * (p - 1) := Nat.totient_prime_pow hp.out (by omega)
  have hdφ : (p - 1) ∣ φ := hφv ▸ dvd_mul_left _ _
  have hpe : Even (p - 1) := by
    rcases hp.out.eq_two_or_odd' with h | h
    · omega
    · exact h.tsub_odd odd_one
  have hφe : Even φ := hφv ▸ hpe.mul_left _
  set k' := k + t * φ with hk'
  have hk'd : ¬ (p - 1) ∣ k' := fun h => hk ((Nat.dvd_add_left (dvd_mul_of_dvd_right hdφ t)).1 h)
  have hk'e : Even k' := hke.add (hφe.mul_left t)
  have hk'2 : 2 ≤ k' := by omega
  obtain ⟨c, -, hc0, hck⟩ := exists_pow_ne_one (p := p) k hk
  have hc : ¬ p ∣ c := by rwa [Ne, ZMod.natCast_eq_zero_iff] at hc0
  have h1 := padicNorm_voronoi_le hp5 e he c hc k hk2 hke hk
  have h1' := padicNorm_voronoi_le hp5 e he c hc k' hk'2 hk'e hk'd
  have hcK : padicNorm p ((c : ℚ) ^ k' - (c : ℚ) ^ k) ≤ ((p : ℚ)⁻¹) ^ e := by
    have := padicNorm_int_le_of_zmod (p := p) e ((c : ℤ) ^ k' - (c : ℤ) ^ k) (by
      push_cast
      rw [hk', pow_add, pow_mul', zmod_pow_totient e c hc, one_pow, mul_one, sub_self])
    push_cast at this; exact this
  have hW : padicNorm p ((c : ℚ) ^ (k - 1) * (W p e c k : ℚ) - (c : ℚ) ^ (k' - 1) * (W p e c k' : ℚ))
      ≤ ((p : ℚ)⁻¹) ^ e := by
    have hk'1 : k' - 1 = (k - 1) + t * φ := by omega
    have := padicNorm_int_le_of_zmod (p := p) e
      ((c : ℤ) ^ (k - 1) * (W p e c k : ℤ) - (c : ℤ) ^ (k' - 1) * (W p e c k' : ℤ)) (by
      simp only [W, hk'1, Int.cast_sub, Int.cast_mul, Int.cast_pow, Int.cast_natCast,
        Nat.cast_sum, Nat.cast_mul, Nat.cast_pow, Int.cast_sum]
      rw [pow_add, pow_mul', zmod_pow_totient e c hc, one_pow, mul_one, sub_eq_zero]
      congr 1
      refine sum_congr rfl fun a ha => ?_
      have ha' : ¬ p ∣ a := (mem_filter.1 ha).2
      rw [pow_add, pow_mul', zmod_pow_totient e a ha', one_pow, mul_one])
    push_cast at this; exact this
  have hnk : padicNorm p (k : ℚ) = 1 := (padicNorm.nat_eq_one_iff k).2 hpk
  have hnk' : padicNorm p (k' : ℚ) = 1 := (padicNorm.nat_eq_one_iff k').2 hpk'
  have hk0 : (k : ℚ) ≠ 0 := by exact_mod_cast (by omega : k ≠ 0)
  have hk'0 : (k' : ℚ) ≠ 0 := by exact_mod_cast (by omega : k' ≠ 0)
  have hX' : padicNorm p ((1 - (p : ℚ) ^ (k' - 1)) * bernoulli k' / k') ≤ 1 := by
    rw [padicNorm.div, hnk', div_one, padicNorm.mul]
    have h1p : padicNorm p (1 - (p : ℚ) ^ (k' - 1)) ≤ 1 := by
      have := padicNorm.of_int (p := p) (1 - (p : ℤ) ^ (k' - 1))
      push_cast at this; exact this
    exact mul_le_one₀ h1p (padicNorm.nonneg _) (padicNorm_bernoulli_le_one k' hk'd)
  have hu : padicNorm p ((c : ℚ) ^ k - 1) = 1 := by
    have := (padicNorm.int_eq_one_iff (p := p) ((c : ℤ) ^ k - 1)).2 (fun h => by
      have h' := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).2 h
      push_cast at h'
      exact hck (sub_eq_zero.1 h'))
    push_cast at this; exact this
  set A := ((c : ℚ) ^ k - 1) * ((1 - (p : ℚ) ^ (k - 1)) * bernoulli k) -
    (k : ℚ) * (c : ℚ) ^ (k - 1) * (W p e c k : ℚ) with hA
  set A' := ((c : ℚ) ^ k' - 1) * ((1 - (p : ℚ) ^ (k' - 1)) * bernoulli k') -
    (k' : ℚ) * (c : ℚ) ^ (k' - 1) * (W p e c k' : ℚ) with hA'
  have hid : ((c : ℚ) ^ k - 1) * (zetaReg p k - zetaReg p k') =
      -((A / k + -(A' / k')) + (((c : ℚ) ^ (k - 1) * (W p e c k : ℚ) -
        (c : ℚ) ^ (k' - 1) * (W p e c k' : ℚ)) +
        ((c : ℚ) ^ k' - (c : ℚ) ^ k) * ((1 - (p : ℚ) ^ (k' - 1)) * bernoulli k' / k'))) := by
    rw [hA, hA']; unfold zetaReg; simp only [div_eq_mul_inv, mul_inv]
    have ek := mul_inv_cancel₀ hk0
    have ek' := mul_inv_cancel₀ hk'0
    linear_combination (-((c : ℚ) ^ (k - 1) * (W p e c k : ℚ))) * ek
      + ((c : ℚ) ^ (k' - 1) * (W p e c k' : ℚ)) * ek'
  have hfin : padicNorm p (((c : ℚ) ^ k - 1) * (zetaReg p k - zetaReg p k')) ≤
      ((p : ℚ)⁻¹) ^ e := by
    rw [hid, padicNorm.neg]
    refine padicNorm.nonarchimedean.trans (max_le
      (padicNorm.nonarchimedean.trans (max_le ?_ ?_))
      (padicNorm.nonarchimedean.trans (max_le hW ?_)))
    · rw [padicNorm.div, hnk, div_one]; exact h1
    · rw [padicNorm.neg, padicNorm.div, hnk', div_one]; exact h1'
    · rw [padicNorm.mul]
      calc _ ≤ ((p : ℚ)⁻¹) ^ e * 1 :=
            mul_le_mul hcK hX' (padicNorm.nonneg _) (pow_nonneg inv_nonneg' _)
        _ = _ := mul_one _
  rwa [padicNorm.mul, hu, one_mul] at hfin

/-- `‖a − b‖_p ≤ p^{−e}` gives `a ≡ b (mod p^e)` in the sense of `CongrModPow`. -/
theorem congrModPow_of_padicNorm_le (e : ℕ) {a b : ℚ}
    (h : padicNorm p (a - b) ≤ ((p : ℚ)⁻¹) ^ e) : CongrModPow p e a b := by
  set y := (a - b) / (p : ℚ) ^ e with hy
  have hp0 : (p : ℚ) ^ e ≠ 0 := pow_ne_zero _ (by exact_mod_cast hp.out.ne_zero)
  have hyle : padicNorm p y ≤ 1 := by
    rw [hy, padicNorm.div, padicNorm_p_pow, div_le_one₀ (pow_pos inv_pos' e)]
    exact h
  refine ⟨y.num, y.den, not_dvd_den_of_padicNorm_le_one hyle, ?_⟩
  rw [mul_div_assoc, show ((y.den : ℤ) : ℚ) = (y.den : ℚ) by norm_cast, Rat.num_div_den, hy]
  exact (mul_div_cancel₀ (a - b) hp0).symm

/-- **`KummerCongruence p` at every level, for every prime `p`, when `p ∤ k, k'`.** The named
Prop `KummerCongruence p` also covers the classes `p ∣ k`; see
`MathlibExt.KummerAdams.kummerCongruence`. -/
theorem kummerCongruence_coprime (p : ℕ) [hp : Fact p.Prime] :
    ∀ e k k' : ℕ, 1 ≤ e → 2 ≤ k → 2 ≤ k' → Even k → Even k' → ¬ (p - 1) ∣ k → ¬ p ∣ k →
      ¬ p ∣ k' → k ≡ k' [MOD (p - 1) * p ^ (e - 1)] →
        CongrModPow p e (zetaReg p k) (zetaReg p k') := by
  intro e k k' he hk2 hk'2 hke hk'e hk hpk hpk' hkk
  have hp2 := hp.out.two_le
  rcases Nat.lt_or_ge p 5 with hp5 | hp5
  · exfalso
    have : p - 1 ∣ 2 := by
      interval_cases p
      · exact one_dvd _
      · exact dvd_refl _
      · exact absurd hp.out (by decide)
    exact hk (this.trans (even_iff_two_dvd.1 hke))
  have hφ : Nat.totient (p ^ e) = (p - 1) * p ^ (e - 1) := by
    rw [Nat.totient_prime_pow hp.out (by omega), mul_comm]
  rw [← hφ] at hkk
  apply congrModPow_of_padicNorm_le
  rcases le_total k k' with hle | hle
  · obtain ⟨t, ht⟩ := (Nat.modEq_iff_dvd' hle).1 hkk
    have hk' : k' = k + t * Nat.totient (p ^ e) := by
      have := Nat.sub_add_cancel hle; rw [ht] at this; rw [mul_comm]; omega
    subst hk'
    exact padicNorm_zetaReg_sub_le_pow hp5 e he k t hk2 hke hk hpk hpk'
  · obtain ⟨t, ht⟩ := (Nat.modEq_iff_dvd' hle).1 hkk.symm
    have hkeq : k = k' + t * Nat.totient (p ^ e) := by
      have := Nat.sub_add_cancel hle; rw [ht] at this; rw [mul_comm]; omega
    have hdφ : (p - 1) ∣ Nat.totient (p ^ e) := hφ ▸ dvd_mul_right _ _
    have hk'd : ¬ (p - 1) ∣ k' := fun h => by
      apply hk; rw [hkeq]; exact dvd_add h (dvd_mul_of_dvd_right hdφ _)
    rw [← padicNorm.neg, neg_sub]
    subst hkeq
    exact padicNorm_zetaReg_sub_le_pow hp5 e he k' t hk'2 hk'e hk'd hpk' hpk

end KummerLevels
